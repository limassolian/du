import SwiftUI

// MARK: - Role Badge

/// Badge showing user role (Founder/Investor/Operator)
/// Subtle, pill-shaped, non-intrusive
struct RoleBadge: View {
    let role: UserRole
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        Text(role.displayName)
            .font(DUFont.buttonSmall)
            .foregroundStyle(textColor)
            .padding(.horizontal, DUSpacing.sm)
            .padding(.vertical, DUSpacing.xxs)
            .background(
                Capsule()
                    .stroke(borderColor, lineWidth: 1)
            )
    }

    private var textColor: Color {
        colorScheme == .dark ? DUColors.textPrimaryDark : DUColors.textPrimaryLight
    }

    private var borderColor: Color {
        colorScheme == .dark ? DUColors.borderDark : DUColors.borderLight
    }
}

// MARK: - Looking For Tag

/// Tag for "Looking for" items on profiles
/// Outlined pill style, subtle
struct LookingForTagView: View {
    let tag: LookingForTag
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        Text(tag.rawValue)
            .font(DUFont.bodySmall)
            .foregroundStyle(textColor)
            .padding(.horizontal, DUSpacing.sm)
            .padding(.vertical, DUSpacing.xxs)
            .background(
                Capsule()
                    .stroke(DUColors.primary.opacity(0.3), lineWidth: 1)
            )
    }

    private var textColor: Color {
        colorScheme == .dark ? DUColors.textPrimaryDark : DUColors.textPrimaryLight
    }
}

// MARK: - Selectable Chip

/// Chip for filters (can be selected/unselected)
struct SelectableChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(DUFont.buttonSmall)
                .foregroundStyle(isSelected ? .white : textColor)
                .padding(.horizontal, DUSpacing.sm)
                .padding(.vertical, DUSpacing.xs)
                .background(
                    Capsule()
                        .fill(isSelected ? DUColors.primary : backgroundColor)
                )
                .overlay(
                    Capsule()
                        .stroke(isSelected ? Color.clear : borderColor, lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }

    private var textColor: Color {
        colorScheme == .dark ? DUColors.textPrimaryDark : DUColors.textPrimaryLight
    }

    private var backgroundColor: Color {
        colorScheme == .dark ? DUColors.surfaceSecondaryDark : Color.clear
    }

    private var borderColor: Color {
        colorScheme == .dark ? DUColors.borderDark : DUColors.borderLight
    }
}

// MARK: - Attendee Count Badge

/// Shows attendance count with arrow
struct AttendeeBadge: View {
    let count: Int

    var body: some View {
        HStack(spacing: DUSpacing.xxs) {
            Image(systemName: "arrow.right")
                .font(.system(size: 12, weight: .semibold))

            Text("\(count) people attended")
                .font(DUFont.bodyMedium)
        }
        .foregroundStyle(DUColors.primary)
    }
}

// MARK: - Notification Badge

/// Small circular notification indicator
struct NotificationBadge: View {
    let count: Int

    var body: some View {
        if count > 0 {
            ZStack {
                Circle()
                    .fill(DUColors.primary)

                Text(count > 99 ? "99+" : "\(count)")
                    .font(DUFont.micro)
                    .fontWeight(.bold)
                    .foregroundStyle(.white)
            }
            .frame(width: count > 9 ? 22 : 18, height: 18)
        }
    }
}

// MARK: - Preview

#Preview("Badges") {
    VStack(spacing: DUSpacing.lg) {
        // Role badges
        HStack(spacing: DUSpacing.sm) {
            RoleBadge(role: .founder)
            RoleBadge(role: .investor)
            RoleBadge(role: .operator)
        }

        // Looking for tags
        VStack(alignment: .leading, spacing: DUSpacing.xxs) {
            Text("Looking for")
                .font(DUFont.bodyMedium)
                .foregroundStyle(DUColors.textSecondaryLight)

            HStack(spacing: DUSpacing.xxs) {
                LookingForTagView(tag: .introductionsToInvestors)
                LookingForTagView(tag: .marketExpansion)
            }
            LookingForTagView(tag: .pressVisibility)
        }

        // Selectable chips
        HStack(spacing: DUSpacing.xxs) {
            SelectableChip(title: "Founder", isSelected: true) {}
            SelectableChip(title: "Operator", isSelected: false) {}
            SelectableChip(title: "Investor", isSelected: false) {}
        }

        // Attendee badge
        AttendeeBadge(count: 771)

        // Notification badges
        HStack(spacing: DUSpacing.md) {
            NotificationBadge(count: 2)
            NotificationBadge(count: 15)
            NotificationBadge(count: 100)
        }
    }
    .padding()
}
