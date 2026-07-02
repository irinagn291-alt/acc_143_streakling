import SwiftUI

struct ChooseMascotStepView: View {
    @Binding var selectedMascot: Mascot

    var body: some View {
        VStack(spacing: 20) {
            Text("Create Your Hero")
                .font(.system(.largeTitle, design: .rounded, weight: .heavy))
                .foregroundStyle(AppColor.text)
            Text("Pick a mascot to guide you across the habit map.")
                .font(.body)
                .foregroundStyle(AppColor.text.opacity(0.7))
                .multilineTextAlignment(.center)

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                ForEach(Mascot.allCases) { mascot in
                    MascotOptionCard(
                        mascot: mascot,
                        isSelected: mascot == selectedMascot
                    ) {
                        selectedMascot = mascot
                    }
                }
            }
        }
    }
}

private struct MascotOptionCard: View {
    let mascot: Mascot
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 10) {
                Image(systemName: mascot.symbolName)
                    .font(.system(size: 36))
                    .foregroundStyle(AppColor.accent)
                    .shadow(color: AppColor.accent.opacity(0.6), radius: 8)
                Text(mascot.displayName)
                    .font(.subheadline.bold())
                    .foregroundStyle(AppColor.text)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 20)
            .background(AppColor.surface, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .strokeBorder(isSelected ? AppColor.accent : .clear, lineWidth: 2)
            )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ChooseMascotStepView(selectedMascot: .constant(.fox))
        .padding()
        .background(AppColor.background)
}
