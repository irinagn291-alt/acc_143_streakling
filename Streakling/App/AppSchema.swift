import SwiftData

/// Central registry of SwiftData model types for Streakling.
/// Add each new @Model type to `allModels` as it is implemented.
enum AppSchema {
    static let allModels: [any PersistentModel.Type] = [
        QuestModel.self,
        QuestCompletionModel.self,
        AvatarModel.self,
        WeeklyBossModel.self,
        FriendProgressModel.self,
    ]
}
