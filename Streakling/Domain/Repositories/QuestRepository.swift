import Foundation

protocol QuestRepository {
    func fetchAll() async throws -> [Quest]
    func fetch(by id: UUID) async throws -> Quest?
    func save(_ quest: Quest) async throws
    func delete(_ quest: Quest) async throws
}
