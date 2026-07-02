import Foundation

enum CreateQuestError: Error, LocalizedError {
    case emptyName

    var errorDescription: String? {
        switch self {
        case .emptyName: "Quest name can't be empty."
        }
    }
}

/// Adds a new quest node to the end of the world-map path. The very first quest a
/// player creates is auto-unlocked so the map never starts fully fogged.
@MainActor
final class CreateQuestUseCase {
    private let questRepository: QuestRepository

    init(questRepository: QuestRepository) {
        self.questRepository = questRepository
    }

    func execute(name: String, xpValue: Int = 10) async throws -> Quest {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { throw CreateQuestError.emptyName }

        let existing = try await questRepository.fetchAll()

        let quest = Quest(
            name: trimmed,
            order: existing.count,
            xpValue: xpValue,
            isUnlocked: existing.isEmpty
        )
        try await questRepository.save(quest)
        return quest
    }
}
