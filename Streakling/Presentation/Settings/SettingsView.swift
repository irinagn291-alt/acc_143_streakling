import SwiftUI

struct SettingsView: View {
    @State private var viewModel: SettingsViewModel

    init(dependencies: AppDependencies) {
        _viewModel = State(initialValue: SettingsViewModel(dependencies: dependencies))
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Appearance") {
                    Picker("Theme", selection: $viewModel.appearanceMode) {
                        ForEach(SettingsViewModel.AppearanceMode.allCases) { mode in
                            Text(mode.displayName).tag(mode)
                        }
                    }
                }

                Section("Notifications") {
                    Toggle(
                        "Quest Reminders",
                        isOn: Binding(
                            get: { viewModel.notificationsEnabled },
                            set: { newValue in Task { await viewModel.toggleNotifications(newValue) } }
                        )
                    )
                    Text("Local reminders on this device only. No push services, no servers.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Section("Learn") {
                    NavigationLink {
                        GuideView()
                    } label: {
                        Label("Habit Guide", systemImage: "text.book.closed")
                    }
                    NavigationLink {
                        FAQView()
                    } label: {
                        Label("FAQ", systemImage: "questionmark.circle")
                    }
                }

                Section("About") {
                    LabeledContent("Streakling", value: "1.0")
                    Text("Rewards in Streakling are cosmetic: mascot skins and titles. No money, bets, or real-world prizes.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Section {
                    Button("Reset Progress", role: .destructive) {
                        viewModel.isResetConfirmationPresented = true
                    }
                    .disabled(viewModel.isResetting)
                }
            }
            .navigationTitle("Settings")
            .confirmationDialog(
                "Reset all progress?",
                isPresented: $viewModel.isResetConfirmationPresented,
                titleVisibility: .visible
            ) {
                Button("Reset", role: .destructive) {
                    Task { await viewModel.resetProgress() }
                }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("Quests, streaks, and XP will be permanently deleted.")
            }
            .alert("Progress Reset", isPresented: $viewModel.resetCompleted) {
                Button("OK", role: .cancel) {}
            }
        }
        .preferredColorScheme(viewModel.appearanceMode.colorScheme)
    }
}

private extension SettingsViewModel.AppearanceMode {
    var colorScheme: ColorScheme? {
        switch self {
        case .system: nil
        case .light: .light
        case .dark: .dark
        }
    }
}

#Preview {
    SettingsView(dependencies: PreviewDependenciesFactory.make())
}
