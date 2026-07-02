import Foundation

@Observable
@MainActor
final class WorldMapViewModel {
    private let dependencies: AppDependencies

    var quests: [Quest] = []
    var avatar: Avatar?
    var weeklyBoss: WeeklyBoss?
    var friends: [FriendProgress] = []

    var isLoading = true
    var errorMessage: String?

    /// Bumped on every successful completion so the view can replay the confetti burst.
    var celebrationTick = 0
    var lastCompletionResult: QuestCompletionResult?

    var isCreateQuestSheetPresented = false
    var newQuestName = ""
    var isSavingQuest = false
    var createQuestErrorMessage: String?

    var isFriendSheetPresented = false
    var nickname = ""
    var shareCode: String?
    var importCode = ""
    var importErrorMessage: String?

    init(dependencies: AppDependencies) {
        self.dependencies = dependencies
    }

    func load() async {
        isLoading = true
        defer { isLoading = false }
        do {
            quests = try await dependencies.questRepository.fetchAll()
            avatar = try await dependencies.avatarRepository.fetchOrCreate()
            weeklyBoss = try await dependencies.weeklyBossRepository.fetchCurrent()
            friends = try await dependencies.friendRepository.fetchAll()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func completeQuest(_ quest: Quest) async {
        do {
            let result = try await dependencies.completeQuestUseCase.execute(questID: quest.id)
            lastCompletionResult = result
            await load()
            celebrationTick += 1
            HapticsService.success()
        } catch {
            errorMessage = error.localizedDescription
            HapticsService.warning()
        }
    }

    func createQuest() async {
        isSavingQuest = true
        defer { isSavingQuest = false }
        do {
            _ = try await dependencies.createQuestUseCase.execute(name: newQuestName)
            newQuestName = ""
            createQuestErrorMessage = nil
            isCreateQuestSheetPresented = false
            await load()
        } catch {
            createQuestErrorMessage = error.localizedDescription
        }
    }

    func generateShareCode() async {
        do {
            shareCode = try await dependencies.generateShareCodeUseCase.execute(nickname: nickname)
        } catch {
            importErrorMessage = error.localizedDescription
        }
    }

    func importFriendCode() async {
        do {
            _ = try await dependencies.importFriendShareCodeUseCase.execute(code: importCode)
            importCode = ""
            importErrorMessage = nil
            friends = try await dependencies.friendRepository.fetchAll()
        } catch {
            importErrorMessage = error.localizedDescription
        }
    }
}
