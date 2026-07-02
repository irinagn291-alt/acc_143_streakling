import Foundation
import SwiftData

@MainActor
final class SwiftDataWeeklyBossRepository: WeeklyBossRepository {
    private let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    func fetchCurrent() async throws -> WeeklyBoss {
        let weekStart = Self.currentWeekStart()
        let descriptor = FetchDescriptor<WeeklyBossModel>(sortBy: [SortDescriptor(\.weekStartDate, order: .reverse)])
        if let latest = try modelContext.fetch(descriptor).first,
           Calendar.current.isDate(latest.weekStartDate, equalTo: weekStart, toGranularity: .day) {
            return latest.toEntity()
        }

        let fresh = WeeklyBoss.fresh(weekStart: weekStart)
        modelContext.insert(WeeklyBossModel(entity: fresh))
        try modelContext.save()
        return fresh
    }

    func save(_ boss: WeeklyBoss) async throws {
        let bossID = boss.id
        let descriptor = FetchDescriptor<WeeklyBossModel>(predicate: #Predicate { $0.id == bossID })
        if let existing = try modelContext.fetch(descriptor).first {
            existing.apply(boss)
        } else {
            modelContext.insert(WeeklyBossModel(entity: boss))
        }
        try modelContext.save()
    }

    private static func currentWeekStart() -> Date {
        var calendar = Calendar.current
        calendar.firstWeekday = 2
        let today = Date.now
        let components = calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: today)
        return calendar.date(from: components) ?? today
    }
}
