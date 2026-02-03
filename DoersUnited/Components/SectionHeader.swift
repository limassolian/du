import SwiftUI

// MARK: - Section Header

/// Standard section header with title and optional "See all" action
struct SectionHeader: View {
    let title: String
    var seeAllAction: (() -> Void)? = nil

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            Text(title)
                .font(DUFont.headingLarge)
                .foregroundStyle(textPrimaryColor)

            Spacer()

            if let action = seeAllAction {
                Button("See all", action: action)
                    .buttonStyle(.duTertiary)
            }
        }
    }

    private var textPrimaryColor: Color {
        colorScheme == .dark ? DUColors.textPrimaryDark : DUColors.textPrimaryLight
    }
}

// MARK: - Empty State

/// Empty state view for when there's no content
struct EmptyStateView: View {
    let title: String
    let message: String
    var iconName: String = "tray"

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        VStack(spacing: DUSpacing.md) {
            Image(systemName: iconName)
                .font(.system(size: 48))
                .foregroundStyle(textTertiaryColor)

            VStack(spacing: DUSpacing.xxs) {
                Text(title)
                    .font(DUFont.headingMedium)
                    .foregroundStyle(textPrimaryColor)

                Text(message)
                    .font(DUFont.bodyMedium)
                    .foregroundStyle(textSecondaryColor)
                    .multilineTextAlignment(.center)
            }
        }
        .padding(DUSpacing.xl)
    }

    private var textPrimaryColor: Color {
        colorScheme == .dark ? DUColors.textPrimaryDark : DUColors.textPrimaryLight
    }

    private var textSecondaryColor: Color {
        colorScheme == .dark ? DUColors.textSecondaryDark : DUColors.textSecondaryLight
    }

    private var textTertiaryColor: Color {
        colorScheme == .dark ? DUColors.textTertiaryDark : DUColors.textTertiaryLight
    }
}

// MARK: - Location Selector Button

/// Dropdown-style button for selecting location
struct LocationSelectorButton: View {
    let selectedLocation: String
    let onTap: () -> Void

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: DUSpacing.xxs) {
                Image(systemName: "location.fill")
                    .font(.system(size: 12))

                Text(selectedLocation)
                    .font(DUFont.buttonSmall)

                Image(systemName: "chevron.down")
                    .font(.system(size: 10, weight: .semibold))
            }
            .foregroundStyle(textPrimaryColor)
            .padding(.horizontal, DUSpacing.sm)
            .padding(.vertical, DUSpacing.xxs)
            .background(
                Capsule()
                    .stroke(borderColor, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }

    private var textPrimaryColor: Color {
        colorScheme == .dark ? DUColors.textPrimaryDark : DUColors.textPrimaryLight
    }

    private var borderColor: Color {
        colorScheme == .dark ? DUColors.borderDark : DUColors.borderLight
    }
}

// MARK: - Navigation Bar Items

/// Chat/Messages icon button for navigation bar
struct MessagesButton: View {
    var hasUnread: Bool = false
    let action: () -> Void

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        Button(action: action) {
            ZStack(alignment: .topTrailing) {
                Image(systemName: "bubble.left.fill")
                    .font(.system(size: 18))
                    .foregroundStyle(iconColor)
                    .frame(width: 40, height: 40)
                    .background(
                        Circle()
                            .fill(backgroundColor)
                    )

                if hasUnread {
                    Circle()
                        .fill(DUColors.destructive)
                        .frame(width: 10, height: 10)
                        .offset(x: 2, y: -2)
                }
            }
        }
        .buttonStyle(.plain)
    }

    private var iconColor: Color {
        colorScheme == .dark ? DUColors.textPrimaryDark : DUColors.textPrimaryLight
    }

    private var backgroundColor: Color {
        colorScheme == .dark ? DUColors.surfaceSecondaryDark : DUColors.surfaceSecondaryLight
    }
}

/// Filter icon button
struct FilterButton: View {
    var hasActiveFilters: Bool = false
    let action: () -> Void

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        Button(action: action) {
            ZStack(alignment: .topTrailing) {
                Image(systemName: "line.3.horizontal.decrease")
                    .font(.system(size: 18))
                    .foregroundStyle(iconColor)
                    .frame(width: 40, height: 40)
                    .background(
                        Circle()
                            .fill(backgroundColor)
                    )

                if hasActiveFilters {
                    Circle()
                        .fill(DUColors.primary)
                        .frame(width: 10, height: 10)
                        .offset(x: 2, y: -2)
                }
            }
        }
        .buttonStyle(.plain)
    }

    private var iconColor: Color {
        colorScheme == .dark ? DUColors.textPrimaryDark : DUColors.textPrimaryLight
    }

    private var backgroundColor: Color {
        colorScheme == .dark ? DUColors.surfaceSecondaryDark : DUColors.surfaceSecondaryLight
    }
}

// MARK: - Preview

#Preview("Section Headers & Components") {
    VStack(spacing: DUSpacing.xl) {
        SectionHeader(title: "Discover events") {}

        SectionHeader(title: "Connection requests")

        EmptyStateView(
            title: "No events for you yet",
            message: "Events curated for you will appear here once available.",
            iconName: "calendar"
        )

        LocationSelectorButton(selectedLocation: "All Locations") {}

        HStack(spacing: DUSpacing.md) {
            MessagesButton(hasUnread: true) {}
            FilterButton(hasActiveFilters: false) {}
            FilterButton(hasActiveFilters: true) {}
        }
    }
    .padding()
}
