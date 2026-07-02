import Foundation

@Observable
@MainActor
final class HeroProfileViewModel {
    private let dependencies: AppDependencies

    var avatar: Avatar?
    var totalCompletions = 0
    var activeQuests = 0
    var bestStreak = 0
    var isLoading = true
    var errorMessage: String?

    init(dependencies: AppDependencies) {
        self.dependencies = dependencies
    }

    func load() async {
        isLoading = true
        defer { isLoading = false }
        do {
            avatar = try await dependencies.avatarRepository.fetchOrCreate()
            let quests = try await dependencies.questRepository.fetchAll()
            let completions = try await dependencies.completionRepository.fetchAll()
            activeQuests = quests.filter(\.isUnlocked).count
            bestStreak = quests.map(\.bestStreak).max() ?? 0
            totalCompletions = completions.count
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func isSkinUnlocked(_ skin: MascotSkin) -> Bool {
        guard let avatar else { return skin == .classic }
        return avatar.level >= skin.unlockLevel || avatar.unlockedSkins.contains(skin)
    }

    func equip(_ skin: MascotSkin) async {
        guard var avatar, isSkinUnlocked(skin) else { return }
        avatar.equippedSkin = skin
        avatar.unlockedSkins.insert(skin)
        do {
            try await dependencies.avatarRepository.save(avatar)
            self.avatar = avatar
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
