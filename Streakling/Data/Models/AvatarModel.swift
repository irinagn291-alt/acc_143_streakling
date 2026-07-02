import Foundation
import SwiftData

@Model
final class AvatarModel {
    @Attribute(.unique) var id: UUID
    var mascotRawValue: String
    var equippedSkinRawValue: String
    var unlockedSkinRawValues: [String]
    var totalXP: Int

    init(
        id: UUID,
        mascotRawValue: String,
        equippedSkinRawValue: String,
        unlockedSkinRawValues: [String],
        totalXP: Int
    ) {
        self.id = id
        self.mascotRawValue = mascotRawValue
        self.equippedSkinRawValue = equippedSkinRawValue
        self.unlockedSkinRawValues = unlockedSkinRawValues
        self.totalXP = totalXP
    }
}

extension AvatarModel {
    convenience init(entity: Avatar) {
        self.init(
            id: entity.id,
            mascotRawValue: entity.mascot.rawValue,
            equippedSkinRawValue: entity.equippedSkin.rawValue,
            unlockedSkinRawValues: entity.unlockedSkins.map(\.rawValue),
            totalXP: entity.totalXP
        )
    }

    func apply(_ entity: Avatar) {
        mascotRawValue = entity.mascot.rawValue
        equippedSkinRawValue = entity.equippedSkin.rawValue
        unlockedSkinRawValues = entity.unlockedSkins.map(\.rawValue)
        totalXP = entity.totalXP
    }

    func toEntity() -> Avatar {
        Avatar(
            id: id,
            mascot: Mascot(rawValue: mascotRawValue) ?? .fox,
            equippedSkin: MascotSkin(rawValue: equippedSkinRawValue) ?? .classic,
            unlockedSkins: Set(unlockedSkinRawValues.compactMap(MascotSkin.init(rawValue:))),
            totalXP: totalXP
        )
    }
}
