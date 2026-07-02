import SwiftUI

struct PreviewMapStepView: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("Open the Map")
                .font(.system(.largeTitle, design: .rounded, weight: .heavy))
                .foregroundStyle(AppColor.text)
            Text("Every habit becomes a node on the world map. Clear stages to unlock new lands.")
                .font(.body)
                .foregroundStyle(AppColor.text.opacity(0.7))
                .multilineTextAlignment(.center)

            MiniMapPreview()
                .frame(height: 220)
        }
    }
}

private struct MiniMapPreview: View {
    private let points: [CGPoint] = [
        CGPoint(x: 0.2, y: 0.85),
        CGPoint(x: 0.5, y: 0.62),
        CGPoint(x: 0.25, y: 0.4),
        CGPoint(x: 0.65, y: 0.18),
    ]

    var body: some View {
        GeometryReader { proxy in
            ZStack {
                Path { path in
                    let resolved = points.map { CGPoint(x: $0.x * proxy.size.width, y: $0.y * proxy.size.height) }
                    guard let first = resolved.first else { return }
                    path.move(to: first)
                    for point in resolved.dropFirst() { path.addLine(to: point) }
                }
                .stroke(AppColor.secondary, style: StrokeStyle(lineWidth: 3, lineCap: .round, dash: [2, 10]))
                .shadow(color: AppColor.secondary.opacity(0.7), radius: 6)

                ForEach(Array(points.enumerated()), id: \.offset) { index, point in
                    Circle()
                        .fill(index == points.count - 1 ? AppColor.accent : AppColor.primary)
                        .frame(width: 18, height: 18)
                        .shadow(color: (index == points.count - 1 ? AppColor.accent : AppColor.primary).opacity(0.8), radius: 8)
                        .position(x: point.x * proxy.size.width, y: point.y * proxy.size.height)
                }
            }
        }
        .padding(20)
        .background(AppColor.surface, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
    }
}

#Preview {
    PreviewMapStepView()
        .padding()
        .background(AppColor.background)
}
