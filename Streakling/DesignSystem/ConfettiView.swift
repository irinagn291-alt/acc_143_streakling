import SwiftUI

/// Lightweight celebratory particle burst shown at the "moment of outcome" when a
/// quest completes. Purely decorative — never implies a prize, chance, or payout.
struct ConfettiView: View {
    let isActive: Bool

    private struct Particle: Identifiable {
        let id = UUID()
        let xOffset: CGFloat
        let delay: Double
        let color: Color
        let rotation: Double
        let size: CGFloat
    }

    @State private var particles: [Particle] = []
    @State private var animate = false

    private static let palette: [Color] = [AppColor.primary, AppColor.secondary, AppColor.accent]

    var body: some View {
        GeometryReader { proxy in
            ZStack {
                ForEach(particles) { particle in
                    RoundedRectangle(cornerRadius: 2)
                        .fill(particle.color)
                        .frame(width: particle.size, height: particle.size * 1.8)
                        .rotationEffect(.degrees(animate ? particle.rotation : 0))
                        .offset(x: particle.xOffset, y: animate ? proxy.size.height * 0.65 : -20)
                        .opacity(animate ? 0 : 1)
                        .animation(.easeOut(duration: 1.1).delay(particle.delay), value: animate)
                }
            }
            .frame(width: proxy.size.width, height: proxy.size.height)
        }
        .allowsHitTesting(false)
        .onChange(of: isActive) { _, newValue in
            guard newValue else { return }
            spawn()
        }
    }

    private func spawn() {
        particles = (0..<24).map { _ in
            Particle(
                xOffset: CGFloat.random(in: -140...140),
                delay: Double.random(in: 0...0.25),
                color: Self.palette.randomElement() ?? AppColor.accent,
                rotation: Double.random(in: 180...540),
                size: CGFloat.random(in: 6...10)
            )
        }
        animate = false
        Task { @MainActor in
            animate = true
        }
    }
}

#Preview {
    ZStack {
        AppColor.background.ignoresSafeArea()
        ConfettiView(isActive: true)
    }
}
