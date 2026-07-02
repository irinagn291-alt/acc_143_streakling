import SwiftUI

/// Maps domain-level cosmetic skins to concrete brand colors. Kept in the design
/// system layer so Domain stays free of SwiftUI imports.
enum MascotSkinPalette {
    static func tint(for skin: MascotSkin) -> Color {
        switch skin {
        case .classic: AppColor.secondary
        case .ember: Color(hex: "#FF7A45")
        case .glacier: Color(hex: "#7FE7F0")
        case .void: AppColor.primary
        case .aurora: AppColor.accent
        }
    }
}
