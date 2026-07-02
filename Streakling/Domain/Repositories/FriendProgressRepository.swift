import Foundation

protocol FriendProgressRepository {
    func fetchAll() async throws -> [FriendProgress]
    func save(_ progress: FriendProgress) async throws
    func delete(_ progress: FriendProgress) async throws
}
