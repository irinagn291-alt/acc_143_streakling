import SwiftUI

struct JournalView: View {
    private let dependencies: AppDependencies
    @State private var viewModel: JournalViewModel

    init(dependencies: AppDependencies) {
        self.dependencies = dependencies
        _viewModel = State(initialValue: JournalViewModel(dependencies: dependencies))
    }

    var body: some View {
        NavigationStack {
            ZStack {
                AppColor.background.ignoresSafeArea()
                if viewModel.isLoading {
                    ProgressView().tint(AppColor.accent)
                } else {
                    ScrollView {
                        VStack(spacing: 20) {
                            calendarCard
                            questListCard
                            logCard
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Journal")
            .task { await viewModel.load() }
        }
    }

    private var calendarCard: some View {
        GlowCard(glowColor: AppColor.primary) {
            VStack(spacing: 14) {
                HStack {
                    Button {
                        viewModel.showPreviousMonth()
                    } label: {
                        Image(systemName: "chevron.left")
                            .foregroundStyle(AppColor.accent)
                    }
                    Spacer()
                    Text(viewModel.monthTitle)
                        .font(.headline)
                        .foregroundStyle(AppColor.text)
                    Spacer()
                    Button {
                        viewModel.showNextMonth()
                    } label: {
                        Image(systemName: "chevron.right")
                            .foregroundStyle(viewModel.canGoForward ? AppColor.accent : AppColor.text.opacity(0.2))
                    }
                    .disabled(!viewModel.canGoForward)
                }
                CalendarHeatmapGrid(cells: viewModel.dayCells)
                HStack(spacing: 6) {
                    Text("Less")
                        .font(.caption2)
                        .foregroundStyle(AppColor.text.opacity(0.5))
                    ForEach(0..<4) { level in
                        RoundedRectangle(cornerRadius: 3)
                            .fill(AppColor.secondary.opacity(level == 0 ? 0.08 : Double(level) * 0.3))
                            .frame(width: 12, height: 12)
                    }
                    Text("More")
                        .font(.caption2)
                        .foregroundStyle(AppColor.text.opacity(0.5))
                }
            }
        }
    }

    private var questListCard: some View {
        GlowCard(glowColor: AppColor.secondary) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Quest Details")
                    .font(.headline)
                    .foregroundStyle(AppColor.text)
                    .padding(.bottom, 6)
                if viewModel.quests.isEmpty {
                    Text("Create your first quest on the map to see its stats here.")
                        .font(.caption)
                        .foregroundStyle(AppColor.text.opacity(0.6))
                } else {
                    ForEach(viewModel.quests.sorted { $0.order < $1.order }) { quest in
                        NavigationLink {
                            QuestDetailView(quest: quest, dependencies: dependencies)
                        } label: {
                            HStack {
                                Image(systemName: quest.isOnFire ? "flame.fill" : "circle.dashed")
                                    .foregroundStyle(quest.isOnFire ? AppColor.accent : AppColor.text.opacity(0.4))
                                Text(quest.name)
                                    .foregroundStyle(AppColor.text)
                                Spacer()
                                Text("\(quest.currentStreak)d")
                                    .font(.caption.bold())
                                    .foregroundStyle(AppColor.secondary)
                                Image(systemName: "chevron.right")
                                    .font(.caption2)
                                    .foregroundStyle(AppColor.text.opacity(0.35))
                            }
                            .padding(.vertical, 8)
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }

    private var logCard: some View {
        GlowCard(glowColor: AppColor.accent) {
            VStack(alignment: .leading, spacing: 10) {
                Text("Recent Activity")
                    .font(.headline)
                    .foregroundStyle(AppColor.text)
                if viewModel.entries.isEmpty {
                    Text("Completed stages will appear here.")
                        .font(.caption)
                        .foregroundStyle(AppColor.text.opacity(0.6))
                } else {
                    ForEach(viewModel.entries) { entry in
                        HStack(spacing: 10) {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(AppColor.secondary)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(entry.questName)
                                    .font(.subheadline)
                                    .foregroundStyle(AppColor.text)
                                Text(entry.date.formatted(.dateTime.day().month().hour().minute()))
                                    .font(.caption2)
                                    .foregroundStyle(AppColor.text.opacity(0.5))
                            }
                            Spacer()
                            Text("+\(entry.xpAwarded) XP")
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

private struct CalendarHeatmapGrid: View {
    let cells: [CalendarDayCell]

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 6), count: 7)

    var body: some View {
        LazyVGrid(columns: columns, spacing: 6) {
            ForEach(cells) { cell in
                if let date = cell.date {
                    VStack(spacing: 2) {
                        Text("\(Calendar.current.component(.day, from: date))")
                            .font(.caption2)
                            .foregroundStyle(AppColor.text.opacity(0.75))
                    }
                    .frame(maxWidth: .infinity, minHeight: 32)
                    .background(
                        RoundedRectangle(cornerRadius: 6)
                            .fill(AppColor.secondary.opacity(intensity(for: cell.completionCount)))
                    )
                } else {
                    Color.clear.frame(minHeight: 32)
                }
            }
        }
    }

    private func intensity(for count: Int) -> Double {
        switch count {
        case 0: 0.06
        case 1: 0.3
        case 2: 0.6
        default: 0.9
        }
    }
}

#Preview {
    JournalView(dependencies: PreviewDependenciesFactory.make())
}
