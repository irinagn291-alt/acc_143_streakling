import Foundation
import SwiftData

@MainActor
final class SwiftDataQuestCompletionRepository: QuestCompletionRepository {
    private let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    func fetchAll() async throws -> [QuestCompletion] {
        let descriptor = FetchDescriptor<QuestCompletionModel>(sortBy: [SortDescriptor(\.date)])
        return try modelContext.fetch(descriptor).map { $0.toEntity() }
    }

    func fetch(for questID: UUID) async throws -> [QuestCompletion] {
        let descriptor = FetchDescriptor<QuestCompletionModel>(
            predicate: #Predicate { $0.questID == questID },
            sortBy: [SortDescriptor(\.date)]
        )
        return try modelContext.fetch(descriptor).map { $0.toEntity() }
    }

    func save(_ completion: QuestCompletion) async throws {
        modelContext.insert(QuestCompletionModel(entity: completion))
        try modelContext.save()
    }

    func deleteAll() async throws {
        try modelContext.delete(model: QuestCompletionModel.self)
        try modelContext.save()
    }
}
