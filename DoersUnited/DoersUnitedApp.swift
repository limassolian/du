import SwiftUI

/// Doers United - Premium Event-Centric Networking App
/// "What is the fastest way for me to meet the right person?"
@main
struct DoersUnitedApp: App {
    @StateObject private var appState = AppState()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(appState)
                .preferredColorScheme(appState.colorScheme)
        }
    }
}

// MARK: - Root View

/// Root view that handles onboarding vs main app flow
struct RootView: View {
    @EnvironmentObject private var appState: AppState

    var body: some View {
        Group {
            if appState.hasCompletedOnboarding {
                ContentView()
            } else {
                OnboardingFlow(isOnboardingComplete: $appState.hasCompletedOnboarding)
            }
        }
        .animation(.easeInOut(duration: 0.3), value: appState.hasCompletedOnboarding)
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

    /// Onboarding completion state
    /// Persisted to UserDefaults for app restarts
    @Published var hasCompletedOnboarding: Bool {
        didSet {
            UserDefaults.standard.set(hasCompletedOnboarding, forKey: "hasCompletedOnboarding")
        }
    }

    /// User's selected role from onboarding
    @Published var userRole: UserRole?

    /// User's networking intents from onboarding
    @Published var lookingFor: Set<LookingForTag> = []

    init() {
        // Load persisted onboarding state
        // Set to false for UI development to always show onboarding
        self.hasCompletedOnboarding = UserDefaults.standard.bool(forKey: "hasCompletedOnboarding")

        // For development: uncomment to always show onboarding
        // self.hasCompletedOnboarding = false
    }

    /// Reset onboarding (for testing/development)
    func resetOnboarding() {
        hasCompletedOnboarding = false
        userRole = nil
        lookingFor = []
    }
}
