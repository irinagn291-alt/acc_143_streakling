import SwiftUI

struct MainTabView: View {
    let dependencies: AppDependencies

    var body: some View {
        TabView {
            WorldMapView(dependencies: dependencies)
                .tabItem { Label("Map", systemImage: "map.fill") }
            JournalView(dependencies: dependencies)
                .tabItem { Label("Journal", systemImage: "book.closed.fill") }
            DashboardView(dependencies: dependencies)
                .tabItem { Label("Analytics", systemImage: "chart.bar.fill") }
            HeroProfileView(dependencies: dependencies)
                .tabItem { Label("Hero", systemImage: "person.fill") }
            SettingsView(dependencies: dependencies)
                .tabItem { Label("Settings", systemImage: "gearshape.fill") }
        }
        .tint(AppColor.accent)
    }
}

#Preview {
    MainTabView(dependencies: PreviewDependenciesFactory.make())
}
