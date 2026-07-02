import Foundation
@preconcurrency import UserNotifications

/// Schedules local-only daily reminders (no push, no OneSignal). Each quest gets at
/// most one recurring reminder, identified by its UUID.
protocol NotificationServiceProtocol: Sendable {
    func requestAuthorizationIfNeeded() async -> Bool
    func scheduleDailyReminder(for quest: Quest, hour: Int, minute: Int) async
    func cancelReminder(for questID: UUID) async
    func cancelAllReminders() async
}

final class NotificationService: NotificationServiceProtocol {
    private let center = UNUserNotificationCenter.current()

    func requestAuthorizationIfNeeded() async -> Bool {
        let settings = await center.notificationSettings()
        switch settings.authorizationStatus {
        case .authorized, .provisional, .ephemeral:
            return true
        case .notDetermined:
            return await requestAuthorization()
        default:
            return false
        }
    }

    func scheduleDailyReminder(for quest: Quest, hour: Int = 18, minute: Int = 0) async {
        let content = UNMutableNotificationContent()
        content.title = "Streakling"
        content.body = "Your hero is waiting at the gates of \"\(quest.name)\". Ready to take on today's stage?"
        content.sound = .default

        var dateComponents = DateComponents()
        dateComponents.hour = hour
        dateComponents.minute = minute
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        let request = UNNotificationRequest(
            identifier: Self.identifier(for: quest.id),
            content: content,
            trigger: trigger
        )
        try? await center.add(request)
    }

    func cancelReminder(for questID: UUID) async {
        center.removePendingNotificationRequests(withIdentifiers: [Self.identifier(for: questID)])
    }

    func cancelAllReminders() async {
        center.removeAllPendingNotificationRequests()
    }

    private func requestAuthorization() async -> Bool {
        do {
            return try await center.requestAuthorization(options: [.alert, .sound, .badge])
        } catch {
            return false
        }
    }

    private static func identifier(for questID: UUID) -> String {
        "quest-reminder-\(questID.uuidString)"
    }
}
