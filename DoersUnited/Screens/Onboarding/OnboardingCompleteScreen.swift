import SwiftUI

// MARK: - Onboarding Complete Screen

/// Final screen showing profile summary and success
///
/// Layout:
/// 1. Success animation (checkmark)
/// 2. Profile preview card
/// 3. "Start Networking" CTA
///
/// Design:
/// - Celebration moment
/// - Confirms what was set up
/// - Clear single action to begin
struct OnboardingCompleteScreen: View {
    let data: OnboardingData
    let onStart: () -> Void

    @State private var checkmarkScale: CGFloat = 0
    @State private var checkmarkOpacity: Double = 0
    @State private var contentOpacity: Double = 0
    @State private var confettiTrigger = false

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            // Success checkmark
            successCheckmark
                .padding(.bottom, DUSpacing.xl)

            // Title
            VStack(spacing: DUSpacing.sm) {
                Text("You're all set!")
                    .font(DUFont.displayMedium)
                    .foregroundStyle(textPrimaryColor)

                Text("Your profile is ready. Start networking\nand meet the right people.")
                    .font(DUFont.bodyLarge)
                    .foregroundStyle(textSecondaryColor)
                    .multilineTextAlignment(.center)
            }
            .opacity(contentOpacity)
            .padding(.bottom, DUSpacing.xxl)

            // Profile preview
            profilePreviewCard
                .opacity(contentOpacity)

            Spacer()

            // Start button
            Button(action: onStart) {
                HStack {
                    Text("Start Networking")
                        .font(DUFont.buttonLarge)

                    Image(systemName: "arrow.right")
                        .font(.system(size: 16, weight: .semibold))
                }
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(
                    RoundedRectangle(cornerRadius: DURadius.xl)
                        .fill(DUColors.primary)
                )
            }
            .buttonStyle(.plain)
            .opacity(contentOpacity)
            .padding(.horizontal, DUSpacing.screenHorizontal)
            .padding(.bottom, DUSpacing.xxl)
        }
        .onAppear {
            runSuccessAnimation()
        }
    }

    // MARK: - Success Checkmark

    private var successCheckmark: some View {
        ZStack {
            // Outer glow
            Circle()
                .fill(
                    RadialGradient(
                        colors: [
                            DUColors.success.opacity(0.3),
                            DUColors.success.opacity(0)
                        ],
                        center: .center,
                        startRadius: 40,
                        endRadius: 100
                    )
                )
                .frame(width: 200, height: 200)

            // Inner circle
            Circle()
                .fill(DUColors.success)
                .frame(width: 100, height: 100)
                .overlay(
                    Image(systemName: "checkmark")
                        .font(.system(size: 48, weight: .bold))
                        .foregroundStyle(.white)
                )
                .shadow(color: DUColors.success.opacity(0.4), radius: 20, x: 0, y: 10)
        }
        .scaleEffect(checkmarkScale)
        .opacity(checkmarkOpacity)
    }

    // MARK: - Profile Preview Card

    private var profilePreviewCard: some View {
        VStack(spacing: DUSpacing.md) {
            // Avatar placeholder with initials
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [DUColors.primary, DUColors.accent],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 72, height: 72)

                Text(initials)
                    .font(DUFont.headingLarge)
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
            }

            // Name and title
            VStack(spacing: DUSpacing.xxxs) {
                Text("\(data.firstName) \(data.lastName)")
                    .font(DUFont.headingMedium)
                    .foregroundStyle(textPrimaryColor)

                Text("\(data.title) at \(data.company)")
                    .font(DUFont.bodyMedium)
                    .foregroundStyle(textSecondaryColor)
            }

            // Role badge
            if let role = data.role {
                Text(role.displayName)
                    .font(DUFont.buttonSmall)
                    .foregroundStyle(textPrimaryColor)
                    .padding(.horizontal, DUSpacing.sm)
                    .padding(.vertical, DUSpacing.xxs)
                    .background(
                        Capsule()
                            .stroke(borderColor, lineWidth: 1)
                    )
            }

            // Looking for tags
            if !data.lookingFor.isEmpty {
                VStack(spacing: DUSpacing.xxs) {
                    Text("Looking for")
                        .font(DUFont.caption)
                        .foregroundStyle(textSecondaryColor)

                    FlowLayout(spacing: DUSpacing.xxxs) {
                        ForEach(Array(data.lookingFor.prefix(3))) { tag in
                            Text(tag.rawValue)
                                .font(DUFont.badge)
                                .foregroundStyle(DUColors.primary)
                                .padding(.horizontal, DUSpacing.xxs)
                                .padding(.vertical, 2)
                                .background(
                                    Capsule()
                                        .fill(DUColors.primary.opacity(0.1))
                                )
                        }

                        if data.lookingFor.count > 3 {
                            Text("+\(data.lookingFor.count - 3)")
                                .font(DUFont.badge)
                                .foregroundStyle(textSecondaryColor)
                        }
                    }
                }
            }
        }
        .padding(DUSpacing.lg)
        .frame(maxWidth: .infinity)
        .background(cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: DURadius.xl))
        .overlay(
            RoundedRectangle(cornerRadius: DURadius.xl)
                .stroke(borderColor, lineWidth: 1)
        )
        .padding(.horizontal, DUSpacing.screenHorizontal)
    }

    // MARK: - Animation

    private func runSuccessAnimation() {
        // Checkmark appears with bounce
        withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) {
            checkmarkScale = 1
            checkmarkOpacity = 1
        }

        // Content fades in
        withAnimation(.easeOut(duration: 0.4).delay(0.3)) {
            contentOpacity = 1
        }

        // Haptic feedback
        let impactFeedback = UIImpactFeedbackGenerator(style: .medium)
        impactFeedback.impactOccurred()
    }

    // MARK: - Helpers

    private var initials: String {
        let first = data.firstName.prefix(1)
        let last = data.lastName.prefix(1)
        return "\(first)\(last)".uppercased()
    }

    // MARK: - Colors

    private var textPrimaryColor: Color {
        colorScheme == .dark ? DUColors.textPrimaryDark : DUColors.textPrimaryLight
    }

    private var textSecondaryColor: Color {
        colorScheme == .dark ? DUColors.textSecondaryDark : DUColors.textSecondaryLight
    }

    private var cardBackground: Color {
        colorScheme == .dark ? DUColors.surfaceDark : DUColors.surfaceLight
    }

    private var borderColor: Color {
        colorScheme == .dark ? DUColors.borderDark : DUColors.borderLight
    }
}

// MARK: - Preview

#Preview {
    OnboardingCompleteScreen(
        data: OnboardingData(
            role: .founder,
            lookingFor: [.introductionsToInvestors, .marketExpansion, .hiring, .partnerships],
            firstName: "John",
            lastName: "Doe",
            title: "CEO",
            company: "Acme Inc"
        )
    ) {}
}
