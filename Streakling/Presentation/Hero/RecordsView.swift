import SwiftUI

struct RecordsView: View {
    @State private var viewModel: RecordsViewModel

    init(dependencies: AppDependencies) {
        _viewModel = State(initialValue: RecordsViewModel(dependencies: dependencies))
    }

    var body: some View {
        ZStack {
            AppColor.background.ignoresSafeArea()
            if viewModel.isLoading {
                ProgressView().tint(AppColor.accent)
            } else {
                ScrollView {
                    VStack(spacing: 14) {
                        ForEach(viewModel.records) { record in
                            RecordRowCard(record: record)
                        }
                    }
                    .padding()
                }
            }
        }
        .navigationTitle("Personal Records")
        .navigationBarTitleDisplayMode(.inline)
        .task { await viewModel.load() }
    }
}

private struct RecordRowCard: View {
    let record: PersonalRecord

    var body: some View {
        GlowCard(glowColor: AppColor.secondary) {
            HStack(spacing: 14) {
                Image(systemName: record.symbolName)
                    .font(.title2)
                    .foregroundStyle(AppColor.accent)
                    .frame(width: 40)
                VStack(alignment: .leading, spacing: 3) {
                    Text(record.title)
                        .font(.subheadline)
                        .foregroundStyle(AppColor.text.opacity(0.7))
                    Text(record.value)
                        .font(.title3.bold())
                        .foregroundStyle(AppColor.text)
                    Text(record.detail)
                        .font(.caption)
                        .foregroundStyle(AppColor.text.opacity(0.55))
                }
                Spacer()
            }
        }
    }
}

#Preview {
    NavigationStack {
        RecordsView(dependencies: PreviewDependenciesFactory.make())
    }
}
