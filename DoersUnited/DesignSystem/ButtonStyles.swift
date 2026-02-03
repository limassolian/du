import SwiftUI

// MARK: - Button Styles

/// Primary CTA Button - Bold, filled, high emphasis
/// Used for: "Network", "Start Networking", "Apply Filters"
struct DUPrimaryButtonStyle: ButtonStyle {
    @Environment(\.isEnabled) private var isEnabled

    var isFullWidth: Bool = true

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(DUFont.buttonLarge)
            .foregroundStyle(.white)
            .frame(maxWidth: isFullWidth ? .infinity : nil)
            .frame(height: 52)
            .padding(.horizontal, DUSpacing.lg)
            .background(
                RoundedRectangle(cornerRadius: DURadius.xl)
                    .fill(isEnabled ? DUColors.primary : DUColors.primary.opacity(0.5))
            )
            .scaleEffect(configuration.isPressed ? 0.98 : 1.0)
            .opacity(configuration.isPressed ? 0.9 : 1.0)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }
}

/// Secondary Button - Outlined, medium emphasis
/// Used for: "Decline", secondary actions
struct DUSecondaryButtonStyle: ButtonStyle {
    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.colorScheme) private var colorScheme

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(DUFont.buttonMedium)
            .foregroundStyle(isEnabled ? textColor : textColor.opacity(0.5))
            .frame(height: 44)
            .padding(.horizontal, DUSpacing.md)
            .background(
                RoundedRectangle(cornerRadius: DURadius.md)
                    .stroke(borderColor, lineWidth: 1)
            )
            .scaleEffect(configuration.isPressed ? 0.98 : 1.0)
            .opacity(configuration.isPressed ? 0.7 : 1.0)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }

    private var textColor: Color {
        colorScheme == .dark ? DUColors.textPrimaryDark : DUColors.textPrimaryLight
    }

    private var borderColor: Color {
        colorScheme == .dark ? DUColors.borderDark : DUColors.borderLight
    }
}

/// Tertiary Button - Text only, low emphasis
/// Used for: "See all", links
struct DUTertiaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(DUFont.buttonMedium)
            .foregroundStyle(DUColors.primary)
            .opacity(configuration.isPressed ? 0.6 : 1.0)
            .animation(.easeOut(duration: 0.1), value: configuration.isPressed)
    }
}

/// Small Filled Button - Compact primary action
/// Used for: "Accept" on connection cards
struct DUSmallPrimaryButtonStyle: ButtonStyle {
    @Environment(\.isEnabled) private var isEnabled

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(DUFont.buttonSmall)
            .foregroundStyle(.white)
            .frame(height: 36)
            .padding(.horizontal, DUSpacing.md)
            .background(
                RoundedRectangle(cornerRadius: DURadius.sm)
                    .fill(isEnabled ? DUColors.primary : DUColors.primary.opacity(0.5))
            )
            .scaleEffect(configuration.isPressed ? 0.96 : 1.0)
            .animation(.easeOut(duration: 0.1), value: configuration.isPressed)
    }
}

/// Small Secondary Button - Compact secondary action
/// Used for: "Decline" on connection cards
struct DUSmallSecondaryButtonStyle: ButtonStyle {
    @Environment(\.colorScheme) private var colorScheme

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(DUFont.buttonSmall)
            .foregroundStyle(textColor)
            .frame(height: 36)
            .padding(.horizontal, DUSpacing.md)
            .scaleEffect(configuration.isPressed ? 0.96 : 1.0)
            .opacity(configuration.isPressed ? 0.6 : 1.0)
            .animation(.easeOut(duration: 0.1), value: configuration.isPressed)
    }

    private var textColor: Color {
        colorScheme == .dark ? DUColors.textSecondaryDark : DUColors.textSecondaryLight
    }
}

/// Icon Button - Circular icon-only button
/// Used for: Navigation, filter toggle, chat icon
struct DUIconButtonStyle: ButtonStyle {
    @Environment(\.colorScheme) private var colorScheme

    var size: CGFloat = 44
    var hasBackground: Bool = true

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(width: size, height: size)
            .background(
                Circle()
                    .fill(hasBackground ? backgroundColor : Color.clear)
            )
            .scaleEffect(configuration.isPressed ? 0.92 : 1.0)
            .opacity(configuration.isPressed ? 0.8 : 1.0)
            .animation(.easeOut(duration: 0.1), value: configuration.isPressed)
    }

    private var backgroundColor: Color {
        colorScheme == .dark ? DUColors.surfaceSecondaryDark : DUColors.surfaceSecondaryLight
    }
}

/// Chip Button - Selectable tag/filter chip
/// Used for: Role filters, "Looking for" tags
struct DUChipButtonStyle: ButtonStyle {
    @Environment(\.colorScheme) private var colorScheme

    var isSelected: Bool = false

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(DUFont.buttonSmall)
            .foregroundStyle(isSelected ? .white : textColor)
            .padding(.horizontal, DUSpacing.sm)
            .padding(.vertical, DUSpacing.xxs)
            .background(
                RoundedRectangle(cornerRadius: DURadius.full)
                    .fill(isSelected ? DUColors.primary : backgroundColor)
            )
            .overlay(
                RoundedRectangle(cornerRadius: DURadius.full)
                    .stroke(isSelected ? Color.clear : borderColor, lineWidth: 1)
            )
            .scaleEffect(configuration.isPressed ? 0.96 : 1.0)
            .animation(.easeOut(duration: 0.1), value: configuration.isPressed)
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

// MARK: - Button Style Extensions

extension ButtonStyle where Self == DUPrimaryButtonStyle {
    static var duPrimary: DUPrimaryButtonStyle { DUPrimaryButtonStyle() }
    static func duPrimary(fullWidth: Bool) -> DUPrimaryButtonStyle {
        DUPrimaryButtonStyle(isFullWidth: fullWidth)
    }
}

extension ButtonStyle where Self == DUSecondaryButtonStyle {
    static var duSecondary: DUSecondaryButtonStyle { DUSecondaryButtonStyle() }
}

extension ButtonStyle where Self == DUTertiaryButtonStyle {
    static var duTertiary: DUTertiaryButtonStyle { DUTertiaryButtonStyle() }
}

extension ButtonStyle where Self == DUSmallPrimaryButtonStyle {
    static var duSmallPrimary: DUSmallPrimaryButtonStyle { DUSmallPrimaryButtonStyle() }
}

extension ButtonStyle where Self == DUSmallSecondaryButtonStyle {
    static var duSmallSecondary: DUSmallSecondaryButtonStyle { DUSmallSecondaryButtonStyle() }
}

extension ButtonStyle where Self == DUIconButtonStyle {
    static var duIcon: DUIconButtonStyle { DUIconButtonStyle() }
    static func duIcon(size: CGFloat, hasBackground: Bool = true) -> DUIconButtonStyle {
        DUIconButtonStyle(size: size, hasBackground: hasBackground)
    }
}

extension ButtonStyle where Self == DUChipButtonStyle {
    static var duChip: DUChipButtonStyle { DUChipButtonStyle() }
    static func duChip(isSelected: Bool) -> DUChipButtonStyle {
        DUChipButtonStyle(isSelected: isSelected)
    }
}
