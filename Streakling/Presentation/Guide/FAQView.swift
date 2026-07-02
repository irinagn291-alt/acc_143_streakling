import SwiftUI

private struct FAQItem: Identifiable {
    let id: String
    let question: String
    let answer: String
}

struct FAQView: View {
    @State private var expandedID: String?

    private let items: [FAQItem] = [
        FAQItem(
            id: "streak",
            question: "How do streaks work?",
            answer: "Complete a quest's stage once per calendar day to keep its streak going. Miss a day and the current streak resets to zero — but your best streak is kept forever in Personal Records."
        ),
        FAQItem(
            id: "unlock",
            question: "How do I unlock the next node on the map?",
            answer: "Reach a 3-day streak on your latest quest. The path extends and you can name a new quest for the next node."
        ),
        FAQItem(
            id: "xp",
            question: "What is XP for?",
            answer: "Each completed stage grants XP. Every 100 XP raises your hero's level, and levels unlock cosmetic mascot skins. XP never expires and is never spent."
        ),
        FAQItem(
            id: "boss",
            question: "What is the Weekly Boss?",
            answer: "A weekly challenge: complete a target number of stages before the week ends to claim a bonus XP reward. It resets every week and never punishes you for missing it."
        ),
        FAQItem(
            id: "skins",
            question: "Do skins or mascots affect gameplay?",
            answer: "No. Mascots and skins are purely visual. There are no chance-based mechanics, no purchases, and no real-world rewards anywhere in Streakling."
        ),
        FAQItem(
            id: "friends",
            question: "How does friend sharing work?",
            answer: "Generate a share code in the map tab and send it to a friend any way you like. When they import it, your mascot and progress snapshot appear on their map. Nothing is sent to any server — codes are just text."
        ),
        FAQItem(
            id: "data",
            question: "Where is my data stored?",
            answer: "Everything lives locally on your device. Resetting progress in Settings permanently deletes quests, streaks, and XP from this device."
        ),
        FAQItem(
            id: "midnight",
            question: "I completed a stage at 23:59 — does it count?",
            answer: "Yes. Days follow your device's calendar, so any completion before midnight local time counts for that day."
        ),
    ]

    var body: some View {
        ZStack {
            AppColor.background.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 12) {
                    ForEach(items) { item in
                        FAQCard(item: item, isExpanded: expandedID == item.id) {
                            withAnimation(.snappy) {
                                expandedID = expandedID == item.id ? nil : item.id
                            }
                        }
                    }
                }
                .padding()
            }
        }
        .navigationTitle("FAQ")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct FAQCard: View {
    let item: FAQItem
    let isExpanded: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Text(item.question)
                        .font(.body.weight(.semibold))
                        .foregroundStyle(AppColor.text)
                        .multilineTextAlignment(.leading)
                    Spacer()
                    Image(systemName: "chevron.down")
                        .font(.caption.bold())
                        .foregroundStyle(AppColor.accent)
                        .rotationEffect(.degrees(isExpanded ? 180 : 0))
                }
                if isExpanded {
                    Text(item.answer)
                        .font(.subheadline)
                        .foregroundStyle(AppColor.text.opacity(0.75))
                        .lineSpacing(3)
                }
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(AppColor.surface, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .strokeBorder(AppColor.secondary.opacity(isExpanded ? 0.4 : 0.15), lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    NavigationStack {
        FAQView()
    }
}
