import SwiftUI

// MARK: - People Screen

/// People Tab - Connection requests and network
///
/// Layout:
/// 1. Navigation bar with title
/// 2. Segmented control (Requests / Connections)
/// 3. People list with search
///
/// Purpose: See who is available and manage connections
///
/// State handling:
/// - Loading: Skeleton cards
/// - Empty: Premium empty states
/// - Active: Request cards with Accept/Decline
struct PeopleScreen: View {
    @State private var selectedSegment: PeopleSegment = .requests
    @State private var searchText = ""

    @Environment(\.colorScheme) private var colorScheme

    private let connectionRequests = MockData.connectionRequests
    private let connections = MockData.people

    enum PeopleSegment: String, CaseIterable {
        case requests = "Requests"
        case connections = "Connections"
    }

    var body: some View {
        VStack(spacing: 0) {
            // Segmented control
            segmentedControl
                .padding(.horizontal, DUSpacing.screenHorizontal)
                .padding(.vertical, DUSpacing.sm)

            // Search (for connections only)
            if selectedSegment == .connections {
                SearchInputField(
                    text: $searchText,
                    placeholder: "Search connections..."
                )
                .padding(.horizontal, DUSpacing.screenHorizontal)
                .padding(.bottom, DUSpacing.sm)
            }

            // Content
            ScrollView {
                LazyVStack(spacing: DUSpacing.cardSpacing) {
                    if selectedSegment == .requests {
                        requestsContent
                    } else {
                        connectionsContent
                    }
                }
                .padding(.horizontal, DUSpacing.screenHorizontal)
                .padding(.bottom, DUSpacing.tabBarHeight)
            }
        }
        .background(backgroundColor)
        .navigationTitle("People")
        .navigationBarTitleDisplayMode(.large)
        .navigationDestination(for: Person.self) { person in
            ProfileScreen(person: person)
        }
    }

    // MARK: - Segmented Control

    private var segmentedControl: some View {
        HStack(spacing: 0) {
            ForEach(PeopleSegment.allCases, id: \.self) { segment in
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        selectedSegment = segment
                    }
                } label: {
                    HStack(spacing: DUSpacing.xxs) {
                        Text(segment.rawValue)
                            .font(DUFont.buttonMedium)

                        // Badge for requests
                        if segment == .requests {
                            let pendingCount = connectionRequests.filter { $0.status == .pending }.count
                            if pendingCount > 0 {
                                Text("\(pendingCount)")
                                    .font(DUFont.badge)
                                    .foregroundStyle(selectedSegment == segment ? DUColors.primary : .white)
                                    .padding(.horizontal, 6)
                                    .padding(.vertical, 2)
                                    .background(
                                        Capsule()
                                            .fill(selectedSegment == segment ? Color.white : DUColors.primary)
                                    )
                            }
                        }
                    }
                    .foregroundStyle(selectedSegment == segment ? .white : textSecondaryColor)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, DUSpacing.xs)
                    .background(
                        selectedSegment == segment
                            ? AnyView(Capsule().fill(DUColors.primary))
                            : AnyView(Color.clear)
                    )
                }
                .buttonStyle(.plain)
            }
        }
        .padding(DUSpacing.xxxs)
        .background(
            Capsule()
                .fill(surfaceSecondaryColor)
        )
    }

    // MARK: - Requests Content

    @ViewBuilder
    private var requestsContent: some View {
        let pending = connectionRequests.filter { $0.status == .pending }

        if pending.isEmpty {
            EmptyStateView(
                title: "No connection requests",
                message: "When someone wants to connect with you, their request will appear here.",
                iconName: "person.2"
            )
            .frame(maxWidth: .infinity)
            .padding(.top, DUSpacing.huge)
        } else {
            ForEach(pending) { request in
                PeopleRequestCard(
                    request: request,
                    onAccept: { handleAccept(request) },
                    onDecline: { handleDecline(request) }
                )
            }
        }
    }

    // MARK: - Connections Content

    @ViewBuilder
    private var connectionsContent: some View {
        let filteredConnections = searchText.isEmpty
            ? connections
            : connections.filter {
                $0.fullName.localizedCaseInsensitiveContains(searchText) ||
                $0.company.localizedCaseInsensitiveContains(searchText)
            }

        if filteredConnections.isEmpty {
            EmptyStateView(
                title: searchText.isEmpty ? "No connections yet" : "No results",
                message: searchText.isEmpty
                    ? "Start networking to build your connections."
                    : "Try a different search term.",
                iconName: "person.2"
            )
            .frame(maxWidth: .infinity)
            .padding(.top, DUSpacing.huge)
        } else {
            ForEach(filteredConnections) { person in
                NavigationLink(value: person) {
                    PersonListRow(person: person)
                }
                .buttonStyle(.plain)
            }
        }
    }

    // MARK: - Actions

    private func handleAccept(_ request: ConnectionRequest) {
        // Handle accept action
        // UI: Show success feedback, animate card removal
    }

    private func handleDecline(_ request: ConnectionRequest) {
        // Handle decline action
        // UI: Animate card removal
    }

    // MARK: - Colors

    private var backgroundColor: Color {
        colorScheme == .dark ? DUColors.backgroundDark : DUColors.backgroundLight
    }

    private var textSecondaryColor: Color {
        colorScheme == .dark ? DUColors.textSecondaryDark : DUColors.textSecondaryLight
    }

    private var surfaceSecondaryColor: Color {
        colorScheme == .dark ? DUColors.surfaceSecondaryDark : DUColors.surfaceSecondaryLight
    }
}

