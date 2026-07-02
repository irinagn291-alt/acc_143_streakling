import Foundation

/// Encodes the player's current progress into a short textual code the player can share
/// with a friend out-of-band (message, etc.) — no accounts, no servers.
@MainActor
final class GenerateShareCodeUseCase {
    private static let codePrefix = "STRK-"

    private let avatarRepository: AvatarRepository
    private let questRepository: QuestRepository

    init(avatarRepository: AvatarRepository, questRepository: QuestRepository) {
        self.avatarRepository = avatarRepository
        self.questRepository = questRepository
    }

    func execute(nickname: String) async throws -> String {
        let avatar = try await avatarRepository.fetchOrCreate()
        let quests = try await questRepository.fetchAll()
        let payload = ProgressSharePayload(
            nickname: nickname.trimmingCharacters(in: .whitespacesAndNewlines),
            level: avatar.level,
            totalXP: avatar.totalXP,
            longestStreak: quests.map(\.bestStreak).max() ?? 0,
            activeQuestCount: quests.filter(\.isUnlocked).count
        )
        let data = try JSONEncoder().encode(payload)
        return Self.codePrefix + data.base64EncodedString()
    }
}
