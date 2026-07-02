import Foundation

@Observable
@MainActor
final class OnboardingViewModel {
    enum Step: Int, CaseIterable {
        case chooseMascot
        case nameFirstQuest
        case previewMap
        case streakExplainer
        case start

        var title: String {
            switch self {
            case .chooseMascot: "Create Your Hero"
            case .nameFirstQuest: "Name Your First Quest"
            case .previewMap: "Open the Map"
            case .streakExplainer: "Streaks = New Lands"
            case .start: "Set Off"
            }
        }

        var callToAction: String {
            switch self {
            case .chooseMascot: "Choose"
            case .nameFirstQuest: "Next"
            case .previewMap: "Next"
            case .streakExplainer: "Got It"
            case .start: "Start the Adventure"
            }
        }
    }

    private let dependencies: AppDependencies

    var step: Step = .chooseMascot
    var selectedMascot: Mascot = .fox
    var firstQuestName: String = ""
    var errorMessage: String?
    var isFinishing = false

    init(dependencies: AppDependencies) {
        self.dependencies = dependencies
    }

    var canAdvanceFromCurrentStep: Bool {
        switch step {
        case .chooseMascot, .previewMap, .streakExplainer, .start:
            true
        case .nameFirstQuest:
            !firstQuestName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        }
    }

    func advance() {
        guard let next = Step(rawValue: step.rawValue + 1) else { return }
        step = next
    }

    func goBack() {
        guard let previous = Step(rawValue: step.rawValue - 1) else { return }
        step = previous
    }

    func finishOnboarding() async -> Bool {
        guard !isFinishing else { return false }
        isFinishing = true
        defer { isFinishing = false }

        do {
            var avatar = try await dependencies.avatarRepository.fetchOrCreate()
            avatar.mascot = selectedMascot
            try await dependencies.avatarRepository.save(avatar)
            _ = try await dependencies.createQuestUseCase.execute(name: firstQuestName)
            return true
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }
}
