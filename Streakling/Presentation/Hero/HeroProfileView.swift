import SwiftUI

struct HeroProfileView: View {
    private let dependencies: AppDependencies
    @State private var viewModel: HeroProfileViewModel

    init(dependencies: AppDependencies) {
        self.dependencies = dependencies
        _viewModel = State(initialValue: HeroProfileViewModel(dependencies: dependencies))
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
                            heroCard
                            statRow
                            skinsCard
                            linksCard
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Hero")
            .task { await viewModel.load() }
        }
    }

    private var heroCard: some View {
        GlowCard(glowColor: AppColor.primary) {
            VStack(spacing: 14) {
                if let avatar = viewModel.avatar {
                    ZStack {
                        Circle()
                            .fill(MascotSkinPalette.tint(for: avatar.equippedSkin).opacity(0.2))
                            .frame(width: 110, height: 110)
                        Image(systemName: avatar.mascot.symbolName)
                            .font(.system(size: 48))
                            .foregroundStyle(MascotSkinPalette.tint(for: avatar.equippedSkin))
                    }
                    Text(avatar.mascot.displayName)
                        .font(.title3.bold())
                        .foregroundStyle(AppColor.text)
                    VStack(spacing: 6) {
                        Text("Level \(avatar.level)")
                            .font(.headline)
                            .foregroundStyle(AppColor.accent)
                        ProgressView(value: avatar.levelProgress)
                            .tint(AppColor.accent)
                        Text("\(avatar.xpIntoCurrentLevel) / \(avatar.xpForNextLevel) XP to next level")
                            .font(.caption)
                            .foregroundStyle(AppColor.text.opacity(0.7))
                    }
                }
            }
            .frame(maxWidth: .infinity)
        }
    }

    private var statRow: some View {
        HStack(spacing: 12) {
            HeroStatPill(title: "Completions", value: "\(viewModel.totalCompletions)", tint: AppColor.secondary)
            HeroStatPill(title: "Best Streak", value: "\(viewModel.bestStreak)", tint: AppColor.accent)
            HeroStatPill(title: "Quests", value: "\(viewModel.activeQuests)", tint: AppColor.primary)
        }
    }

    private var skinsCard: some View {
        GlowCard(glowColor: AppColor.secondary) {
            VStack(alignment: .leading, spacing: 14) {
                Text("Mascot Skins")
                    .font(.headline)
                    .foregroundStyle(AppColor.text)
                Text("Cosmetic only — earned with levels, never affects progress.")
                    .font(.caption)
                    .foregroundStyle(AppColor.text.opacity(0.6))
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(MascotSkin.allCases) { skin in
                            SkinSwatch(
                                skin: skin,
                                isUnlocked: viewModel.isSkinUnlocked(skin),
                                isEquipped: viewModel.avatar?.equippedSkin == skin,
                                mascotSymbol: viewModel.avatar?.mascot.symbolName ?? "pawprint.fill"
                            ) {
                                Task { await viewModel.equip(skin) }
                            }
                        }
                    }
                }
            }
        }
    }

    private var linksCard: some View {
        GlowCard(glowColor: AppColor.accent) {
            VStack(spacing: 0) {
                NavigationLink {
                    AchievementsView(dependencies: dependencies)
                } label: {
                    HeroLinkRow(symbol: "rosette", title: "Achievements", subtitle: "Milestone badges for your journey")
                }
                Divider().overlay(AppColor.text.opacity(0.1))
                NavigationLink {
                    RecordsView(dependencies: dependencies)
                } label: {
                    HeroLinkRow(symbol: "trophy.fill", title: "Personal Records", subtitle: "Your all-time bests")
                }
            }
        }
    }
}

private struct HeroStatPill: View {
    let title: String
    let value: String
    let tint: Color

    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.title3.bold())
                .foregroundStyle(tint)
            Text(title)
                .font(.caption2)
                .foregroundStyle(AppColor.text.opacity(0.7))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(AppColor.surface, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

private struct SkinSwatch: View {
    let skin: MascotSkin
    let isUnlocked: Bool
    let isEquipped: Bool
    let mascotSymbol: String
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 8) {
                ZStack {
                    Circle()
                        .fill(MascotSkinPalette.tint(for: skin).opacity(isUnlocked ? 0.25 : 0.08))
                        .frame(width: 64, height: 64)
                    if isUnlocked {
                        Image(systemName: mascotSymbol)
                            .font(.title2)
                            .foregroundStyle(MascotSkinPalette.tint(for: skin))
                    } else {
                        Image(systemName: "lock.fill")
                            .font(.title3)
                            .foregroundStyle(AppColor.text.opacity(0.35))
                    }
                    if isEquipped {
                        Circle()
                            .strokeBorder(AppColor.accent, lineWidth: 2.5)
                            .frame(width: 64, height: 64)
                    }
                }
                Text(skin.displayName)
                    .font(.caption)
                    .foregroundStyle(AppColor.text.opacity(isUnlocked ? 0.9 : 0.5))
                Text(isUnlocked ? (isEquipped ? "Equipped" : "Tap to equip") : "Level \(skin.unlockLevel)")
                    .font(.caption2)
                    .foregroundStyle(isEquipped ? AppColor.accent : AppColor.text.opacity(0.5))
            }
        }
        .buttonStyle(.plain)
        .disabled(!isUnlocked)
    }
}

private struct HeroLinkRow: View {
    let symbol: String
    let title: String
    let subtitle: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: symbol)
                .font(.title3)
                .foregroundStyle(AppColor.accent)
                .frame(width: 32)
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.body.weight(.semibold))
                    .foregroundStyle(AppColor.text)
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(AppColor.text.opacity(0.6))
            }
            Spacer()
            Image(systemName: "chevron.right")
                .font(.caption.bold())
                .foregroundStyle(AppColor.text.opacity(0.4))
        }
        .padding(.vertical, 10)
        .contentShape(Rectangle())
    }
}

#Preview {
    HeroProfileView(dependencies: PreviewDependenciesFactory.make())
}
