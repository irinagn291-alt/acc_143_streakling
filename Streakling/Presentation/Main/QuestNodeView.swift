import SwiftUI

struct QuestNodeView: View {
    let quest: Quest
    let isCurrent: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            ZStack {
                Circle()
                    .fill(fillColor)
                    .frame(width: 56, height: 56)
                    .shadow(color: glowColor.opacity(0.8), radius: isCurrent ? 16 : 8)
                    .overlay(
                        Circle().strokeBorder(AppColor.text.opacity(quest.isUnlocked ? 0.5 : 0.15), lineWidth: 2)
                    )

                Image(systemName: iconName)
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(quest.isUnlocked ? AppColor.background : AppColor.text.opacity(0.4))
            }
        }
        .buttonStyle(.plain)
        .disabled(!quest.isUnlocked || quest.isCompletedToday)
        .overlay(alignment: .bottom) {
            VStack(spacing: 2) {
                Text(quest.name)
                    .font(.caption.bold())
                    .foregroundStyle(AppColor.text)
                if quest.currentStreak > 0 {
                    Text("🔥 \(quest.currentStreak)")
                        .font(.caption2)
                        .foregroundStyle(AppColor.accent)
                }
            }
            .fixedSize()
            .offset(y: 34)
        }
    }

    private var iconName: String {
        if !quest.isUnlocked { return "lock.fill" }
        if quest.isCompletedToday { return "checkmark" }
        return "flag.fill"
    }

    private var fillColor: Color {
        guard quest.isUnlocked else { return AppColor.surface }
        return quest.isCompletedToday ? AppColor.secondary : AppColor.accent
    }

    private var glowColor: Color {
        guard quest.isUnlocked else { return .clear }
        return quest.isCompletedToday ? AppColor.secondary : AppColor.accent
    }
}

#Preview {
    ZStack {
        AppColor.background.ignoresSafeArea()
        QuestNodeView(quest: Quest(name: "Workout", order: 0, isUnlocked: true), isCurrent: true, onTap: {})
    }
}
