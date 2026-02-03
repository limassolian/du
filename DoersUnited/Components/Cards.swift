import SwiftUI

// MARK: - Connection Request Card

/// Card for displaying connection requests on Home and People screens
/// Shows: Avatar, name, title, company + Accept/Decline actions
struct ConnectionRequestCard: View {
    let request: ConnectionRequest
    let onAccept: () -> Void
    let onDecline: () -> Void
    let onTap: () -> Void

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: DUSpacing.sm) {
                // Profile section
                HStack(alignment: .top) {
                    ProfileImage(person: request.person, size: .medium)

                    Spacer()

                    // Chevron indicator
                    Image(systemName: "chevron.right")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(chevronColor)
                        .padding(DUSpacing.xxs)
                        .background(
                            Circle()
                                .fill(chevronBackground)
                        )
                }

                // Name and title
                VStack(alignment: .leading, spacing: DUSpacing.xxxs) {
                    Text(request.person.fullName)
                        .font(DUFont.headingMedium)
                        .foregroundStyle(textPrimaryColor)
                        .lineLimit(1)

                    Text(request.person.titleWithCompany)
                        .font(DUFont.bodySmall)
                        .foregroundStyle(textSecondaryColor)
                        .lineLimit(1)
                }

                // Action buttons
                HStack(spacing: DUSpacing.sm) {
                    Button("Accept", action: onAccept)
                        .buttonStyle(.duSmallPrimary)

                    Button("Decline", action: onDecline)
                        .buttonStyle(.duSmallSecondary)
                }
            }
            .padding(DUSpacing.cardPadding)
            .background(cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: DURadius.lg))
            .overlay(
                RoundedRectangle(cornerRadius: DURadius.lg)
                    .stroke(borderColor, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }

    private var cardBackground: Color {
        colorScheme == .dark ? DUColors.surfaceDark : DUColors.surfaceLight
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

    private var chevronColor: Color {
        colorScheme == .dark ? DUColors.textTertiaryDark : DUColors.textTertiaryLight
    }

    private var chevronBackground: Color {
        colorScheme == .dark ? DUColors.surfaceSecondaryDark : DUColors.surfaceSecondaryLight
    }
}

// MARK: - Person Suggestion Card (for AI SuperConnector)

/// Compact person card for AI suggestions in chat
struct PersonSuggestionCard: View {
    let person: Person
    let onNetwork: () -> Void

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        VStack(alignment: .leading, spacing: DUSpacing.sm) {
            // Avatar with chevron
            HStack(alignment: .top) {
                ProfileImage(person: person, size: .medium)

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(chevronColor)
                    .padding(DUSpacing.xxs)
                    .background(
                        Circle()
                            .fill(chevronBackground)
                    )
            }

            // Name and title
            VStack(alignment: .leading, spacing: DUSpacing.xxxs) {
                Text(person.fullName)
                    .font(DUFont.headingMedium)
                    .foregroundStyle(textPrimaryColor)
                    .lineLimit(1)

                HStack(spacing: DUSpacing.xxxs) {
                    Text(person.title)
                        .lineLimit(1)
                    Text("at")
                    Text(person.company)
                        .lineLimit(1)
                }
                .font(DUFont.bodySmall)
                .foregroundStyle(textSecondaryColor)
            }

            // Network button
            Button("Network", action: onNetwork)
                .buttonStyle(.duSmallPrimary)
                .frame(maxWidth: .infinity)
        }
        .padding(DUSpacing.cardPadding)
        .background(cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: DURadius.lg))
        .overlay(
            RoundedRectangle(cornerRadius: DURadius.lg)
                .stroke(borderColor, lineWidth: 1)
        )
        .frame(width: 180)
    }

    private var cardBackground: Color {
        colorScheme == .dark ? DUColors.surfaceDark : DUColors.surfaceLight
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

    private var chevronColor: Color {
        colorScheme == .dark ? DUColors.textTertiaryDark : DUColors.textTertiaryLight
    }

    private var chevronBackground: Color {
        colorScheme == .dark ? DUColors.surfaceSecondaryDark : DUColors.surfaceSecondaryLight
    }
}

// MARK: - Event Card

