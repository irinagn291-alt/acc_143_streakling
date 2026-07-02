import SwiftUI

struct EmptyMapStateView: View {
    let onCreateQuest: () -> Void

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "map.fill")
                .font(.system(size: 48))
                .foregroundStyle(AppColor.secondary.opacity(0.7))
                .shadow(color: AppColor.secondary.opacity(0.5), radius: 12)
            Text("The map is still foggy. Create your first quest to light up the trail!")
                .font(.body)
                .foregroundStyle(AppColor.text.opacity(0.8))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)
            Button("Create Quest", action: onCreateQuest)
                .buttonStyle(.borderedProminent)
                .tint(AppColor.primary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    ZStack {
        AppColor.background.ignoresSafeArea()
        EmptyMapStateView(onCreateQuest: {})
    }
}
