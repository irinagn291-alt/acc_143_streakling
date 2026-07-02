import CoreGraphics

/// Pure layout math for placing quest nodes along a winding 2.5D-ish trail.
/// Kept free of SwiftUI so the positioning logic stays simple and testable.
enum WorldMapLayout {
    static let verticalSpacing: CGFloat = 150
    static let topPadding: CGFloat = 110
    static let bottomPadding: CGFloat = 110

    static func canvasHeight(for nodeCount: Int) -> CGFloat {
        guard nodeCount > 0 else { return 400 }
        return topPadding + bottomPadding + CGFloat(nodeCount - 1) * verticalSpacing
    }

    /// Index 0 (the first quest) sits at the bottom of the trail; later quests wind upward.
    static func position(forIndex index: Int, width: CGFloat, nodeCount: Int) -> CGPoint {
        let height = canvasHeight(for: nodeCount)
        let y = height - bottomPadding - CGFloat(index) * verticalSpacing
        let amplitude = width * 0.28
        let x = width / 2 + sin(CGFloat(index) * 1.35) * amplitude
        return CGPoint(x: x, y: y)
    }

    static func positions(width: CGFloat, nodeCount: Int) -> [CGPoint] {
        (0..<nodeCount).map { position(forIndex: $0, width: width, nodeCount: nodeCount) }
    }
}
