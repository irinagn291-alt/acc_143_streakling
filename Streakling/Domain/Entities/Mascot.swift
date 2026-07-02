import Foundation

/// The hero mascot chosen during onboarding. Selection is cosmetic only.
enum Mascot: String, CaseIterable, Identifiable, Codable, Sendable {
    case fox
    case owl
    case dragon
    case wolf

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .fox: "Trailblazer Fox"
        case .owl: "Sage Owl"
        case .dragon: "Spark Dragon"
        case .wolf: "Guardian Wolf"
        }
    }

    /// Placeholder glow-filled iconography (SF Symbols stand in for bespoke art).
    var symbolName: String {
        switch self {
        case .fox: "pawprint.fill"
        case .owl: "bird.fill"
        case .dragon: "flame.fill"
        case .wolf: "moon.stars.fill"
        }
    }

}
