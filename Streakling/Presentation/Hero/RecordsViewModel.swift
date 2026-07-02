import Foundation

struct PersonalRecord: Identifiable, Equatable, Sendable {
    let id: String
    let title: String
    let value: String
    let detail: String
    let symbolName: String
}

@Observable
@MainActor
final class RecordsViewModel {
    private let dependencies: AppDependencies

    var records: [PersonalRecord] = []
    var isLoading = true
    var errorMessage: String?

    init(dependencies: AppDependencies) {
        self.dependencies = dependencies
    }

    func load() async {
        isLoading = true
        defer { isLoading = false }
        do {
            let quests = try await dependencies.questRepository.fetchAll()
            let completions = try await dependencies.completionRepository.fetchAll()
            let avatar = try await dependencies.avatarRepository.fetchOrCreate()
            records = Self.build(quests: quests, completions: completions, avatar: avatar)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private static func build(
        quests: [Quest],
        completions: [QuestCompletion],
        avatar: Avatar
    ) -> [PersonalRecord] {
        let calendar = Calendar.current
        let bestStreakQuest = quests.max { $0.bestStreak < $1.bestStreak }

        var xpByDay: [Date: Int] = [:]
        var countByDay: [Date: Int] = [:]
        for completion in completions {
            let day = calendar.startOfDay(for: completion.date)
            xpByDay[day, default: 0] += completion.xpAwarded
            countByDay[day, default: 0] += 1
        }
        let bestXPDay = xpByDay.max { $0.value < $1.value }
        let busiestDay = countByDay.max { $0.value < $1.value }
        let firstCompletion = completions.min { $0.date < $1.date }

        let dayFormat = Date.FormatStyle.dateTime.day().month(.wide).year()

        return [
            PersonalRecord(
                id: "best-streak",
                title: "Longest Streak",
                value: "\(bestStreakQuest?.bestStreak ?? 0) days",
                detail: bestStreakQuest.map { "on \"\($0.name)\"" } ?? "Complete stages daily to start one",
                symbolName: "flame.fill"
            ),
            PersonalRecord(
                id: "total-xp",
                title: "Total XP Earned",
                value: "\(avatar.totalXP) XP",
                detail: "Level \(avatar.level) hero",
                symbolName: "sparkles"
            ),
            PersonalRecord(
                id: "best-xp-day",
                title: "Best XP Day",
                value: bestXPDay.map { "\($0.value) XP" } ?? "—",
                detail: bestXPDay.map { $0.key.formatted(dayFormat) } ?? "No completions yet",
                symbolName: "bolt.fill"
            ),
            PersonalRecord(
                id: "busiest-day",
                title: "Busiest Day",
                value: busiestDay.map { "\($0.value) stages" } ?? "—",
                detail: busiestDay.map { $0.key.formatted(dayFormat) } ?? "No completions yet",
                symbolName: "checklist"
            ),
            PersonalRecord(
                id: "active-days",
                title: "Active Days",
                value: "\(countByDay.count)",
                detail: "Days with at least one completion",
                symbolName: "calendar"
            ),
            PersonalRecord(
                id: "adventure-start",
                title: "Adventure Began",
                value: firstCompletion.map { $0.date.formatted(dayFormat) } ?? "—",
                detail: firstCompletion == nil ? "Your first stage awaits" : "Your very first completed stage",
                symbolName: "figure.hiking"
            ),
        ]
    }
}
