import SwiftUI

struct StartAdventureStepView: View {
    let mascot: Mascot

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: mascot.symbolName)
                .font(.system(size: 56))
                .foregroundStyle(AppColor.accent)
                .shadow(color: AppColor.accent.opacity(0.7), radius: 14)
            Text("Set Off")
                .font(.system(.largeTitle, design: .rounded, weight: .heavy))
                .foregroundStyle(AppColor.text)
            Text("\(mascot.displayName) is ready to hit the trail. Rewards are cosmetic only — no money, no bets.")
                .font(.body)
                .foregroundStyle(AppColor.text.opacity(0.7))
                .multilineTextAlignment(.center)
        }
    }
}

#Preview {
    StartAdventureStepView(mascot: .fox)
        .padding()
        .background(AppColor.background)
}
