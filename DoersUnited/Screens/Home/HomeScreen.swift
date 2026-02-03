import SwiftUI

// MARK: - Home Screen

/// Home Tab - Entry point and orientation
///
/// Purpose: Answer "What is the fastest way to meet the right person?"
///
/// Layout hierarchy:
/// 1. Navigation bar (Logo + Location selector + Messages)
/// 2. Start Networking CTA (hero card)
/// 3. Discover Events section
/// 4. Connection Requests preview
///
/// State handling:
/// - Loading: Skeleton placeholders for each section
/// - Empty: Show empty states per section
/// - Active: Show content with actions
struct HomeScreen: View {
    @EnvironmentObject private var appState: AppState

    @State private var selectedLocation: String = Location.allLocations
    @State private var showLocationPicker = false
    @State private var isLoading = false

    // Navigation
    @State private var navigationPath = NavigationPath()

    @Environment(\.colorScheme) private var colorScheme

    // Mock data for UI development
    private let connectionRequests = MockData.connectionRequests.filter { $0.status == .pending }
    private let events = MockData.events

    var body: some View {
        ScrollView {
            VStack(spacing: DUSpacing.sectionSpacing) {
                // Hero CTA
                startNetworkingSection

                // Events discovery
                eventsSection

                // Connection requests
                connectionRequestsSection
            }
            .padding(.top, DUSpacing.sm)
            .padding(.bottom, DUSpacing.tabBarHeight)
        }
        .background(backgroundColor)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                LogoImage(size: 32)
            }

            ToolbarItem(placement: .principal) {
                LocationSelectorButton(
                    selectedLocation: selectedLocation,
                    onTap: { showLocationPicker = true }
                )
            }

            ToolbarItem(placement: .navigationBarTrailing) {
                MessagesButton(hasUnread: true) {
                    // Navigate to messages
                }
            }
        }
        .sheet(isPresented: $showLocationPicker) {
            LocationPickerSheet(
                selectedLocation: $selectedLocation,
                locations: MockData.locations
            )
            .presentationDetents([.medium])
        }
        .navigationDestination(for: Event.self) { event in
            EventDetailScreen(event: event)
        }
        .navigationDestination(for: Person.self) { person in
            ProfileScreen(person: person)
        }
    }

    // MARK: - Sections

    private var startNetworkingSection: some View {
        StartNetworkingCard {
            // Navigate to Networking tab
            // In real app, this would switch tabs
        }
        .screenPadding()
    }

    private var eventsSection: some View {
        VStack(alignment: .leading, spacing: DUSpacing.sectionHeaderSpacing) {
            SectionHeader(title: "Discover events") {
                // Navigate to Events tab
            }
            .screenPadding()

            if events.isEmpty {
                EmptyStateView(
                    title: "No events for you yet",
                    message: "Events curated for you will appear here once available.",
                    iconName: "calendar"
                )
            } else {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: DUSpacing.cardSpacing) {
                        ForEach(events.prefix(3)) { event in
                            NavigationLink(value: event) {
                                EventPreviewCard(event: event)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, DUSpacing.screenHorizontal)
                }
            }
        }
    }

    private var connectionRequestsSection: some View {
        VStack(alignment: .leading, spacing: DUSpacing.sectionHeaderSpacing) {
            SectionHeader(title: "Connection requests") {
                // Navigate to People tab
            }
            .screenPadding()

            if connectionRequests.isEmpty {
                EmptyStateView(
                    title: "No connection requests",
                    message: "New requests will appear here when someone wants to connect.",
                    iconName: "person.2"
                )
            } else {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: DUSpacing.cardSpacing) {
                        ForEach(connectionRequests) { request in
                            ConnectionRequestCard(
                                request: request,
                                onAccept: { handleAccept(request) },
                                onDecline: { handleDecline(request) },
                                onTap: { /* Navigate to profile */ }
                            )
                            .frame(width: 200)
                        }
                    }
                    .padding(.horizontal, DUSpacing.screenHorizontal)
                }
            }
        }
    }

    // MARK: - Actions

    private func handleAccept(_ request: ConnectionRequest) {
        // Handle accept - UI feedback, then API call
        // For UI: Show success animation, remove card
    }

    private func handleDecline(_ request: ConnectionRequest) {
        // Handle decline - UI feedback, then API call
        // For UI: Remove card with animation
    }

    // MARK: - Colors

    private var backgroundColor: Color {
        colorScheme == .dark ? DUColors.backgroundDark : DUColors.backgroundLight
    }
}

// MARK: - Event Preview Card (Home variant)

/// Smaller event card for horizontal scroll on Home
private struct EventPreviewCard: View {
    let event: Event

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        VStack(alignment: .leading, spacing: DUSpacing.xxs) {
            // Status badge at top
            statusBadge

            Text(event.title)
                .font(DUFont.headingSmall)
                .foregroundStyle(textPrimaryColor)
                .lineLimit(2)

            Text(event.location)
                .font(DUFont.caption)
                .foregroundStyle(textSecondaryColor)
        }
        .frame(width: 160, alignment: .leading)
        .padding(DUSpacing.cardPadding)
        .background(cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: DURadius.lg))
        .overlay(
            RoundedRectangle(cornerRadius: DURadius.lg)
                .stroke(borderColor, lineWidth: 1)
        )
    }

    @ViewBuilder
    private var statusBadge: some View {
        switch event.status {
        case .upcoming:
            Text("Upcoming")
                .font(DUFont.badge)
                .foregroundStyle(DUColors.primary)
        case .ongoing:
            Text("Live")
                .font(DUFont.badge)
                .foregroundStyle(DUColors.success)
        case .attended:
            Text("Attended")
                .font(DUFont.badge)
                .foregroundStyle(textSecondaryColor)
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
}

// MARK: - Location Picker Sheet

struct LocationPickerSheet: View {
    @Binding var selectedLocation: String
    let locations: [Location]

    @Environment(\.dismiss) private var dismiss
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        NavigationStack {
            List {
                // All locations option
                Button {
                    selectedLocation = Location.allLocations
                    dismiss()
                } label: {
                    HStack {
                        Text(Location.allLocations)
                            .foregroundStyle(textPrimaryColor)

                        Spacer()

                        if selectedLocation == Location.allLocations {
                            Image(systemName: "checkmark")
                                .foregroundStyle(DUColors.primary)
                        }
                    }
                }

                // Individual locations
                ForEach(locations) { location in
                    Button {
                        selectedLocation = location.name
                        dismiss()
                    } label: {
                        HStack {
                            Text(location.name)
                                .foregroundStyle(textPrimaryColor)

                            Spacer()

                            if selectedLocation == location.name {
                                Image(systemName: "checkmark")
                                    .foregroundStyle(DUColors.primary)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Select Location")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
            }
        }
    }

    private var textPrimaryColor: Color {
        colorScheme == .dark ? DUColors.textPrimaryDark : DUColors.textPrimaryLight
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        HomeScreen()
    }
    .environmentObject(AppState())
}
