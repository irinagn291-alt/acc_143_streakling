import SwiftUI
import Charts

struct DashboardView: View {
    @State private var viewModel: DashboardViewModel

    init(dependencies: AppDependencies) {
        _viewModel = State(initialValue: DashboardViewModel(dependencies: dependencies))
    }

    var body: some View {
        NavigationStack {
            ZStack {
                AppColor.background.ignoresSafeArea()
                if viewModel.isLoading {
                    ProgressView().tint(AppColor.accent)
                } else if viewModel.questStreaks.isEmpty {
                    EmptyDashboardStateView()
                } else {
                    ScrollView {
                        VStack(spacing: 20) {
                            summaryRow
                            xpChartCard
                            streakChartCard
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Analytics")
            .onAppear { Task { await viewModel.load() } }
        }
    }

    private var summaryRow: some View {
        HStack(spacing: 12) {
            StatPill(title: "Total XP", value: "\(viewModel.totalXP)", tint: AppColor.accent)
            StatPill(title: "Best Streak", value: "\(viewModel.longestStreak)", tint: AppColor.secondary)
        }
    }

    private var xpChartCard: some View {
        GlowCard(glowColor: AppColor.secondary) {
            VStack(alignment: .leading, spacing: 12) {
                Text("XP — Last 14 Days")
                    .font(.headline)
                    .foregroundStyle(AppColor.text)
                Chart(viewModel.dailyXP) { point in
                    BarMark(x: .value("Day", point.day, unit: .day), y: .value("XP", point.xp))
                        .foregroundStyle(AppColor.accent.gradient)
                        .cornerRadius(4)
                }
                .frame(height: 180)
                .chartXAxis {
                    AxisMarks(values: .stride(by: .day, count: 3)) {
                        AxisValueLabel(format: .dateTime.day().month())
                    }
                }
            }
        }
    }

    private var streakChartCard: some View {
        GlowCard(glowColor: AppColor.primary) {
            VStack(alignment: .leading, spacing: 12) {
                Text("Streaks by Quest")
                    .font(.headline)
                    .foregroundStyle(AppColor.text)
                Chart(viewModel.questStreaks) { point in
                    BarMark(x: .value("Quest", point.questName), y: .value("Days", point.currentStreak))
                        .foregroundStyle(by: .value("Type", "Current"))
                        .position(by: .value("Type", "Current"))
                    BarMark(x: .value("Quest", point.questName), y: .value("Days", point.bestStreak))
                        .foregroundStyle(by: .value("Type", "Best"))
                        .position(by: .value("Type", "Best"))
                }
                .chartForegroundStyleScale([
                    "Current": AppColor.secondary,
                    "Best": AppColor.primary,
                ])
                .frame(height: 200)
                .chartLegend(position: .bottom)
            }
        }
    }
}

private struct StatPill: View {
    let title: String
    let value: String
    let tint: Color

    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.title2.bold())
                .foregroundStyle(tint)
            Text(title)
                .font(.caption)
                .foregroundStyle(AppColor.text.opacity(0.7))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background(AppColor.surface, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
    }
}

private struct EmptyDashboardStateView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "chart.xyaxis.line")
                .font(.system(size: 44))
                .foregroundStyle(AppColor.secondary.opacity(0.7))
            Text("No data yet. Complete your first stage on the map to see your analytics.")
                .font(.body)
                .foregroundStyle(AppColor.text.opacity(0.8))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    DashboardView(dependencies: PreviewDependenciesFactory.make())
}