// MARK: - People Request Card (Full width)

/// Full-width connection request card for People tab
private struct PeopleRequestCard: View {
    let request: ConnectionRequest
    let onAccept: () -> Void
    let onDecline: () -> Void

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        VStack(alignment: .leading, spacing: DUSpacing.sm) {
            // Profile row
            HStack(spacing: DUSpacing.sm) {
                ProfileImage(person: request.person, size: .medium)

                VStack(alignment: .leading, spacing: DUSpacing.xxxs) {
                    Text(request.person.fullName)
                        .font(DUFont.headingMedium)
                        .foregroundStyle(textPrimaryColor)

                    Text(request.person.titleWithCompany)
                        .font(DUFont.bodySmall)
                        .foregroundStyle(textSecondaryColor)
                        .lineLimit(1)
                }

                Spacer()

                RoleBadge(role: request.person.role)
            }

            // Message if present
            if let message = request.message {
                Text(message)
                    .font(DUFont.bodyMedium)
                    .foregroundStyle(textSecondaryColor)
                    .lineLimit(2)
            }

            // Time
            Text(relativeTime)
                .font(DUFont.caption)
                .foregroundStyle(textTertiaryColor)

            // Actions
            HStack(spacing: DUSpacing.sm) {
                Button("Accept", action: onAccept)
                    .buttonStyle(.duSmallPrimary)

                Button("Decline", action: onDecline)
                    .buttonStyle(.duSmallSecondary)

                Spacer()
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

    private var relativeTime: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .abbreviated
        return formatter.localizedString(for: request.requestedAt, relativeTo: Date())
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

    private var textTertiaryColor: Color {
        colorScheme == .dark ? DUColors.textTertiaryDark : DUColors.textTertiaryLight
    }
}

// MARK: - Person List Row

/// Compact person row for connections list
private struct PersonListRow: View {
    let person: Person

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        HStack(spacing: DUSpacing.sm) {
            ProfileImage(person: person, size: .medium)

            VStack(alignment: .leading, spacing: DUSpacing.xxxs) {
                Text(person.fullName)
                    .font(DUFont.headingMedium)
                    .foregroundStyle(textPrimaryColor)

                Text(person.titleWithCompany)
                    .font(DUFont.bodySmall)
                    .foregroundStyle(textSecondaryColor)
                    .lineLimit(1)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(textTertiaryColor)
        }
        .padding(DUSpacing.cardPadding)
        .background(cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: DURadius.lg))
        .overlay(
            RoundedRectangle(cornerRadius: DURadius.lg)
                .stroke(borderColor, lineWidth: 1)
        )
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

    private var textTertiaryColor: Color {
        colorScheme == .dark ? DUColors.textTertiaryDark : DUColors.textTertiaryLight
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        PeopleScreen()
    }
}
