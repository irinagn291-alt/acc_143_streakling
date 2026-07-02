import Foundation

/// Cosmetic-only color skin for the equipped mascot, unlocked by avatar level (XP).
/// Skins never affect gameplay, odds, or progress — purely visual flair.
enum MascotSkin: String, CaseIterable, Identifiable, Codable, Sendable {
    case classic
    case ember
    case glacier
    case void
    case aurora

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .classic: "Classic"
        case .ember: "Ember"
        case .glacier: "Glacier"
        case .void: "Void"
        case .aurora: "Aurora"
        }
    }

    /// Avatar level required to unlock this skin. Cosmetic only — never sold as a "chance".
    var unlockLevel: Int {
        switch self {
        case .classic: 1
        case .ember: 2
        case .glacier: 4
        case .void: 6
        case .aurora: 9
        }
    }
}
