import SwiftUI

// MARK: - Content View (Root Navigation)

/// Root view containing the tab bar navigation
/// Navigation Philosophy:
/// - Tab bar is always visible (premium apps don't hide the bar)
/// - Each tab has its own navigation stack
/// - Modals for filters, detail actions
/// - Push navigation for drill-down (event detail, profile)
struct ContentView: View {
    @State private var selectedTab: AppTab = .home
    @EnvironmentObject private var appState: AppState

    var body: some View {
        TabView(selection: $selectedTab) {
            ForEach(AppTab.allCases) { tab in
                tabContent(for: tab)
                    .tabItem {
                        Label(tab.title, systemImage: tabIcon(for: tab))
                    }
                    .tag(tab)
            }
        }
        .tint(DUColors.primary)
    }

    @ViewBuilder
    private func tabContent(for tab: AppTab) -> some View {
        switch tab {
        case .home:
            HomeTab()
        case .people:
            PeopleTab(badgeCount: appState.unreadConnectionRequests)
        case .networking:
            NetworkingTab()
        case .events:
            EventsTab()
        case .profile:
            ProfileTab()
        }
    }

    private func tabIcon(for tab: AppTab) -> String {
        selectedTab == tab ? tab.selectedIconName : tab.iconName
    }
}

// MARK: - Tab Wrappers

/// Home Tab - Entry point, orientation & quick actions
struct HomeTab: View {
    var body: some View {
        NavigationStack {
            HomeScreen()
        }
    }
}

/// People Tab - Connection requests & network
struct PeopleTab: View {
    var badgeCount: Int

    var body: some View {
        NavigationStack {
            PeopleScreen()
        }
        .badge(badgeCount > 0 ? badgeCount : 0)
    }
}

/// Networking Tab - AI SuperConnector (SuperDoer)
struct NetworkingTab: View {
    var body: some View {
        NavigationStack {
            NetworkingScreen()
        }
    }
}

/// Events Tab - Event discovery & details
struct EventsTab: View {
    var body: some View {
        NavigationStack {
            EventsScreen()
        }
    }
}

/// Profile Tab - Current user's profile
struct ProfileTab: View {
    var body: some View {
        NavigationStack {
            MyProfileScreen()
        }
    }
}

// MARK: - Preview

#Preview {
    ContentView()
        .environmentObject(AppState())
}
