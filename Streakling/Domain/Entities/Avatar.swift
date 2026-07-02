import Foundation

/// The player's hero — progression and cosmetic loadout. There is exactly one Avatar per player.
struct Avatar: Identifiable, Equatable, Sendable {
    static let xpPerLevel = 100

    let id: UUID
    var mascot: Mascot
    var equippedSkin: MascotSkin
    var unlockedSkins: Set<MascotSkin>
    var totalXP: Int

    init(
        id: UUID = UUID(),
        mascot: Mascot = .fox,
        equippedSkin: MascotSkin = .classic,
        unlockedSkins: Set<MascotSkin> = [.classic],
        totalXP: Int = 0
    ) {
        self.id = id
        self.mascot = mascot
        self.equippedSkin = equippedSkin
        self.unlockedSkins = unlockedSkins
        self.totalXP = totalXP
    }

    var level: Int { 1 + totalXP / Self.xpPerLevel }
    var xpIntoCurrentLevel: Int { totalXP % Self.xpPerLevel }
    var xpForNextLevel: Int { Self.xpPerLevel }
    var levelProgress: Double { Double(xpIntoCurrentLevel) / Double(Self.xpPerLevel) }
}
