import Foundation

@Observable
@MainActor
final class AchievementsViewModel {
    private let dependencies: AppDependencies

    var achievements: [Achievement] = []
    var isLoading = true
    var errorMessage: String?

    var unlockedCount: Int { achievements.filter(\.isUnlocked).count }

    init(dependencies: AppDependencies) {
        self.dependencies = dependencies
    }

    func load() async {
        isLoading = true
        defer { isLoading = false }
        do {
            achievements = try await dependencies.evaluateAchievementsUseCase.execute()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
