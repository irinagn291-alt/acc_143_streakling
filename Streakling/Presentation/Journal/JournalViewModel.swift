import Foundation

struct JournalEntry: Identifiable, Equatable, Sendable {
    let id: UUID
    let questName: String
    let questID: UUID
    let date: Date
    let xpAwarded: Int
}

struct CalendarDayCell: Identifiable, Equatable, Sendable {
    let id: Int
    /// nil for leading/trailing blanks in the month grid.
    let date: Date?
    let completionCount: Int
}

@Observable
@MainActor
final class JournalViewModel {
    private let dependencies: AppDependencies

    var displayedMonth: Date = Calendar.current.startOfDay(for: .now)
    var dayCells: [CalendarDayCell] = []
    var entries: [JournalEntry] = []
    var quests: [Quest] = []
    var isLoading = true
    var errorMessage: String?

    private var completions: [QuestCompletion] = []

    init(dependencies: AppDependencies) {
        self.dependencies = dependencies
    }

    var monthTitle: String {
        displayedMonth.formatted(.dateTime.month(.wide).year())
    }

    var canGoForward: Bool {
        let calendar = Calendar.current
        return calendar.compare(displayedMonth, to: .now, toGranularity: .month) == .orderedAscending
    }

    func load() async {
        isLoading = true
        defer { isLoading = false }
        do {
            completions = try await dependencies.completionRepository.fetchAll()
            quests = try await dependencies.questRepository.fetchAll()
            rebuild()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func showPreviousMonth() {
        shiftMonth(by: -1)
    }

    func showNextMonth() {
        guard canGoForward else { return }
        shiftMonth(by: 1)
    }

    private func shiftMonth(by value: Int) {
        if let shifted = Calendar.current.date(byAdding: .month, value: value, to: displayedMonth) {
            displayedMonth = shifted
            rebuild()
        }
    }

    private func rebuild() {
        let calendar = Calendar.current
        let questNames = Dictionary(uniqueKeysWithValues: quests.map { ($0.id, $0.name) })

        entries = completions
            .sorted { $0.date > $1.date }
            .prefix(60)
            .map {
                JournalEntry(
                    id: $0.id,
                    questName: questNames[$0.questID] ?? "Quest",
                    questID: $0.questID,
                    date: $0.date,
                    xpAwarded: $0.xpAwarded
                )
            }

        var countByDay: [Date: Int] = [:]
        for completion in completions {
            countByDay[calendar.startOfDay(for: completion.date), default: 0] += 1
        }

        guard let monthInterval = calendar.dateInterval(of: .month, for: displayedMonth),
              let dayRange = calendar.range(of: .day, in: .month, for: displayedMonth) else {
            dayCells = []
            return
        }

        let firstWeekday = calendar.component(.weekday, from: monthInterval.start)
        let leadingBlanks = (firstWeekday - calendar.firstWeekday + 7) % 7

        var cells: [CalendarDayCell] = (0..<leadingBlanks).map {
            CalendarDayCell(id: $0, date: nil, completionCount: 0)
        }
        for day in dayRange {
            let date = calendar.date(byAdding: .day, value: day - 1, to: monthInterval.start) ?? monthInterval.start
            cells.append(
                CalendarDayCell(
                    id: leadingBlanks + day,
                    date: date,
                    completionCount: countByDay[calendar.startOfDay(for: date)] ?? 0
                )
            )
        }
        dayCells = cells
    }
}
