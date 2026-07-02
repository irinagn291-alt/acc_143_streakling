import Foundation
import SwiftData

@Model
final class WeeklyBossModel {
    @Attribute(.unique) var id: UUID
    var weekStartDate: Date
    var targetCompletions: Int
    var currentCompletions: Int
    var xpReward: Int
    var isClaimed: Bool

    init(
        id: UUID,
        weekStartDate: Date,
        targetCompletions: Int,
        currentCompletions: Int,
        xpReward: Int,
        isClaimed: Bool
    ) {
        self.id = id
        self.weekStartDate = weekStartDate
        self.targetCompletions = targetCompletions
        self.currentCompletions = currentCompletions
        self.xpReward = xpReward
        self.isClaimed = isClaimed
    }
}

extension WeeklyBossModel {
    convenience init(entity: WeeklyBoss) {
        self.init(
            id: entity.id,
            weekStartDate: entity.weekStartDate,
            targetCompletions: entity.targetCompletions,
            currentCompletions: entity.currentCompletions,
            xpReward: entity.xpReward,
            isClaimed: entity.isClaimed
        )
    }

    func apply(_ entity: WeeklyBoss) {
        targetCompletions = entity.targetCompletions
        currentCompletions = entity.currentCompletions
        xpReward = entity.xpReward
        isClaimed = entity.isClaimed
    }

    func toEntity() -> WeeklyBoss {
        WeeklyBoss(
            id: id,
            weekStartDate: weekStartDate,
            targetCompletions: targetCompletions,
            currentCompletions: currentCompletions,
            xpReward: xpReward,
            isClaimed: isClaimed
        )
    }
}
