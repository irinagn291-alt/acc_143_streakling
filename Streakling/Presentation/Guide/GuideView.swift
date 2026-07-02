import SwiftUI

struct GuideView: View {
    var body: some View {
        ZStack {
            AppColor.background.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 14) {
                    ForEach(GuideContent.articles) { article in
                        NavigationLink {
                            GuideArticleView(article: article)
                        } label: {
                            GuideArticleCard(article: article)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Habit Guide")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct GuideArticleCard: View {
    let article: GuideArticle

    var body: some View {
        GlowCard(glowColor: AppColor.secondary) {
            HStack(spacing: 14) {
                Image(systemName: article.symbolName)
                    .font(.title2)
                    .foregroundStyle(AppColor.accent)
                    .frame(width: 40)
                VStack(alignment: .leading, spacing: 3) {
                    Text(article.title)
                        .font(.body.weight(.semibold))
                        .foregroundStyle(AppColor.text)
                    Text(article.subtitle)
                        .font(.caption)
                        .foregroundStyle(AppColor.text.opacity(0.6))
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.caption.bold())
                    .foregroundStyle(AppColor.text.opacity(0.4))
            }
        }
    }
}

struct GuideArticleView: View {
    let article: GuideArticle

    var body: some View {
        ZStack {
            AppColor.background.ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    HStack(spacing: 12) {
                        Image(systemName: article.symbolName)
                            .font(.largeTitle)
                            .foregroundStyle(AppColor.accent)
                        VStack(alignment: .leading, spacing: 4) {
                            Text(article.title)
                                .font(.title2.bold())
                                .foregroundStyle(AppColor.text)
                            Text(article.subtitle)
                                .font(.subheadline)
                                .foregroundStyle(AppColor.text.opacity(0.65))
                        }
                    }
                    ForEach(article.sections) { section in
                        GlowCard(glowColor: AppColor.primary) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text(section.heading)
                                    .font(.headline)
                                    .foregroundStyle(AppColor.secondary)
                                Text(section.body)
                                    .font(.body)
                                    .foregroundStyle(AppColor.text.opacity(0.9))
                                    .lineSpacing(3)
                            }
                        }
                    }
                }
                .padding()
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        GuideView()
    }
}
