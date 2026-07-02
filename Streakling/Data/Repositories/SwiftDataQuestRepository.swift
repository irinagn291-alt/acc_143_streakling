import Foundation
import SwiftData

@MainActor
final class SwiftDataQuestRepository: QuestRepository {
    private let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    func fetchAll() async throws -> [Quest] {
        let descriptor = FetchDescriptor<QuestModel>(sortBy: [SortDescriptor(\.order)])
        return try modelContext.fetch(descriptor).map { $0.toEntity() }
    }

    func fetch(by id: UUID) async throws -> Quest? {
        let descriptor = FetchDescriptor<QuestModel>(predicate: #Predicate { $0.id == id })
        return try modelContext.fetch(descriptor).first?.toEntity()
    }

    func save(_ quest: Quest) async throws {
        let questID = quest.id
        let descriptor = FetchDescriptor<QuestModel>(predicate: #Predicate { $0.id == questID })
        if let existing = try modelContext.fetch(descriptor).first {
            existing.apply(quest)
        } else {
            modelContext.insert(QuestModel(entity: quest))
        }
        try modelContext.save()
    }

    func delete(_ quest: Quest) async throws {
        let questID = quest.id
        let descriptor = FetchDescriptor<QuestModel>(predicate: #Predicate { $0.id == questID })
        if let existing = try modelContext.fetch(descriptor).first {
            modelContext.delete(existing)
            try modelContext.save()
        }
    }
}
