import Foundation

/// A single logged completion of a quest, used for streak/XP history and analytics charts.
struct QuestCompletion: Identifiable, Equatable, Sendable {
    let id: UUID
    let questID: UUID
    let date: Date
    let xpAwarded: Int

    init(id: UUID = UUID(), questID: UUID, date: Date = .now, xpAwarded: Int) {
        self.id = id
        self.questID = questID
        self.date = date
        self.xpAwarded = xpAwarded
    }
}
