import SwiftUI

struct WeeklyBossCard: View {
    let boss: WeeklyBoss

    var body: some View {
        GlowCard(glowColor: AppColor.primary) {
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Image(systemName: "shield.lefthalf.filled")
                        .foregroundStyle(AppColor.primary)
                    Text("Weekly Boss")
                        .font(.headline)
                        .foregroundStyle(AppColor.text)
                    Spacer()
                    if boss.isDefeated {
                        Text("Defeated!")
                            .font(.caption.bold())
                            .foregroundStyle(AppColor.accent)
                    }
                }

                Text("Clear \(boss.targetCompletions) stages this week to earn \(boss.xpReward) XP — a cosmetic bonus, no money involved.")
                    .font(.caption)
                    .foregroundStyle(AppColor.text.opacity(0.75))

                ProgressView(value: boss.progress)
                    .tint(AppColor.accent)

                Text("\(boss.currentCompletions) / \(boss.targetCompletions)")
                    .font(.caption2.bold())
                    .foregroundStyle(AppColor.text.opacity(0.6))
            }
        }
    }
}

#Preview {
    ZStack {
        AppColor.background.ignoresSafeArea()
        WeeklyBossCard(boss: WeeklyBoss(weekStartDate: .now, currentCompletions: 2))
            .padding()
    }
}
