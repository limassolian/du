import SwiftUI

// MARK: - Events Screen (Tab)

/// Events Tab - Discover and manage events
///
/// Layout:
/// 1. Navigation bar with title
/// 2. Segmented control (Upcoming / Attended)
/// 3. Event list (vertical scroll)
///
/// State handling:
/// - Loading: Skeleton cards
/// - Empty: Empty state per segment
/// - Active: Event cards with status badges
struct EventsScreen: View {
    @State private var selectedSegment: EventSegment = .upcoming
    @State private var searchText = ""

    @Environment(\.colorScheme) private var colorScheme

    private let events = MockData.events

    enum EventSegment: String, CaseIterable {
        case upcoming = "Upcoming"
        case attended = "Attended"
    }

    var body: some View {
        VStack(spacing: 0) {
            // Segmented control
            segmentedControl
                .padding(.horizontal, DUSpacing.screenHorizontal)
                .padding(.vertical, DUSpacing.sm)

            // Event list
            ScrollView {
                LazyVStack(spacing: DUSpacing.cardSpacing) {
                    if filteredEvents.isEmpty {
                        emptyState
                    } else {
                        ForEach(filteredEvents) { event in
                            NavigationLink(value: event) {
                                EventListCard(event: event)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(.horizontal, DUSpacing.screenHorizontal)
                .padding(.bottom, DUSpacing.tabBarHeight)
            }
        }
        .background(backgroundColor)
        .navigationTitle("Events")
        .navigationBarTitleDisplayMode(.large)
        .navigationDestination(for: Event.self) { event in
            EventDetailScreen(event: event)
        }
    }

    // MARK: - Subviews

    private var segmentedControl: some View {
        HStack(spacing: 0) {
            ForEach(EventSegment.allCases, id: \.self) { segment in
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        selectedSegment = segment
                    }
                } label: {
                    Text(segment.rawValue)
                        .font(DUFont.buttonMedium)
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

    private var emptyState: some View {
        EmptyStateView(
            title: selectedSegment == .upcoming
                ? "No upcoming events"
                : "No attended events",
            message: selectedSegment == .upcoming
                ? "Check back soon for new events in your area."
                : "Events you attend will appear here.",
            iconName: "calendar"
        )
        .frame(maxWidth: .infinity)
        .padding(.top, DUSpacing.huge)
    }

    // MARK: - Computed Properties

    private var filteredEvents: [Event] {
        events.filter { event in
            switch selectedSegment {
            case .upcoming:
                return event.status == .upcoming || event.status == .ongoing
            case .attended:
                return event.status == .attended
            }
        }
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

// MARK: - Event List Card

/// Full-width event card for list view
private struct EventListCard: View {
    let event: Event

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        VStack(alignment: .leading, spacing: DUSpacing.sm) {
            // Event image
            eventImage

            // Event info
            VStack(alignment: .leading, spacing: DUSpacing.xxs) {
                Text(event.title)
                    .font(DUFont.headingMedium)
                    .foregroundStyle(textPrimaryColor)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)

                // Date
                HStack(spacing: DUSpacing.xxs) {
                    Image(systemName: "calendar")
                        .font(.system(size: 12))
                    Text(formattedDate)
                }
                .font(DUFont.bodySmall)
                .foregroundStyle(textSecondaryColor)

                // Location
                HStack(spacing: DUSpacing.xxs) {
                    Image(systemName: "location")
                        .font(.system(size: 12))
                    Text(event.location)
                }
                .font(DUFont.bodySmall)
                .foregroundStyle(textSecondaryColor)

                // Attendee count
                if event.attendeeCount > 0 {
                    HStack(spacing: DUSpacing.xxs) {
                        Image(systemName: "person.2")
                            .font(.system(size: 12))
                        Text("\(event.attendeeCount) attendees")
                    }
                    .font(DUFont.bodySmall)
                    .foregroundStyle(DUColors.primary)
                }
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

    private var eventImage: some View {
        Group {
            if event.imageURL != nil {
                AsyncImage(url: event.imageURL) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                } placeholder: {
                    imagePlaceholder
                }
            } else {
                imagePlaceholder
            }
        }
        .frame(height: 140)
        .clipShape(RoundedRectangle(cornerRadius: DURadius.md))
    }

    private var imagePlaceholder: some View {
        ZStack {
            LinearGradient(
                colors: [DUColors.primary.opacity(0.4), DUColors.accent.opacity(0.4)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            VStack(spacing: DUSpacing.xxs) {
                Image(systemName: "calendar")
                    .font(.system(size: 32))
                    .foregroundStyle(.white.opacity(0.9))

                Text(event.title)
                    .font(DUFont.headingSmall)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .padding(.horizontal, DUSpacing.md)
            }
        }
    }

    private var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d, yyyy"
        return formatter.string(from: event.startDate)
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

// MARK: - Preview

#Preview {
    NavigationStack {
        EventsScreen()
    }
}
