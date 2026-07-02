import Foundation

/// Derives cosmetic achievement badges from local progress data.
struct EvaluateAchievementsUseCase {
    private let questRepository: QuestRepository
    private let completionRepository: QuestCompletionRepository
    private let avatarRepository: AvatarRepository

    init(
        questRepository: QuestRepository,
        completionRepository: QuestCompletionRepository,
        avatarRepository: AvatarRepository
    ) {
        self.questRepository = questRepository
        self.completionRepository = completionRepository
        self.avatarRepository = avatarRepository
    }

    func execute() async throws -> [Achievement] {
        let quests = try await questRepository.fetchAll()
        let completions = try await completionRepository.fetchAll()
        let avatar = try await avatarRepository.fetchOrCreate()

        let totalCompletions = completions.count
        let bestStreak = quests.map(\.bestStreak).max() ?? 0
        let questCount = quests.count
        let level = avatar.level
        let activeDays = Set(completions.map { Calendar.current.startOfDay(for: $0.date) }).count

        return [
            countBadge(
                id: "first-step", title: "First Step",
                detail: "Complete your first stage",
                symbol: "figure.walk", current: totalCompletions, target: 1
            ),
            countBadge(
                id: "committed", title: "Committed",
                detail: "Log 25 stage completions",
                symbol: "checkmark.seal.fill", current: totalCompletions, target: 25
            ),
            countBadge(
                id: "centurion", title: "Centurion",
                detail: "Log 100 stage completions",
                symbol: "laurel.leading", current: totalCompletions, target: 100
            ),
            countBadge(
                id: "spark", title: "Spark",
                detail: "Reach a 3-day streak on any quest",
                symbol: "flame", current: bestStreak, target: 3
            ),
            countBadge(
                id: "wildfire", title: "Wildfire",
                detail: "Reach a 7-day streak on any quest",
                symbol: "flame.fill", current: bestStreak, target: 7
            ),
            countBadge(
                id: "eternal-flame", title: "Eternal Flame",
                detail: "Reach a 30-day streak on any quest",
                symbol: "sun.max.fill", current: bestStreak, target: 30
            ),
            countBadge(
                id: "cartographer", title: "Cartographer",
                detail: "Place 5 quests on your world map",
                symbol: "map.fill", current: questCount, target: 5
            ),
            countBadge(
                id: "rising-hero", title: "Rising Hero",
                detail: "Reach avatar level 3",
                symbol: "arrow.up.circle.fill", current: level, target: 3
            ),
            countBadge(
                id: "legend", title: "Legend",
                detail: "Reach avatar level 10",
                symbol: "crown.fill", current: level, target: 10
            ),
            countBadge(
                id: "regular", title: "Regular",
                detail: "Stay active on 14 different days",
                symbol: "calendar.badge.checkmark", current: activeDays, target: 14
            ),
        ]
    }

    private func countBadge(
        id: String, title: String, detail: String,
        symbol: String, current: Int, target: Int
    ) -> Achievement {
        Achievement(
            id: id,
            title: title,
            detail: detail,
            symbolName: symbol,
            isUnlocked: current >= target,
            progress: Double(current) / Double(target)
        )
    }
}
