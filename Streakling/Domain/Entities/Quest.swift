import Foundation

/// A habit represented as a quest node on the world map.
struct Quest: Identifiable, Equatable, Hashable, Sendable {
    /// Number of consecutive daily completions required before the next node unlocks.
    static let streakUnlockThreshold = 3

    let id: UUID
    var name: String
    /// Position of this quest's node along the world-map path (0-based).
    var order: Int
    var xpValue: Int
    var currentStreak: Int
    var bestStreak: Int
    var lastCompletedDate: Date?
    var isUnlocked: Bool
    let createdDate: Date

    init(
        id: UUID = UUID(),
        name: String,
        order: Int,
        xpValue: Int = 10,
        currentStreak: Int = 0,
        bestStreak: Int = 0,
        lastCompletedDate: Date? = nil,
        isUnlocked: Bool = false,
        createdDate: Date = .now
    ) {
        self.id = id
        self.name = name
        self.order = order
        self.xpValue = xpValue
        self.currentStreak = currentStreak
        self.bestStreak = bestStreak
        self.lastCompletedDate = lastCompletedDate
        self.isUnlocked = isUnlocked
        self.createdDate = createdDate
    }

    var isCompletedToday: Bool {
        guard let lastCompletedDate else { return false }
        return Calendar.current.isDateInToday(lastCompletedDate)
    }

    var isOnFire: Bool {
        currentStreak >= Self.streakUnlockThreshold
    }
}
