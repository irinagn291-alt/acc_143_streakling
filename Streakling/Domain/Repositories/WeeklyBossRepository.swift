import Foundation

protocol WeeklyBossRepository {
    /// Returns this week's boss challenge, creating a fresh one if the week rolled over.
    func fetchCurrent() async throws -> WeeklyBoss
    func save(_ boss: WeeklyBoss) async throws
}
