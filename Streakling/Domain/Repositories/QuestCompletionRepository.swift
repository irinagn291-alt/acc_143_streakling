import Foundation

protocol QuestCompletionRepository {
    func fetchAll() async throws -> [QuestCompletion]
    func fetch(for questID: UUID) async throws -> [QuestCompletion]
    func save(_ completion: QuestCompletion) async throws
    func deleteAll() async throws
}
