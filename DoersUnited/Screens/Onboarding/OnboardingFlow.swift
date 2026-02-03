import SwiftUI

// MARK: - Onboarding Flow

/// Onboarding coordinator that manages the multi-step onboarding process
///
/// Flow:
/// 1. Welcome (animated logo reveal)
/// 2. Value proposition pages (3 swipeable)
/// 3. Role selection (Founder/Investor/Operator)
/// 4. "Looking for" selection
/// 5. Profile setup (name, title, company)
/// 6. Complete (ready to network)
///
/// Design Philosophy:
/// - Premium, calm, intentional
/// - Progress indicator shows advancement
/// - Can skip to complete (with defaults)
/// - Data collected informs matching algorithm
struct OnboardingFlow: View {
    @Binding var isOnboardingComplete: Bool

    @State private var currentStep: OnboardingStep = .welcome
    @State private var onboardingData = OnboardingData()

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        ZStack {
            // Background
            backgroundColor.ignoresSafeArea()

            // Content
            VStack(spacing: 0) {
                // Progress indicator (hidden on welcome and complete)
                if currentStep.showsProgress {
                    progressIndicator
                        .padding(.top, DUSpacing.md)
                }

                // Step content
                stepContent
            }
        }
        .animation(.easeInOut(duration: 0.3), value: currentStep)
    }

    // MARK: - Progress Indicator

    private var progressIndicator: some View {
        HStack(spacing: DUSpacing.xxs) {
            ForEach(OnboardingStep.progressSteps, id: \.self) { step in
                Capsule()
                    .fill(step.rawValue <= currentStep.rawValue ? DUColors.primary : progressInactiveColor)
                    .frame(height: 4)
            }
        }
        .padding(.horizontal, DUSpacing.screenHorizontal)
    }

    // MARK: - Step Content

    @ViewBuilder
    private var stepContent: some View {
        switch currentStep {
        case .welcome:
            WelcomeScreen {
                withAnimation { currentStep = .valueProposition }
            }

        case .valueProposition:
            ValuePropositionView {
                withAnimation { currentStep = .roleSelection }
            }

        case .roleSelection:
            RoleSelectionScreen(selectedRole: $onboardingData.role) {
                withAnimation { currentStep = .lookingFor }
            }

        case .lookingFor:
            LookingForScreen(selectedTags: $onboardingData.lookingFor) {
                withAnimation { currentStep = .profileSetup }
            }

        case .profileSetup:
            ProfileSetupScreen(data: $onboardingData) {
                withAnimation { currentStep = .complete }
            }

        case .complete:
            OnboardingCompleteScreen(data: onboardingData) {
                isOnboardingComplete = true
            }
        }
    }

    // MARK: - Colors

    private var backgroundColor: Color {
        colorScheme == .dark ? DUColors.backgroundDark : DUColors.backgroundLight
    }

    private var progressInactiveColor: Color {
        colorScheme == .dark ? DUColors.surfaceSecondaryDark : DUColors.surfaceSecondaryLight
    }
}

// MARK: - Onboarding Step

enum OnboardingStep: Int, CaseIterable {
    case welcome = 0
    case valueProposition = 1
    case roleSelection = 2
    case lookingFor = 3
    case profileSetup = 4
    case complete = 5

    var showsProgress: Bool {
        switch self {
        case .welcome, .complete:
            return false
        default:
            return true
        }
    }

    static var progressSteps: [OnboardingStep] {
        [.valueProposition, .roleSelection, .lookingFor, .profileSetup]
    }
}

// MARK: - Onboarding Data

struct OnboardingData {
    var role: UserRole? = nil
    var lookingFor: Set<LookingForTag> = []
    var firstName: String = ""
    var lastName: String = ""
    var title: String = ""
    var company: String = ""

    var isProfileComplete: Bool {
        !firstName.isEmpty && !lastName.isEmpty && !title.isEmpty && !company.isEmpty
    }
}

// MARK: - Preview

#Preview {
    OnboardingFlow(isOnboardingComplete: .constant(false))
}
