import Foundation

/// The "boss of the week" challenge — complete a target number of quests within the
/// current week to claim a cosmetic XP bonus. No money, no chance-based mechanics.
struct WeeklyBoss: Identifiable, Equatable, Sendable {
    let id: UUID
    let weekStartDate: Date
    var targetCompletions: Int
    var currentCompletions: Int
    var xpReward: Int
    var isClaimed: Bool

    init(
        id: UUID = UUID(),
        weekStartDate: Date,
        targetCompletions: Int = 5,
        currentCompletions: Int = 0,
        xpReward: Int = 50,
        isClaimed: Bool = false
    ) {
        self.id = id
        self.weekStartDate = weekStartDate
        self.targetCompletions = targetCompletions
        self.currentCompletions = currentCompletions
        self.xpReward = xpReward
        self.isClaimed = isClaimed
    }

    var isDefeated: Bool { currentCompletions >= targetCompletions }
    var progress: Double {
        targetCompletions == 0 ? 0 : min(1, Double(currentCompletions) / Double(targetCompletions))
    }

    static func fresh(weekStart: Date) -> WeeklyBoss {
        WeeklyBoss(weekStartDate: weekStart)
    }
}
