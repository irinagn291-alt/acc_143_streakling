import Foundation

@Observable
@MainActor
final class SettingsViewModel {
    enum AppearanceMode: String, CaseIterable, Identifiable {
        case system
        case light
        case dark

        var id: String { rawValue }

        var displayName: String {
            switch self {
            case .system: "System"
            case .light: "Light"
            case .dark: "Dark"
            }
        }
    }

    private static let appearanceKey = "streakling.appearanceMode"
    private static let notificationsKey = "streakling.notificationsEnabled"

    private let dependencies: AppDependencies

    var appearanceMode: AppearanceMode {
        didSet { UserDefaults.standard.set(appearanceMode.rawValue, forKey: Self.appearanceKey) }
    }

    var notificationsEnabled: Bool
    var isResetConfirmationPresented = false
    var isResetting = false
    var errorMessage: String?
    var resetCompleted = false

    init(dependencies: AppDependencies) {
        self.dependencies = dependencies
        let storedAppearance = UserDefaults.standard.string(forKey: Self.appearanceKey) ?? ""
        self.appearanceMode = AppearanceMode(rawValue: storedAppearance) ?? .system
        self.notificationsEnabled = UserDefaults.standard.bool(forKey: Self.notificationsKey)
    }

    func toggleNotifications(_ isEnabled: Bool) async {
        if isEnabled {
            let granted = await dependencies.notificationService.requestAuthorizationIfNeeded()
            notificationsEnabled = granted
            UserDefaults.standard.set(granted, forKey: Self.notificationsKey)
            if granted {
                await scheduleReminders()
            }
        } else {
            notificationsEnabled = false
            UserDefaults.standard.set(false, forKey: Self.notificationsKey)
            await dependencies.notificationService.cancelAllReminders()
        }
    }

    func resetProgress() async {
        isResetting = true
        defer { isResetting = false }
        do {
            try await dependencies.resetProgressUseCase.execute()
            await dependencies.notificationService.cancelAllReminders()
            resetCompleted = true
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private func scheduleReminders() async {
        do {
            let quests = try await dependencies.questRepository.fetchAll()
            for quest in quests where quest.isUnlocked {
                await dependencies.notificationService.scheduleDailyReminder(for: quest, hour: 18, minute: 0)
            }
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
