import SwiftUI

/// Lets the player export a share code with their own progress, and import a friend's
/// code to view their progress read-only. No accounts, no networking.
struct FriendShareSheet: View {
    @Binding var nickname: String
    @Binding var importCode: String
    let shareCode: String?
    let friends: [FriendProgress]
    let errorMessage: String?
    let onGenerate: () -> Void
    let onImport: () -> Void
    let onClose: () -> Void

    var body: some View {
        NavigationStack {
            List {
                Section("Share Your Progress") {
                    TextField("Your nickname", text: $nickname)
                    Button("Generate Code", action: onGenerate)
                    if let shareCode {
                        Text(shareCode)
                            .font(.system(.footnote, design: .monospaced))
                            .foregroundStyle(AppColor.secondary)
                            .textSelection(.enabled)
                    }
                }

                Section("Add a Friend by Code") {
                    TextField("Paste your friend's code", text: $importCode)
                    Button("Import", action: onImport)
                    if let errorMessage {
                        Text(errorMessage)
                            .font(.caption)
                            .foregroundStyle(.red)
                    }
                }

                if !friends.isEmpty {
                    Section("Friends' Progress (view-only)") {
                        ForEach(friends) { friend in
                            FriendProgressRow(friend: friend)
                        }
                    }
                }
            }
            .navigationTitle("Co-op Quest")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done", action: onClose)
                }
            }
        }
    }
}

private struct FriendProgressRow: View {
    let friend: FriendProgress

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(friend.nickname).font(.subheadline.bold())
            Text("Level \(friend.level) · \(friend.totalXP) XP · best streak \(friend.longestStreak)")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    FriendShareSheet(
        nickname: .constant("Player"),
        importCode: .constant(""),
        shareCode: nil,
        friends: [],
        errorMessage: nil,
        onGenerate: {},
        onImport: {},
        onClose: {}
    )
}
