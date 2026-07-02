import SwiftUI

/// Draws the glowing 2.5D-ish trail connecting quest nodes and overlays the tappable
/// nodes plus the hero marker, which visually advances along the path.
struct WorldMapPathCanvas: View {
    let quests: [Quest]
    let avatar: Avatar?
    let onTapQuest: (Quest) -> Void

    var body: some View {
        GeometryReader { proxy in
            let positions = WorldMapLayout.positions(width: proxy.size.width, nodeCount: quests.count)

            ZStack {
                Canvas { context, _ in
                    guard positions.count > 1 else { return }
                    var path = Path()
                    path.move(to: positions[0])
                    for point in positions.dropFirst() { path.addLine(to: point) }

                    context.drawLayer { layerContext in
                        layerContext.addFilter(.blur(radius: 8))
                        layerContext.stroke(
                            path,
                            with: .color(AppColor.secondary.opacity(0.6)),
                            style: StrokeStyle(lineWidth: 10, lineCap: .round)
                        )
                    }
                    context.stroke(
                        path,
                        with: .color(AppColor.secondary),
                        style: StrokeStyle(lineWidth: 4, lineCap: .round, dash: [1, 14])
                    )
                }

                ForEach(Array(quests.enumerated()), id: \.element.id) { index, quest in
                    QuestNodeView(
                        quest: quest,
                        isCurrent: index == currentNodeIndex,
                        onTap: { onTapQuest(quest) }
                    )
                    .position(positions[index])
                    .id(quest.id)
                }

                if let avatar, let markerPosition = avatarMarkerPosition(positions: positions) {
                    AvatarMarkerView(mascot: avatar.mascot, skin: avatar.equippedSkin)
                        .position(markerPosition)
                        .animation(.spring(response: 0.6, dampingFraction: 0.75), value: markerPosition)
                }
            }
        }
        .frame(height: WorldMapLayout.canvasHeight(for: quests.count))
    }

    private var currentNodeIndex: Int? {
        quests.lastIndex { $0.isUnlocked }
    }

    private func avatarMarkerPosition(positions: [CGPoint]) -> CGPoint? {
        guard let index = currentNodeIndex, positions.indices.contains(index) else { return nil }
        return CGPoint(x: positions[index].x, y: positions[index].y - 70)
    }
}
