import Foundation

struct GuideArticle: Identifiable, Equatable, Sendable {
    let id: String
    let title: String
    let subtitle: String
    let symbolName: String
    let sections: [GuideSection]
}

struct GuideSection: Identifiable, Equatable, Sendable {
    let id: String
    let heading: String
    let body: String
}

/// Static, offline habit-building guide content bundled with the app.
enum GuideContent {
    static let articles: [GuideArticle] = [
        GuideArticle(
            id: "start-small",
            title: "Start Ridiculously Small",
            subtitle: "Why tiny quests beat ambitious ones",
            symbolName: "leaf.fill",
            sections: [
                GuideSection(
                    id: "s1",
                    heading: "The two-minute rule",
                    body: "When you create a new quest, scale it down until it takes two minutes or less. \"Read one page\" beats \"read 30 minutes\". The goal of the first weeks is not results — it is showing up every day and keeping the streak alive."
                ),
                GuideSection(
                    id: "s2",
                    heading: "Let the map grow with you",
                    body: "Streakling unlocks the next node on your map after a 3-day streak. That pacing is intentional: one small win at a time. Resist adding five quests at once — a single reliable streak builds more momentum than five fragile ones."
                ),
                GuideSection(
                    id: "s3",
                    heading: "Scale up only after 30 days",
                    body: "Once a tiny habit survives a full month, it has roots. Only then increase difficulty: two pages instead of one, five push-ups instead of two. Your streak history in the Journal tab shows when a habit is ready."
                ),
            ]
        ),
        GuideArticle(
            id: "never-miss-twice",
            title: "Never Miss Twice",
            subtitle: "How to recover when a streak breaks",
            symbolName: "arrow.uturn.backward.circle.fill",
            sections: [
                GuideSection(
                    id: "s1",
                    heading: "Missing once is an accident",
                    body: "Everyone misses a day — travel, illness, life. A broken streak is not a failed habit. The data that matters is your long-term completion rate, which you can check in Analytics, not any single gap."
                ),
                GuideSection(
                    id: "s2",
                    heading: "Missing twice is a decision",
                    body: "The rule that separates people who keep habits from people who lose them: never miss two days in a row. The day after a miss is the most important day of the whole habit. Do the smallest possible version if you must — one push-up still counts."
                ),
                GuideSection(
                    id: "s3",
                    heading: "Your best streak is still yours",
                    body: "Streakling always keeps your best streak on record — check Personal Records in the Hero tab. A reset streak does not erase what you proved to yourself. Beat your own record instead of mourning it."
                ),
            ]
        ),
        GuideArticle(
            id: "habit-stacking",
            title: "Habit Stacking",
            subtitle: "Anchor new quests to existing routines",
            symbolName: "square.stack.3d.up.fill",
            sections: [
                GuideSection(
                    id: "s1",
                    heading: "The formula",
                    body: "\"After I [current habit], I will [new quest].\" After I pour my morning coffee, I will read one page. After I brush my teeth, I will stretch for one minute. The existing routine becomes the trigger, so you never rely on memory or motivation."
                ),
                GuideSection(
                    id: "s2",
                    heading: "Pick a stable anchor",
                    body: "Anchor to things that happen every single day without fail: waking up, meals, commutes, brushing teeth. Avoid anchors that shift around, like \"after work\" when work hours vary."
                ),
                GuideSection(
                    id: "s3",
                    heading: "Name quests with the anchor",
                    body: "When creating a quest in Streakling, put the anchor in its name: \"Stretch after coffee\". Every time you see it on the map, the name rehearses the trigger."
                ),
            ]
        ),
        GuideArticle(
            id: "environment",
            title: "Design Your Environment",
            subtitle: "Make good habits obvious and easy",
            symbolName: "house.fill",
            sections: [
                GuideSection(
                    id: "s1",
                    heading: "Reduce friction",
                    body: "Every step between you and the habit is a chance to skip it. Want to work out in the morning? Lay out your clothes the night before. Want to read? Keep the book on your pillow. Aim to make starting the habit a 20-second decision."
                ),
                GuideSection(
                    id: "s2",
                    heading: "Make cues visible",
                    body: "Habits are triggered by what you see. A guitar in the corner of the room gets played; a guitar in a case in the closet does not. Put the tools of your quests where your eyes land during the day."
                ),
                GuideSection(
                    id: "s3",
                    heading: "One space, one purpose",
                    body: "Where possible, give each habit a place: reading happens in that chair, deep work at that desk. The place itself starts to trigger the behavior, so willpower is needed less and less."
                ),
            ]
        ),
        GuideArticle(
            id: "weekly-boss",
            title: "Beat the Weekly Boss",
            subtitle: "Using weekly targets without burning out",
            symbolName: "shield.lefthalf.filled",
            sections: [
                GuideSection(
                    id: "s1",
                    heading: "Why a weekly target helps",
                    body: "Daily streaks reward consistency; the Weekly Boss rewards volume. Together they cover both failure modes: doing something every day, and doing enough across the week. The boss resets every week, so no bad week follows you."
                ),
                GuideSection(
                    id: "s2",
                    heading: "Front-load your week",
                    body: "Complete stages early in the week while motivation is fresh. A defeated boss by Thursday means the weekend is a bonus, not a debt. Chasing the target on Sunday night is where weekly goals go to die."
                ),
                GuideSection(
                    id: "s3",
                    heading: "The reward is cosmetic on purpose",
                    body: "The boss grants bonus XP toward levels and skins — nothing more. There is no jackpot and no chance mechanic. The real reward is the habit data you accumulate, which no one can take away."
                ),
            ]
        ),
    ]
}
