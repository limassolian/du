import SwiftUI

// MARK: - Role Selection Screen

/// Screen for selecting primary role: Founder, Investor, or Operator
///
/// Design:
/// - Large, tappable cards for each role
/// - Icon + title + description
/// - Selected state with checkmark
/// - Single selection required to continue
struct RoleSelectionScreen: View {
    @Binding var selectedRole: UserRole?
    let onContinue: () -> Void

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        VStack(spacing: 0) {
            // Header
            VStack(spacing: DUSpacing.sm) {
                Text("What's your role?")
                    .font(DUFont.displayMedium)
                    .foregroundStyle(textPrimaryColor)

                Text("This helps us connect you with the right people")
                    .font(DUFont.bodyLarge)
                    .foregroundStyle(textSecondaryColor)
                    .multilineTextAlignment(.center)
            }
            .padding(.horizontal, DUSpacing.screenHorizontal)
            .padding(.top, DUSpacing.xl)

            Spacer()

            // Role cards
            VStack(spacing: DUSpacing.md) {
                ForEach(UserRole.allCases) { role in
                    RoleCard(
                        role: role,
                        isSelected: selectedRole == role
                    ) {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            selectedRole = role
                        }
                    }
                }
            }
            .padding(.horizontal, DUSpacing.screenHorizontal)

            Spacer()

            // Continue button
            Button(action: onContinue) {
                Text("Continue")
                    .font(DUFont.buttonLarge)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(
                        RoundedRectangle(cornerRadius: DURadius.xl)
                            .fill(selectedRole != nil ? DUColors.primary : DUColors.primary.opacity(0.4))
                    )
            }
            .buttonStyle(.plain)
            .disabled(selectedRole == nil)
            .padding(.horizontal, DUSpacing.screenHorizontal)
            .padding(.bottom, DUSpacing.xxl)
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

// MARK: - Role Card

private struct RoleCard: View {
    let role: UserRole
    let isSelected: Bool
    let onTap: () -> Void

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: DUSpacing.md) {
                // Icon
                ZStack {
                    Circle()
                        .fill(iconBackground)
                        .frame(width: 56, height: 56)

                    Image(systemName: role.iconName)
                        .font(.system(size: 24))
                        .foregroundStyle(isSelected ? .white : DUColors.primary)
                }

                // Text
                VStack(alignment: .leading, spacing: DUSpacing.xxxs) {
                    Text(role.displayName)
                        .font(DUFont.headingMedium)
                        .foregroundStyle(textPrimaryColor)

                    Text(roleDescription)
                        .font(DUFont.bodySmall)
                        .foregroundStyle(textSecondaryColor)
                }

                Spacer()

                // Checkmark
                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 24))
                        .foregroundStyle(DUColors.primary)
                }
            }
            .padding(DUSpacing.md)
            .background(cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: DURadius.lg))
            .overlay(
                RoundedRectangle(cornerRadius: DURadius.lg)
                    .stroke(isSelected ? DUColors.primary : borderColor, lineWidth: isSelected ? 2 : 1)
            )
        }
        .buttonStyle(.plain)
    }

    private var roleDescription: String {
        switch role {
        case .founder:
            return "Building or running a startup"
        case .investor:
            return "Funding early or growth stage companies"
        case .operator:
            return "Scaling teams and operations"
        }
    }

    private var iconBackground: Color {
        if isSelected {
            return DUColors.primary
        }
        return colorScheme == .dark ? DUColors.surfaceSecondaryDark : DUColors.primary.opacity(0.1)
    }

    private var cardBackground: Color {
        if isSelected {
            return colorScheme == .dark ? DUColors.primary.opacity(0.1) : DUColors.primary.opacity(0.05)
        }
        return colorScheme == .dark ? DUColors.surfaceDark : DUColors.surfaceLight
    }

    private var borderColor: Color {
        colorScheme == .dark ? DUColors.borderDark : DUColors.borderLight
    }

    private var textPrimaryColor: Color {
        colorScheme == .dark ? DUColors.textPrimaryDark : DUColors.textPrimaryLight
    }

    private var textSecondaryColor: Color {
        colorScheme == .dark ? DUColors.textSecondaryDark : DUColors.textSecondaryLight
    }
}

// MARK: - Preview

#Preview {
    RoleSelectionScreen(selectedRole: .constant(.founder)) {}
}
