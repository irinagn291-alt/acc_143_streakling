import SwiftUI
import Charts

struct QuestDetailView: View {
    @State private var viewModel: QuestDetailViewModel

    init(quest: Quest, dependencies: AppDependencies) {
        _viewModel = State(initialValue: QuestDetailViewModel(quest: quest, dependencies: dependencies))
    }

    var body: some View {
        ZStack {
            AppColor.background.ignoresSafeArea()
            if viewModel.isLoading {
                ProgressView().tint(AppColor.accent)
            } else {
                ScrollView {
                    VStack(spacing: 20) {
                        statsRow
                        weekdayChartCard
                        historyCard
                    }
                    .padding()
                }
            }
        }
        .navigationTitle(viewModel.quest.name)
        .navigationBarTitleDisplayMode(.inline)
        .task { await viewModel.load() }
    }

    private var statsRow: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                DetailStatPill(title: "Current Streak", value: "\(viewModel.quest.currentStreak)d", tint: AppColor.secondary)
                DetailStatPill(title: "Best Streak", value: "\(viewModel.quest.bestStreak)d", tint: AppColor.accent)
            }
            HStack(spacing: 12) {
                DetailStatPill(title: "Completions", value: "\(viewModel.completions.count)", tint: AppColor.primary)
                DetailStatPill(title: "XP Earned", value: "\(viewModel.totalXPFromQuest)", tint: AppColor.secondary)
            }
        }
    }

    private var weekdayChartCard: some View {
        GlowCard(glowColor: AppColor.secondary) {
            VStack(alignment: .leading, spacing: 12) {
                Text("Activity by Weekday")
                    .font(.headline)
                    .foregroundStyle(AppColor.text)
                Chart(viewModel.weekdayActivity) { point in
                    BarMark(x: .value("Day", point.weekdayName), y: .value("Completions", point.count))
                        .foregroundStyle(AppColor.primary.gradient)
                        .cornerRadius(4)
                }
                .frame(height: 160)
            }
        }
    }

    private var historyCard: some View {
        GlowCard(glowColor: AppColor.accent) {
            VStack(alignment: .leading, spacing: 10) {
                Text("Completion History")
                    .font(.headline)
                    .foregroundStyle(AppColor.text)
                if viewModel.completions.isEmpty {
                    Text("No completions yet — the first one starts your streak.")
                        .font(.caption)
                        .foregroundStyle(AppColor.text.opacity(0.6))
                } else {
                    ForEach(viewModel.completions.prefix(30)) { completion in
                        HStack {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(AppColor.secondary)
                            Text(completion.date.formatted(.dateTime.weekday(.wide).day().month()))
                                .font(.subheadline)
                                .foregroundStyle(AppColor.text)
                            Spacer()
                            Text("+\(completion.xpAwarded) XP")
                                .font(.caption.bold())
                                .foregroundStyle(AppColor.accent)
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
        }
    }
}

private struct DetailStatPill: View {
    let title: String
    let value: String
    let tint: Color

    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.title3.bold())
                .foregroundStyle(tint)
            Text(title)
                .font(.caption)
                .foregroundStyle(AppColor.text.opacity(0.7))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(AppColor.surface, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

#Preview {
    NavigationStack {
        QuestDetailView(quest: Quest(name: "Workout", order: 0), dependencies: PreviewDependenciesFactory.make())
    }
}
