import SwiftUI

// MARK: - Event Detail Screen

/// Event Detail View
///
/// Layout:
/// 1. Hero image (parallax on scroll)
/// 2. Event title + attendance badge
/// 3. Date and location info
/// 4. About section
/// 5. Bottom action bar (Networking + Agenda)
///
/// Design Philosophy:
/// - No overload, no scrolling hell
/// - Two clear CTAs dominate the experience
/// - Information is scannable, not overwhelming
struct EventDetailScreen: View {
    let event: Event

    @Environment(\.dismiss) private var dismiss
    @Environment(\.colorScheme) private var colorScheme

    @State private var showNetworking = false
    @State private var showAgenda = false
    @State private var showMoreOptions = false

    var body: some View {
        ZStack(alignment: .bottom) {
            // Main content
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    // Hero image
                    heroImage

                    // Content
                    VStack(alignment: .leading, spacing: DUSpacing.lg) {
                        // Title and attendance
                        titleSection

                        // Date and location
                        infoSection

                        // About
                        aboutSection
                    }
                    .padding(.horizontal, DUSpacing.screenHorizontal)
                    .padding(.top, DUSpacing.lg)
                    .padding(.bottom, 160) // Space for bottom bar
                }
            }
            .ignoresSafeArea(edges: .top)

            // Bottom action bar
            bottomActionBar
        }
        .background(backgroundColor)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                backButton
            }

            ToolbarItem(placement: .navigationBarTrailing) {
                moreButton
            }
        }
        .confirmationDialog("Event Options", isPresented: $showMoreOptions) {
            Button("Share Event") {
                // Share functionality
            }
            Button("Add to Calendar") {
                // Calendar functionality
            }
            Button("Cancel", role: .cancel) {}
        }
    }

    // MARK: - Hero Image

    private var heroImage: some View {
        GeometryReader { geometry in
            let minY = geometry.frame(in: .global).minY
            let height = max(280, 280 + minY)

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
            .frame(width: geometry.size.width, height: height)
            .clipped()
            .offset(y: minY > 0 ? -minY : 0)
        }
        .frame(height: 280)
    }

    private var imagePlaceholder: some View {
        ZStack {
            LinearGradient(
                colors: [DUColors.primary, DUColors.accent],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            VStack(spacing: DUSpacing.sm) {
                Image(systemName: "calendar")
                    .font(.system(size: 48))
                    .foregroundStyle(.white.opacity(0.9))

                Text(event.title)
                    .font(DUFont.displaySmall)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, DUSpacing.xl)
            }
        }
    }

    // MARK: - Title Section

    private var titleSection: some View {
        VStack(alignment: .leading, spacing: DUSpacing.sm) {
            Text(event.title)
                .font(DUFont.displayMedium)
                .foregroundStyle(textPrimaryColor)

            // Attendance badge
            if event.attendeeCount > 0 {
                AttendeeBadge(count: event.attendeeCount)
            }
        }
    }

    // MARK: - Info Section

    private var infoSection: some View {
        VStack(spacing: DUSpacing.sm) {
            // Date
            HStack(spacing: DUSpacing.sm) {
                ZStack {
                    RoundedRectangle(cornerRadius: DURadius.sm)
                        .fill(surfaceSecondaryColor)
                        .frame(width: 44, height: 44)

                    Image(systemName: "calendar")
                        .font(.system(size: 18))
                        .foregroundStyle(textSecondaryColor)
                }

                Text(event.dateRangeFormatted)
                    .font(DUFont.bodyMedium)
                    .foregroundStyle(textPrimaryColor)

                Spacer()
            }

            // Location
            HStack(spacing: DUSpacing.sm) {
                ZStack {
                    RoundedRectangle(cornerRadius: DURadius.sm)
                        .fill(surfaceSecondaryColor)
                        .frame(width: 44, height: 44)

                    Image(systemName: "location")
                        .font(.system(size: 18))
                        .foregroundStyle(textSecondaryColor)
                }

                VStack(alignment: .leading, spacing: 2) {
                    if let venue = event.venue {
                        Text(venue)
                            .font(DUFont.bodyMedium)
                            .foregroundStyle(textPrimaryColor)
                    }
                    Text(event.location)
                        .font(DUFont.bodySmall)
                        .foregroundStyle(textSecondaryColor)
                }

                Spacer()
            }
        }
    }

    // MARK: - About Section

    private var aboutSection: some View {
        VStack(alignment: .leading, spacing: DUSpacing.sm) {
            Text("About")
                .font(DUFont.headingLarge)
                .foregroundStyle(textPrimaryColor)

            Text(event.description)
                .font(DUFont.bodyMedium)
                .foregroundStyle(textSecondaryColor)
                .lineSpacing(4)
        }
    }

    // MARK: - Bottom Action Bar

    private var bottomActionBar: some View {
        VStack(spacing: DUSpacing.sm) {
            // Networking button
            Button {
                showNetworking = true
            } label: {
                HStack {
                    Text("Networking")
                        .font(DUFont.buttonLarge)

                    Spacer()

                    Image(systemName: "point.3.connected.trianglepath.dotted")
                        .font(.system(size: 20))
                }
                .foregroundStyle(.white)
                .frame(height: 52)
                .padding(.horizontal, DUSpacing.md)
                .background(
                    RoundedRectangle(cornerRadius: DURadius.xl)
                        .fill(DUColors.primary)
                )
            }
            .buttonStyle(.plain)

            // Agenda button
            Button {
                showAgenda = true
            } label: {
                HStack {
                    Text("Agenda")
                        .font(DUFont.buttonLarge)

                    Spacer()

                    Image(systemName: "calendar")
                        .font(.system(size: 20))
                }
                .foregroundStyle(.white)
                .frame(height: 52)
                .padding(.horizontal, DUSpacing.md)
                .background(
                    RoundedRectangle(cornerRadius: DURadius.xl)
                        .fill(DUColors.primary)
                )
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, DUSpacing.screenHorizontal)
        .padding(.top, DUSpacing.md)
        .padding(.bottom, DUSpacing.bottomActionPadding)
        .background(
            Rectangle()
                .fill(cardBackground)
                .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: -5)
                .ignoresSafeArea(edges: .bottom)
        )
    }

    // MARK: - Navigation Buttons

    private var backButton: some View {
        Button {
            dismiss()
        } label: {
            Image(systemName: "arrow.left")
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: 40, height: 40)
                .background(
                    Circle()
                        .fill(Color.black.opacity(0.5))
                )
        }
    }

    private var moreButton: some View {
        Button {
            showMoreOptions = true
        } label: {
            Image(systemName: "ellipsis")
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: 40, height: 40)
                .background(
                    Circle()
                        .fill(Color.black.opacity(0.5))
                )
        }
    }

    // MARK: - Colors

    private var backgroundColor: Color {
        colorScheme == .dark ? DUColors.backgroundDark : DUColors.backgroundLight
    }

    private var cardBackground: Color {
        colorScheme == .dark ? DUColors.surfaceDark : DUColors.surfaceLight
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

// MARK: - Preview

#Preview {
    NavigationStack {
        EventDetailScreen(event: MockData.events[0])
    }
}
