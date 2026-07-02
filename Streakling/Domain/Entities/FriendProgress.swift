import Foundation

/// A read-only snapshot of a friend's progress, imported locally via a share code.
/// No account, no networking — purely a pasted/scanned text code.
struct FriendProgress: Identifiable, Equatable, Codable, Sendable {
    let id: UUID
    var nickname: String
    var level: Int
    var totalXP: Int
    var longestStreak: Int
    var activeQuestCount: Int
    let importedDate: Date

    init(
        id: UUID = UUID(),
        nickname: String,
        level: Int,
        totalXP: Int,
        longestStreak: Int,
        activeQuestCount: Int,
        importedDate: Date = .now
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

/// The encoded payload behind a share code — what gets serialized into the textual code.
struct ProgressSharePayload: Codable, Equatable, Sendable {
    let nickname: String
    let level: Int
    let totalXP: Int
    let longestStreak: Int
    let activeQuestCount: Int
}
