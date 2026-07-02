import Foundation
import SwiftData

@MainActor
final class SwiftDataFriendProgressRepository: FriendProgressRepository {
    private let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    func fetchAll() async throws -> [FriendProgress] {
        let descriptor = FetchDescriptor<FriendProgressModel>(sortBy: [SortDescriptor(\.importedDate, order: .reverse)])
        return try modelContext.fetch(descriptor).map { $0.toEntity() }
    }

    func save(_ progress: FriendProgress) async throws {
        let progressID = progress.id
        let descriptor = FetchDescriptor<FriendProgressModel>(predicate: #Predicate { $0.id == progressID })
        if let existing = try modelContext.fetch(descriptor).first {
            existing.nickname = progress.nickname
            existing.level = progress.level
            existing.totalXP = progress.totalXP
            existing.longestStreak = progress.longestStreak
            existing.activeQuestCount = progress.activeQuestCount
        } else {
            modelContext.insert(FriendProgressModel(entity: progress))
        }
        try modelContext.save()
    }

    func delete(_ progress: FriendProgress) async throws {
        let progressID = progress.id
        let descriptor = FetchDescriptor<FriendProgressModel>(predicate: #Predicate { $0.id == progressID })
        if let existing = try modelContext.fetch(descriptor).first {
            modelContext.delete(existing)
            try modelContext.save()
        }
    }
}
