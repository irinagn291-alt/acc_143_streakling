import SwiftUI

struct OnboardingView: View {
    @State private var viewModel: OnboardingViewModel
    let onFinish: () -> Void

    init(dependencies: AppDependencies, onFinish: @escaping () -> Void) {
        _viewModel = State(initialValue: OnboardingViewModel(dependencies: dependencies))
        self.onFinish = onFinish
    }

    var body: some View {
        ZStack {
            AppColor.background.ignoresSafeArea()
            VStack(spacing: 24) {
                progressDots
                Spacer(minLength: 0)
                stepContent
                    .transition(.opacity)
                Spacer(minLength: 0)
                actionButton
            }
            .padding(24)
        }
        .alert("Something went wrong", isPresented: errorBinding) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(viewModel.errorMessage ?? "")
        }
    }

    private var errorBinding: Binding<Bool> {
        Binding(
            get: { viewModel.errorMessage != nil },
            set: { isPresented in if !isPresented { viewModel.errorMessage = nil } }
        )
    }

    private var progressDots: some View {
        HStack(spacing: 8) {
            ForEach(OnboardingViewModel.Step.allCases, id: \.self) { step in
                Capsule()
                    .fill(step.rawValue <= viewModel.step.rawValue ? AppColor.accent : AppColor.surface)
                    .frame(width: step == viewModel.step ? 28 : 10, height: 6)
                    .animation(.easeOut, value: viewModel.step)
            }
        }
        .padding(.top, 12)
    }

    @ViewBuilder
    private var stepContent: some View {
        switch viewModel.step {
        case .chooseMascot:
            ChooseMascotStepView(selectedMascot: $viewModel.selectedMascot)
        case .nameFirstQuest:
            NameFirstQuestStepView(questName: $viewModel.firstQuestName)
        case .previewMap:
            PreviewMapStepView()
        case .streakExplainer:
            StreakExplainerStepView()
        case .start:
            StartAdventureStepView(mascot: viewModel.selectedMascot)
        }
    }

    private var actionButton: some View {
        Button {
            Task { await handlePrimaryAction() }
        } label: {
            Text(viewModel.step.callToAction)
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
        }
        .buttonStyle(.borderedProminent)
        .tint(AppColor.primary)
        .disabled(!viewModel.canAdvanceFromCurrentStep || viewModel.isFinishing)
    }

    private func handlePrimaryAction() async {
        HapticsService.impact()
        if viewModel.step == .start {
            if await viewModel.finishOnboarding() {
                onFinish()
            }
        } else {
            withAnimation {
                viewModel.advance()
            }
        }
    }
}
