import SwiftUI

struct StreakExplainerStepView: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("Streaks = New Lands")
                .font(.system(.largeTitle, design: .rounded, weight: .heavy))
                .foregroundStyle(AppColor.text)
            Text("Complete a stage for \(Quest.streakUnlockThreshold) days in a row to unlock the next node on the trail.")
                .font(.body)
                .foregroundStyle(AppColor.text.opacity(0.7))
                .multilineTextAlignment(.center)

            HStack(spacing: 12) {
                ForEach(0..<Quest.streakUnlockThreshold, id: \.self) { index in
                    VStack(spacing: 6) {
                        Image(systemName: "flame.fill")
                            .font(.title2)
                            .foregroundStyle(AppColor.accent)
                        Text("Day \(index + 1)")
                            .font(.caption)
                            .foregroundStyle(AppColor.text.opacity(0.8))
                    }
                    .padding(12)
                    .background(AppColor.surface, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                }
                Image(systemName: "lock.open.fill")
                    .font(.title)
                    .foregroundStyle(AppColor.secondary)
                    .shadow(color: AppColor.secondary.opacity(0.7), radius: 8)
            }
        }
    }
}

#Preview {
    StreakExplainerStepView()
        .padding()
        .background(AppColor.background)
}
