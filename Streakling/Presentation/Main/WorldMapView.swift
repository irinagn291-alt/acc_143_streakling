import SwiftUI

struct WorldMapView: View {
    @State private var viewModel: WorldMapViewModel

    init(dependencies: AppDependencies) {
        _viewModel = State(initialValue: WorldMapViewModel(dependencies: dependencies))
    }

    var body: some View {
        NavigationStack {
            ZStack {
                AppColor.background.ignoresSafeArea()
                content
                ConfettiView(isActive: viewModel.celebrationTick > 0)
            }
            .navigationTitle("World Map")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        viewModel.isFriendSheetPresented = true
                    } label: {
                        Image(systemName: "person.2.fill")
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        viewModel.isCreateQuestSheetPresented = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                    }
                }
            }
            .onAppear { Task { await viewModel.load() } }
            .sheet(isPresented: $viewModel.isCreateQuestSheetPresented) {
                CreateQuestSheet(
                    questName: $viewModel.newQuestName,
                    isSaving: viewModel.isSavingQuest,
                    errorMessage: viewModel.createQuestErrorMessage,
                    onSave: { Task { await viewModel.createQuest() } },
                    onCancel: { viewModel.isCreateQuestSheetPresented = false }
                )
            }
            .sheet(isPresented: $viewModel.isFriendSheetPresented) {
                FriendShareSheet(
                    nickname: $viewModel.nickname,
                    importCode: $viewModel.importCode,
                    shareCode: viewModel.shareCode,
                    friends: viewModel.friends,
                    errorMessage: viewModel.importErrorMessage,
                    onGenerate: { Task { await viewModel.generateShareCode() } },
                    onImport: { Task { await viewModel.importFriendCode() } },
                    onClose: { viewModel.isFriendSheetPresented = false }
                )
            }
            .alert("Oops", isPresented: errorBinding) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(viewModel.errorMessage ?? "")
            }
        }
    }

    private var errorBinding: Binding<Bool> {
        Binding(
            get: { viewModel.errorMessage != nil },
            set: { isPresented in if !isPresented { viewModel.errorMessage = nil } }
        )
    }

    @ViewBuilder
    private var content: some View {
        if viewModel.isLoading {
            ProgressView().tint(AppColor.accent)
        } else if viewModel.quests.isEmpty {
            EmptyMapStateView(onCreateQuest: { viewModel.isCreateQuestSheetPresented = true })
        } else {
            ScrollViewReader { proxy in
                ScrollView {
                    VStack(spacing: 16) {
                        if let boss = viewModel.weeklyBoss {
                            WeeklyBossCard(boss: boss)
                                .padding(.horizontal)
                        }
                        WorldMapPathCanvas(
                            quests: viewModel.quests,
                            avatar: viewModel.avatar,
                            onTapQuest: { quest in Task { await viewModel.completeQuest(quest) } }
                        )
                    }
                    .padding(.top, 8)
                    .padding(.bottom, 32)
                }
                .onAppear { scrollToCurrentNode(proxy) }
                .onChange(of: viewModel.celebrationTick) { _, _ in scrollToCurrentNode(proxy) }
            }
        }
    }

    private func scrollToCurrentNode(_ proxy: ScrollViewProxy) {
        guard let current = viewModel.quests.last(where: \.isUnlocked) else { return }
        withAnimation {
            proxy.scrollTo(current.id, anchor: .center)
        }
    }
}
