import Foundation

enum CompleteQuestError: Error, LocalizedError {
    case questNotFound
    case alreadyCompletedToday

    var errorDescription: String? {
        switch self {
        case .questNotFound: "Quest not found."
        case .alreadyCompletedToday: "You've already crushed this stage today. Come back tomorrow!"
        }
    }
}

/// Result of completing today's quest: updated quest/avatar state plus anything that
/// just unlocked, so the presentation layer can react with the "moment of outcome".
struct QuestCompletionResult: Equatable, Sendable {
    let quest: Quest
    let avatar: Avatar
    let unlockedNextQuest: Quest?
    let weeklyBoss: WeeklyBoss
    let leveledUp: Bool
    let newlyUnlockedSkins: [MascotSkin]
}

/// Logs a quest completion, awards XP, advances the streak, unlocks the next world-map
/// node once the streak threshold is reached, and progresses the weekly boss challenge.
/// All rewards below are cosmetic-only — no money, prizes, or chance mechanics.
@MainActor
final class CompleteQuestUseCase {
    private let questRepository: QuestRepository
    private let completionRepository: QuestCompletionRepository
    private let avatarRepository: AvatarRepository
    private let weeklyBossRepository: WeeklyBossRepository

    init(
        questRepository: QuestRepository,
        completionRepository: QuestCompletionRepository,
        avatarRepository: AvatarRepository,
        weeklyBossRepository: WeeklyBossRepository
    ) {
        self.questRepository = questRepository
        self.completionRepository = completionRepository
        self.avatarRepository = avatarRepository
        self.weeklyBossRepository = weeklyBossRepository
    }

    func execute(questID: UUID) async throws -> QuestCompletionResult {
        guard var quest = try await questRepository.fetch(by: questID) else {
            throw CompleteQuestError.questNotFound
        }
        guard !quest.isCompletedToday else {
            throw CompleteQuestError.alreadyCompletedToday
        }

        let today = Date.now
        let calendar = Calendar.current
        let continuesStreak = quest.lastCompletedDate.map { calendar.isDateInYesterday($0) } ?? false
        quest.currentStreak = continuesStreak ? quest.currentStreak + 1 : 1
        quest.bestStreak = max(quest.bestStreak, quest.currentStreak)
        quest.lastCompletedDate = today
        try await questRepository.save(quest)

        try await completionRepository.save(
            QuestCompletion(questID: quest.id, date: today, xpAwarded: quest.xpValue)
        )

        var avatar = try await avatarRepository.fetchOrCreate()
        let previousLevel = avatar.level
        avatar.totalXP += quest.xpValue
        let newlyUnlockedSkins = MascotSkin.allCases.filter {
            $0.unlockLevel <= avatar.level && !avatar.unlockedSkins.contains($0)
        }
        for skin in newlyUnlockedSkins {
            avatar.unlockedSkins.insert(skin)
        }
        try await avatarRepository.save(avatar)

        var unlockedNextQuest: Quest?
        if quest.currentStreak >= Quest.streakUnlockThreshold {
            let allQuests = try await questRepository.fetchAll()
            if let next = allQuests.filter({ !$0.isUnlocked }).sorted(by: { $0.order < $1.order }).first {
                var nextQuest = next
                nextQuest.isUnlocked = true
                try await questRepository.save(nextQuest)
                unlockedNextQuest = nextQuest
            }
        }

        var boss = try await weeklyBossRepository.fetchCurrent()
        boss.currentCompletions += 1
        try await weeklyBossRepository.save(boss)

        return QuestCompletionResult(
            quest: quest,
            avatar: avatar,
            unlockedNextQuest: unlockedNextQuest,
            weeklyBoss: boss,
            leveledUp: avatar.level > previousLevel,
            newlyUnlockedSkins: newlyUnlockedSkins
        )
    }
}
