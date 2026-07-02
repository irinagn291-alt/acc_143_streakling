import SwiftUI
import SwiftData

/// Switches between the onboarding flow and the main tab experience, and owns the
/// single `AppDependencies` instance for the app's lifetime.
struct RootView: View {
    @Environment(\.modelContext) private var modelContext
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    @State private var dependencies: AppDependencies?

    var body: some View {
        Group {
            if let dependencies {
                if hasCompletedOnboarding {
                    MainTabView(dependencies: dependencies)
                } else {
                    OnboardingView(dependencies: dependencies) {
                        hasCompletedOnboarding = true
                    }
                }
            } else {
                ProgressView()
                    .tint(AppColor.accent)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(AppColor.background)
            }
        }
        .tint(AppColor.accent)
        .task {
            if dependencies == nil {
                dependencies = AppDependencies(modelContext: modelContext)
            }
        }
    }
}

#Preview {
    RootView()
        .modelContainer(for: AppSchema.allModels, inMemory: true)
}
