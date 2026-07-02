import Foundation

/// A cosmetic milestone badge computed from local progress. Purely informational —
/// no money, chance mechanics, or real-world rewards.
struct Achievement: Identifiable, Equatable, Sendable {
    let id: String
    let title: String
    let detail: String
    let symbolName: String
    let isUnlocked: Bool
    /// 0...1 progress toward unlocking, for locked badges.
    let progress: Double

    init(
        id: String,
        title: String,
        detail: String,
        symbolName: String,
        isUnlocked: Bool,
        progress: Double
    ) {
        self.id = id
        self.title = title
        self.detail = detail
        self.symbolName = symbolName
        self.isUnlocked = isUnlocked
        self.progress = min(1, max(0, progress))
    }
}
