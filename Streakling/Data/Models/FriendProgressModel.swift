import Foundation
import SwiftData

@Model
final class FriendProgressModel {
    @Attribute(.unique) var id: UUID
    var nickname: String
    var level: Int
    var totalXP: Int
    var longestStreak: Int
    var activeQuestCount: Int
    var importedDate: Date

    init(
        id: UUID,
        nickname: String,
        level: Int,
        totalXP: Int,
        longestStreak: Int,
        activeQuestCount: Int,
        importedDate: Date
    ) {
        self.id = id
        self.nickname = nickname
        self.level = level
        self.totalXP = totalXP
        self.longestStreak = longestStreak
        self.activeQuestCount = activeQuestCount
        self.importedDate = importedDate
    }
}

extension FriendProgressModel {
    convenience init(entity: FriendProgress) {
        self.init(
            id: entity.id,
            nickname: entity.nickname,
            level: entity.level,
            totalXP: entity.totalXP,
            longestStreak: entity.longestStreak,
            activeQuestCount: entity.activeQuestCount,
            importedDate: entity.importedDate
        )
    }

    func toEntity() -> FriendProgress {
        FriendProgress(
            id: id,
            nickname: nickname,
            level: level,
            totalXP: totalXP,
            longestStreak: longestStreak,
            activeQuestCount: activeQuestCount,
            importedDate: importedDate
        )
    }
}
