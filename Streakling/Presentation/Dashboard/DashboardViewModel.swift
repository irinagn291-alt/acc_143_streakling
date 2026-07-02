import Foundation

struct DailyXPPoint: Identifiable, Equatable, Sendable {
    let id = UUID()
    let day: Date
    let xp: Int
}

struct QuestStreakPoint: Identifiable, Equatable, Sendable {
    let id: UUID
    let questName: String
    let currentStreak: Int
    let bestStreak: Int
}

@Observable
@MainActor
final class DashboardViewModel {
    private static let daysBack = 14

    private let dependencies: AppDependencies

    var dailyXP: [DailyXPPoint] = []
    var questStreaks: [QuestStreakPoint] = []
    var totalXP = 0
    var longestStreak = 0
    var isLoading = true
    var errorMessage: String?

    init(dependencies: AppDependencies) {
        self.dependencies = dependencies
    }

    func load() async {
        isLoading = true
        defer { isLoading = false }
        do {
            let completions = try await dependencies.completionRepository.fetchAll()
            let quests = try await dependencies.questRepository.fetchAll()
            let avatar = try await dependencies.avatarRepository.fetchOrCreate()

            dailyXP = Self.computeDailyXP(completions: completions)
            questStreaks = quests.map {
                QuestStreakPoint(id: $0.id, questName: $0.name, currentStreak: $0.currentStreak, bestStreak: $0.bestStreak)
            }
            totalXP = avatar.totalXP
            longestStreak = quests.map(\.bestStreak).max() ?? 0
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private static func computeDailyXP(completions: [QuestCompletion]) -> [DailyXPPoint] {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: .now)
        var buckets: [Date: Int] = [:]
        for completion in completions {
            let day = calendar.startOfDay(for: completion.date)
            buckets[day, default: 0] += completion.xpAwarded
        }
        return (0..<daysBack).reversed().map { offset in
            let day = calendar.date(byAdding: .day, value: -offset, to: today) ?? today
            return DailyXPPoint(day: day, xp: buckets[day] ?? 0)
        }
    }
}
