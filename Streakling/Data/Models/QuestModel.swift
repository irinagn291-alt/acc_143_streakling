import Foundation
import SwiftData

@Model
final class QuestModel {
    @Attribute(.unique) var id: UUID
    var name: String
    var order: Int
    var xpValue: Int
    var currentStreak: Int
    var bestStreak: Int
    var lastCompletedDate: Date?
    var isUnlocked: Bool
    var createdDate: Date

    init(
        id: UUID,
        name: String,
        order: Int,
        xpValue: Int,
        currentStreak: Int,
        bestStreak: Int,
        lastCompletedDate: Date?,
        isUnlocked: Bool,
        createdDate: Date
    ) {
        self.id = id
        self.name = name
        self.order = order
        self.xpValue = xpValue
        self.currentStreak = currentStreak
        self.bestStreak = bestStreak
        self.lastCompletedDate = lastCompletedDate
        self.isUnlocked = isUnlocked
        self.createdDate = createdDate
    }
}

extension QuestModel {
    convenience init(entity: Quest) {
        self.init(
            id: entity.id,
            name: entity.name,
            order: entity.order,
            xpValue: entity.xpValue,
            currentStreak: entity.currentStreak,
            bestStreak: entity.bestStreak,
            lastCompletedDate: entity.lastCompletedDate,
            isUnlocked: entity.isUnlocked,
            createdDate: entity.createdDate
        )
    }

    func apply(_ entity: Quest) {
        name = entity.name
        order = entity.order
        xpValue = entity.xpValue
        currentStreak = entity.currentStreak
        bestStreak = entity.bestStreak
        lastCompletedDate = entity.lastCompletedDate
        isUnlocked = entity.isUnlocked
    }

    func toEntity() -> Quest {
        Quest(
            id: id,
            name: name,
            order: order,
            xpValue: xpValue,
            currentStreak: currentStreak,
            bestStreak: bestStreak,
            lastCompletedDate: lastCompletedDate,
            isUnlocked: isUnlocked,
            createdDate: createdDate
        )
    }
}
