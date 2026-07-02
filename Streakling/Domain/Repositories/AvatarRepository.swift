import Foundation

protocol AvatarRepository {
    /// Returns the single player Avatar, creating a default one on first launch.
    func fetchOrCreate() async throws -> Avatar
    func save(_ avatar: Avatar) async throws
}
