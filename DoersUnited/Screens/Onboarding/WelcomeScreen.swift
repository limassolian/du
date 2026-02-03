import SwiftUI

// MARK: - Welcome Screen

/// Initial splash screen with animated logo reveal
///
/// Animation sequence:
/// 1. Logo fades in and scales up
/// 2. App name types in
/// 3. Tagline fades in
/// 4. CTA button slides up
///
/// Auto-advances after 3 seconds or tap to continue
struct WelcomeScreen: View {
    let onContinue: () -> Void

    @State private var logoOpacity: Double = 0
    @State private var logoScale: Double = 0.8
    @State private var titleOpacity: Double = 0
    @State private var taglineOpacity: Double = 0
    @State private var buttonOpacity: Double = 0
    @State private var buttonOffset: CGFloat = 50

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            // Logo and branding
            VStack(spacing: DUSpacing.lg) {
                // Animated logo
                animatedLogo

                // App name
                Text("Doers United")
                    .font(.system(size: 36, weight: .bold, design: .default))
                    .foregroundStyle(textPrimaryColor)
                    .opacity(titleOpacity)

                // Tagline
                Text("Meet the right people.\nFaster.")
                    .font(DUFont.bodyLarge)
                    .foregroundStyle(textSecondaryColor)
                    .multilineTextAlignment(.center)
                    .opacity(taglineOpacity)
            }

            Spacer()

            // CTA Button
            Button(action: onContinue) {
                Text("Get Started")
                    .font(DUFont.buttonLarge)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(
                        RoundedRectangle(cornerRadius: DURadius.xl)
                            .fill(DUColors.primary)
                    )
            }
            .buttonStyle(.plain)
            .padding(.horizontal, DUSpacing.screenHorizontal)
            .padding(.bottom, DUSpacing.xxl)
            .opacity(buttonOpacity)
            .offset(y: buttonOffset)
        }
        .onAppear {
            runAnimationSequence()
        }
        .onTapGesture {
            // Skip animation on tap
            completeAnimation()
        }
    }

    // MARK: - Animated Logo

    private var animatedLogo: some View {
        ZStack {
            // Outer glow
            Circle()
                .fill(
                    RadialGradient(
                        colors: [
                            DUColors.primary.opacity(0.3),
                            DUColors.primary.opacity(0)
                        ],
                        center: .center,
                        startRadius: 40,
                        endRadius: 80
                    )
                )
                .frame(width: 160, height: 160)
                .opacity(logoOpacity)

            // Logo circle
            Circle()
                .fill(
                    LinearGradient(
                        colors: [DUColors.primary, DUColors.accent],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 100, height: 100)
                .overlay(
                    // Network icon
                    Image(systemName: "point.3.connected.trianglepath.dotted")
                        .font(.system(size: 40, weight: .medium))
                        .foregroundStyle(.white)
                )
                .shadow(color: DUColors.primary.opacity(0.4), radius: 20, x: 0, y: 10)
        }
        .opacity(logoOpacity)
        .scaleEffect(logoScale)
    }

    // MARK: - Animation Sequence

    private func runAnimationSequence() {
        // Step 1: Logo appears
        withAnimation(.easeOut(duration: 0.6)) {
            logoOpacity = 1
            logoScale = 1
        }

        // Step 2: Title appears
        withAnimation(.easeOut(duration: 0.5).delay(0.4)) {
            titleOpacity = 1
        }

        // Step 3: Tagline appears
        withAnimation(.easeOut(duration: 0.5).delay(0.7)) {
            taglineOpacity = 1
        }

        // Step 4: Button slides up
        withAnimation(.spring(response: 0.5, dampingFraction: 0.7).delay(1.0)) {
            buttonOpacity = 1
            buttonOffset = 0
        }
    }

    private func completeAnimation() {
        withAnimation(.easeOut(duration: 0.2)) {
            logoOpacity = 1
            logoScale = 1
            titleOpacity = 1
            taglineOpacity = 1
            buttonOpacity = 1
            buttonOffset = 0
        }
    }

    // MARK: - Colors

    private var textPrimaryColor: Color {
        colorScheme == .dark ? DUColors.textPrimaryDark : DUColors.textPrimaryLight
    }

    private var textSecondaryColor: Color {
        colorScheme == .dark ? DUColors.textSecondaryDark : DUColors.textSecondaryLight
    }
}

// MARK: - Preview

#Preview {
    WelcomeScreen {}
}