/// Card for event listings
struct EventCard: View {
    let event: Event
    let onTap: () -> Void

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: DUSpacing.sm) {
                // Event image
                if event.imageURL != nil {
                    AsyncImage(url: event.imageURL) { image in
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    } placeholder: {
                        eventImagePlaceholder
                    }
                    .frame(height: 120)
                    .clipShape(RoundedRectangle(cornerRadius: DURadius.md))
                } else {
                    eventImagePlaceholder
                        .frame(height: 120)
                        .clipShape(RoundedRectangle(cornerRadius: DURadius.md))
                }

                // Event info
                VStack(alignment: .leading, spacing: DUSpacing.xxs) {
                    Text(event.title)
                        .font(DUFont.headingMedium)
                        .foregroundStyle(textPrimaryColor)
                        .lineLimit(2)

                    Text(event.location)
                        .font(DUFont.bodySmall)
                        .foregroundStyle(textSecondaryColor)

                    // Status badge
                    statusBadge
                }
            }
            .padding(DUSpacing.cardPadding)
            .background(cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: DURadius.lg))
            .overlay(
                RoundedRectangle(cornerRadius: DURadius.lg)
                    .stroke(borderColor, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }

    @ViewBuilder
    private var statusBadge: some View {
        switch event.status {
        case .upcoming:
            Text("Upcoming")
                .font(DUFont.badge)
                .foregroundStyle(DUColors.primary)
                .padding(.horizontal, DUSpacing.xxs)
                .padding(.vertical, 2)
                .background(
                    RoundedRectangle(cornerRadius: DURadius.xs)
                        .fill(DUColors.primary.opacity(0.1))
                )
        case .ongoing:
            Text("Happening Now")
                .font(DUFont.badge)
                .foregroundStyle(DUColors.success)
                .padding(.horizontal, DUSpacing.xxs)
                .padding(.vertical, 2)
                .background(
                    RoundedRectangle(cornerRadius: DURadius.xs)
                        .fill(DUColors.success.opacity(0.1))
                )
        case .attended:
            Text("Attended")
                .font(DUFont.badge)
                .foregroundStyle(textSecondaryColor)
                .padding(.horizontal, DUSpacing.xxs)
                .padding(.vertical, 2)
                .background(
                    RoundedRectangle(cornerRadius: DURadius.xs)
                        .fill(surfaceSecondaryColor)
                )
        }
    }

    private var eventImagePlaceholder: some View {
        ZStack {
            LinearGradient(
                colors: [DUColors.primary.opacity(0.3), DUColors.accent.opacity(0.3)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            Image(systemName: "calendar")
                .font(.system(size: 32))
                .foregroundStyle(.white.opacity(0.8))
        }
    }

    private var cardBackground: Color {
        colorScheme == .dark ? DUColors.surfaceDark : DUColors.surfaceLight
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

    private var surfaceSecondaryColor: Color {
        colorScheme == .dark ? DUColors.surfaceSecondaryDark : DUColors.surfaceSecondaryLight
    }
}

// MARK: - Start Networking Card

/// Hero CTA card on Home screen
struct StartNetworkingCard: View {
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack {
                // Icon
                ZStack {
                    Circle()
                        .fill(Color.white)
                        .frame(width: 56, height: 56)

                    Image(systemName: "point.3.connected.trianglepath.dotted")
                        .font(.system(size: 24))
                        .foregroundStyle(DUColors.primary)
                }

                VStack(alignment: .leading, spacing: DUSpacing.xxxs) {
                    Text("Start Networking")
                        .font(DUFont.headingMedium)
                        .foregroundStyle(DUColors.textPrimaryLight)

                    Text("& Explore Opportunities")
                        .font(DUFont.bodyMedium)
                        .foregroundStyle(DUColors.textSecondaryLight)
                }

                Spacer()

                // Arrow button
                ZStack {
                    Circle()
                        .fill(Color.white)
                        .frame(width: 44, height: 44)

                    Image(systemName: "arrow.right")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(DUColors.textPrimaryLight)
                }
            }
            .padding(DUSpacing.md)
            .background(
                RoundedRectangle(cornerRadius: DURadius.xl)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(hex: "F5F3FF"),
                                Color(hex: "FDF4FF"),
                                Color(hex: "FDF2F8")
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            )
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Preview

#Preview("Cards") {
    ScrollView {
        VStack(spacing: DUSpacing.lg) {
            StartNetworkingCard {}
                .padding(.horizontal)

            ConnectionRequestCard(
                request: MockData.connectionRequests[0],
                onAccept: {},
                onDecline: {},
                onTap: {}
            )
            .frame(width: 200)

            HStack(spacing: DUSpacing.sm) {
                PersonSuggestionCard(person: MockData.people[0]) {}
                PersonSuggestionCard(person: MockData.people[1]) {}
            }

            EventCard(event: MockData.events[0]) {}
                .padding(.horizontal)
        }
        .padding(.vertical)
    }
}
