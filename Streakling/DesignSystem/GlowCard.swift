import SwiftUI

/// Reusable neon-arcade surface card with a soft glow shadow, per the Streakling
/// visual direction (radius 18, neon glow shadows).
struct GlowCard<Content: View>: View {
    var glowColor: Color = AppColor.primary
    @ViewBuilder var content: Content

    var body: some View {
        content
            .padding(16)
            .background(AppColor.surface, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .strokeBorder(glowColor.opacity(0.4), lineWidth: 1)
            )
            .shadow(color: glowColor.opacity(0.35), radius: 14, x: 0, y: 0)
    }
}

#Preview {
    ZStack {
        AppColor.background.ignoresSafeArea()
        GlowCard(glowColor: AppColor.secondary) {
            Text("Stage \"Workout\"")
                .foregroundStyle(AppColor.text)
        }
        .padding()
    }
}
