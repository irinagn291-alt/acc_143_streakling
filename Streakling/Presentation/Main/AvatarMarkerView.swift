import SwiftUI

/// The hero's marker on the world map — visually advances to the latest unlocked node.
struct AvatarMarkerView: View {
    let mascot: Mascot
    let skin: MascotSkin

    var body: some View {
        ZStack {
            Circle()
                .fill(MascotSkinPalette.tint(for: skin).opacity(0.25))
                .frame(width: 64, height: 64)
                .blur(radius: 6)
            Circle()
                .fill(AppColor.surface)
                .frame(width: 48, height: 48)
                .overlay(Circle().strokeBorder(MascotSkinPalette.tint(for: skin), lineWidth: 2))
            Image(systemName: mascot.symbolName)
                .font(.system(size: 22, weight: .bold))
                .foregroundStyle(MascotSkinPalette.tint(for: skin))
        }
        .shadow(color: MascotSkinPalette.tint(for: skin).opacity(0.6), radius: 10)
    }
}

#Preview {
    ZStack {
        AppColor.background.ignoresSafeArea()
        AvatarMarkerView(mascot: .fox, skin: .ember)
    }
}
