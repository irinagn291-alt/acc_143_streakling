import SwiftUI

struct NameFirstQuestStepView: View {
    @Binding var questName: String

    var body: some View {
        VStack(spacing: 20) {
            Text("Name Your First Quest")
                .font(.system(.largeTitle, design: .rounded, weight: .heavy))
                .foregroundStyle(AppColor.text)
            Text("A quest is a habit you'll complete every day.")
                .font(.body)
                .foregroundStyle(AppColor.text.opacity(0.7))
                .multilineTextAlignment(.center)

            TextField("e.g. \"Workout\"", text: $questName)
                .textFieldStyle(.plain)
                .padding(14)
                .background(AppColor.surface, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                .foregroundStyle(AppColor.text)
                .tint(AppColor.accent)
        }
    }
}

#Preview {
    NameFirstQuestStepView(questName: .constant(""))
        .padding()
        .background(AppColor.background)
}
