import Foundation

/// Wipes all local progress (quests, completions, friends, weekly boss) and restores a
/// fresh default Avatar. Used by Settings -> "Reset Progress".
@MainActor
final class ResetProgressUseCase {
    private let questRepository: QuestRepository
    private let completionRepository: QuestCompletionRepository
    private let avatarRepository: AvatarRepository
    private let weeklyBossRepository: WeeklyBossRepository
    private let friendRepository: FriendProgressRepository

    init(
        questRepository: QuestRepository,
        completionRepository: QuestCompletionRepository,
        avatarRepository: AvatarRepository,
        weeklyBossRepository: WeeklyBossRepository,
        friendRepository: FriendProgressRepository
    ) {
        self.questRepository = questRepository
        self.completionRepository = completionRepository
        self.avatarRepository = avatarRepository
        self.weeklyBossRepository = weeklyBossRepository
        self.friendRepository = friendRepository
    }

    func execute() async throws {
        for quest in try await questRepository.fetchAll() {
            try await questRepository.delete(quest)
        }
        try await completionRepository.deleteAll()
        for friend in try await friendRepository.fetchAll() {
            try await friendRepository.delete(friend)
        }
        try await avatarRepository.save(Avatar())
        try await weeklyBossRepository.save(WeeklyBoss.fresh(weekStart: .now))
    }
}
