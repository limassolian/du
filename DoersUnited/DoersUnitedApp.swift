import SwiftUI

/// Doers United - Premium Event-Centric Networking App
/// "What is the fastest way for me to meet the right person?"
@main
struct DoersUnitedApp: App {
    @StateObject private var appState = AppState()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appState)
                .preferredColorScheme(appState.colorScheme)
        }
    }
}

// MARK: - App State

/// Global app state for cross-cutting concerns
@MainActor
final class AppState: ObservableObject {
    @Published var colorScheme: ColorScheme? = nil
    @Published var selectedLocation: Location? = nil
    @Published var isAuthenticated: Bool = true // Assume authenticated for UI design
    @Published var unreadConnectionRequests: Int = 2
}
