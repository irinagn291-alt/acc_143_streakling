import Foundation

struct WeekdayActivityPoint: Identifiable, Equatable, Sendable {
    let id: Int
    let weekdayName: String
    let count: Int
}

@Observable
@MainActor
final class QuestDetailViewModel {
    private let dependencies: AppDependencies
    let quest: Quest

    var completions: [QuestCompletion] = []
    var weekdayActivity: [WeekdayActivityPoint] = []
    var totalXPFromQuest = 0
    var isLoading = true
    var errorMessage: String?

    init(quest: Quest, dependencies: AppDependencies) {
        self.quest = quest
        self.dependencies = dependencies
    }

    func load() async {
        isLoading = true
        defer { isLoading = false }
        do {
            completions = try await dependencies.completionRepository.fetch(for: quest.id)
                .sorted { $0.date > $1.date }
            totalXPFromQuest = completions.reduce(0) { $0 + $1.xpAwarded }
            weekdayActivity = Self.computeWeekdayActivity(completions: completions)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private static func computeWeekdayActivity(completions: [QuestCompletion]) -> [WeekdayActivityPoint] {
        let calendar = Calendar.current
        var counts = [Int: Int]()
        for completion in completions {
            counts[calendar.component(.weekday, from: completion.date), default: 0] += 1
        }
        let symbols = calendar.shortWeekdaySymbols
        let order = (0..<7).map { (calendar.firstWeekday - 1 + $0) % 7 }
        return order.enumerated().map { index, weekdayIndex in
            WeekdayActivityPoint(
                id: index,
                weekdayName: symbols[weekdayIndex],
                count: counts[weekdayIndex + 1] ?? 0
            )
        }
    }
}
