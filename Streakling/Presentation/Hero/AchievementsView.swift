import SwiftUI

struct AchievementsView: View {
    @State private var viewModel: AchievementsViewModel

    init(dependencies: AppDependencies) {
        _viewModel = State(initialValue: AchievementsViewModel(dependencies: dependencies))
    }

    private let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        ZStack {
            AppColor.background.ignoresSafeArea()
            if viewModel.isLoading {
                ProgressView().tint(AppColor.accent)
            } else {
                ScrollView {
                    VStack(spacing: 16) {
                        headerCard
                        LazyVGrid(columns: columns, spacing: 14) {
                            ForEach(viewModel.achievements) { achievement in
                                AchievementBadgeCard(achievement: achievement)
                            }
                        }
                    }
                    .padding()
                }
            }
        }
        .navigationTitle("Achievements")
        .navigationBarTitleDisplayMode(.inline)
        .task { await viewModel.load() }
    }

    private var headerCard: some View {
        GlowCard(glowColor: AppColor.accent) {
            HStack {
                Image(systemName: "rosette")
                    .font(.largeTitle)
                    .foregroundStyle(AppColor.accent)
                VStack(alignment: .leading, spacing: 4) {
                    Text("\(viewModel.unlockedCount) of \(viewModel.achievements.count) unlocked")
                        .font(.headline)
                        .foregroundStyle(AppColor.text)
                    Text("Badges are cosmetic milestones of your own journey.")
                        .font(.caption)
                        .foregroundStyle(AppColor.text.opacity(0.6))
                }
                Spacer()
            }
        }
    }
}

private struct AchievementBadgeCard: View {
    let achievement: Achievement

    var body: some View {
        VStack(spacing: 10) {
            ZStack {
                Circle()
                    .fill((achievement.isUnlocked ? AppColor.accent : AppColor.text).opacity(achievement.isUnlocked ? 0.2 : 0.06))
                    .frame(width: 58, height: 58)
                Image(systemName: achievement.symbolName)
                    .font(.title2)
                    .foregroundStyle(achievement.isUnlocked ? AppColor.accent : AppColor.text.opacity(0.3))
            }
            Text(achievement.title)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(AppColor.text.opacity(achievement.isUnlocked ? 1 : 0.55))
                .multilineTextAlignment(.center)
            Text(achievement.detail)
                .font(.caption2)
                .foregroundStyle(AppColor.text.opacity(0.55))
                .multilineTextAlignment(.center)
            if !achievement.isUnlocked {
                ProgressView(value: achievement.progress)
                    .tint(AppColor.secondary)
                    .padding(.horizontal, 8)
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, minHeight: 160, alignment: .top)
        .background(AppColor.surface, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .strokeBorder(
                    (achievement.isUnlocked ? AppColor.accent : AppColor.text).opacity(achievement.isUnlocked ? 0.4 : 0.08),
                    lineWidth: 1
                )
        )
    }
}

#Preview {
    NavigationStack {
        AchievementsView(dependencies: PreviewDependenciesFactory.make())
    }
}
