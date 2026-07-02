import Foundation
import SwiftData

@MainActor
final class SwiftDataAvatarRepository: AvatarRepository {
    private let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    func fetchOrCreate() async throws -> Avatar {
        let descriptor = FetchDescriptor<AvatarModel>()
        if let existing = try modelContext.fetch(descriptor).first {
            return existing.toEntity()
        }
        let fresh = Avatar()
        modelContext.insert(AvatarModel(entity: fresh))
        try modelContext.save()
        return fresh
    }

    func save(_ avatar: Avatar) async throws {
        let avatarID = avatar.id
        let descriptor = FetchDescriptor<AvatarModel>(predicate: #Predicate { $0.id == avatarID })
        if let existing = try modelContext.fetch(descriptor).first {
            existing.apply(avatar)
        } else {
            modelContext.insert(AvatarModel(entity: avatar))
        }
        try modelContext.save()
    }
}
