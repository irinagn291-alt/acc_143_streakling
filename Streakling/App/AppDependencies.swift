import Foundation
import SwiftData

/// Lightweight dependency container — no singletons. One instance is created at the
/// app root and threaded down through view initializers.
@MainActor
final class AppDependencies {
    let questRepository: QuestRepository
    let completionRepository: QuestCompletionRepository
    let avatarRepository: AvatarRepository
    let weeklyBossRepository: WeeklyBossRepository
    let friendRepository: FriendProgressRepository

    let completeQuestUseCase: CompleteQuestUseCase
    let createQuestUseCase: CreateQuestUseCase
    let generateShareCodeUseCase: GenerateShareCodeUseCase
    let importFriendShareCodeUseCase: ImportFriendShareCodeUseCase
    let resetProgressUseCase: ResetProgressUseCase
    let evaluateAchievementsUseCase: EvaluateAchievementsUseCase

    let notificationService: NotificationServiceProtocol

    init(
        modelContext: ModelContext,
        notificationService: NotificationServiceProtocol = NotificationService()
    ) {
        let questRepository = SwiftDataQuestRepository(modelContext: modelContext)
        let completionRepository = SwiftDataQuestCompletionRepository(modelContext: modelContext)
        let avatarRepository = SwiftDataAvatarRepository(modelContext: modelContext)
        let weeklyBossRepository = SwiftDataWeeklyBossRepository(modelContext: modelContext)
        let friendRepository = SwiftDataFriendProgressRepository(modelContext: modelContext)

        self.questRepository = questRepository
        self.completionRepository = completionRepository
        self.avatarRepository = avatarRepository
        self.weeklyBossRepository = weeklyBossRepository
        self.friendRepository = friendRepository

        self.completeQuestUseCase = CompleteQuestUseCase(
            questRepository: questRepository,
            completionRepository: completionRepository,
            avatarRepository: avatarRepository,
            weeklyBossRepository: weeklyBossRepository
        )
        self.createQuestUseCase = CreateQuestUseCase(questRepository: questRepository)
        self.generateShareCodeUseCase = GenerateShareCodeUseCase(
            avatarRepository: avatarRepository,
            questRepository: questRepository
        )
        self.importFriendShareCodeUseCase = ImportFriendShareCodeUseCase(friendRepository: friendRepository)
        self.resetProgressUseCase = ResetProgressUseCase(
            questRepository: questRepository,
            completionRepository: completionRepository,
            avatarRepository: avatarRepository,
            weeklyBossRepository: weeklyBossRepository,
            friendRepository: friendRepository
        )

        self.evaluateAchievementsUseCase = EvaluateAchievementsUseCase(
            questRepository: questRepository,
            completionRepository: completionRepository,
            avatarRepository: avatarRepository
        )

        self.notificationService = notificationService
    }
}
