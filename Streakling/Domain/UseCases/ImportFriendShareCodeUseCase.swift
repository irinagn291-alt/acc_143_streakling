import Foundation

enum ShareCodeError: Error, LocalizedError {
    case invalidFormat

    var errorDescription: String? {
        switch self {
        case .invalidFormat: "That invite code doesn't look right."
        }
    }
}

/// Decodes a friend's share code into a read-only progress snapshot and stores it
/// locally. The friend's data is never edited or synced — strictly view-only.
@MainActor
final class ImportFriendShareCodeUseCase {
    private static let codePrefix = "STRK-"

    private let friendRepository: FriendProgressRepository

    init(friendRepository: FriendProgressRepository) {
        self.friendRepository = friendRepository
    }

    func execute(code: String) async throws -> FriendProgress {
        let trimmed = code.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmed.hasPrefix(Self.codePrefix) else { throw ShareCodeError.invalidFormat }
        let base64 = String(trimmed.dropFirst(Self.codePrefix.count))
        guard let data = Data(base64Encoded: base64) else { throw ShareCodeError.invalidFormat }

        let payload: ProgressSharePayload
        do {
            payload = try JSONDecoder().decode(ProgressSharePayload.self, from: data)
        } catch {
            throw ShareCodeError.invalidFormat
        }

        let progress = FriendProgress(
            nickname: payload.nickname.isEmpty ? "Friend" : payload.nickname,
            level: payload.level,
            totalXP: payload.totalXP,
            longestStreak: payload.longestStreak,
            activeQuestCount: payload.activeQuestCount
        )
        try await friendRepository.save(progress)
        return progress
    }
}
