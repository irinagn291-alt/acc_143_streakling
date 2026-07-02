import Foundation
import SwiftData

@Model
final class QuestCompletionModel {
    @Attribute(.unique) var id: UUID
    var questID: UUID
    var date: Date
    var xpAwarded: Int

    init(id: UUID, questID: UUID, date: Date, xpAwarded: Int) {
        self.id = id
        self.questID = questID
        self.date = date
        self.xpAwarded = xpAwarded
    }
}

extension QuestCompletionModel {
    convenience init(entity: QuestCompletion) {
        self.init(id: entity.id, questID: entity.questID, date: entity.date, xpAwarded: entity.xpAwarded)
    }

    func toEntity() -> QuestCompletion {
        QuestCompletion(id: id, questID: questID, date: date, xpAwarded: xpAwarded)
    }
}
