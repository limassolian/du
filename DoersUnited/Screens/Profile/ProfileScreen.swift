import SwiftUI

// MARK: - Profile Screen (Other Users)

/// Profile view for viewing other users
///
/// Layout:
/// 1. Blurred background from profile photo
/// 2. Profile photo (hero size)
/// 3. Name
/// 4. Role badge (Founder/Investor/Operator)
/// 5. Title + company (company clickable)
/// 6. "Looking for" tags
/// 7. Network CTA (bottom sticky)
///
/// Design Philosophy:
/// - No bio text, no social content
/// - Focus on intent and action
/// - Scannable in 2 seconds
struct ProfileScreen: View {
    let person: Person

    @Environment(\.dismiss) private var dismiss
    @Environment(\.colorScheme) private var colorScheme

    @State private var showFilters = false

    var body: some View {
        ZStack(alignment: .bottom) {
            // Background with blur
            backgroundView

            // Content
            ScrollView {
                VStack(spacing: DUSpacing.lg) {
                    // Profile image
                    profileImage
                        .padding(.top, DUSpacing.xxl)

                    // Name
                    Text(person.fullName)
                        .font(DUFont.displayMedium)
                        .foregroundStyle(textPrimaryColor)

                    // Title and company
                    titleSection

                    // Role badge
                    RoleBadge(role: person.role)

                    // Looking for section
                    if !person.lookingFor.isEmpty {
                        lookingForSection
                    }
                }
                .padding(.horizontal, DUSpacing.screenHorizontal)
                .padding(.bottom, 120) // Space for bottom button
            }

            // Network button
            networkButton
        }
        .background(backgroundColor)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                logoButton
            }

            ToolbarItem(placement: .navigationBarTrailing) {
                filterButton
            }
        }
        .sheet(isPresented: $showFilters) {
            FiltersModal(
                onApply: { /* Apply filters */ },
                onDismiss: { showFilters = false }
            )
            .presentationDetents([.medium, .large])
        }
    }

    // MARK: - Background

    private var backgroundView: some View {
        GeometryReader { geometry in
            ZStack {
                // Blurred profile image or gradient
                if person.profileImageURL != nil {
                    AsyncImage(url: person.profileImageURL) { image in
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    } placeholder: {
                        gradientPlaceholder
                    }
                } else {
                    gradientPlaceholder
                }
            }
            .frame(width: geometry.size.width, height: geometry.size.height * 0.5)
            .blur(radius: 60)
            .opacity(0.6)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        }
        .ignoresSafeArea()
    }

    private var gradientPlaceholder: some View {
        LinearGradient(
            colors: [person.placeholderColor.opacity(0.5), person.placeholderColor.opacity(0.2)],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    // MARK: - Profile Image

    private var profileImage: some View {
        ProfileImage(person: person, size: .hero)
    }

    // MARK: - Title Section

    private var titleSection: some View {
        HStack(spacing: DUSpacing.xxs) {
            Text(person.title)
                .font(DUFont.bodyLarge)
                .foregroundStyle(textSecondaryColor)

            Text("at")
                .font(DUFont.bodyLarge)
                .foregroundStyle(textSecondaryColor)

            // Company link
            if let companyURL = person.companyURL {
                Link(destination: companyURL) {
                    Text(person.company)
                        .font(DUFont.bodyLarge)
                        .foregroundStyle(DUColors.accent)
                }
            } else {
                Text(person.company)
                    .font(DUFont.bodyLarge)
                    .foregroundStyle(DUColors.accent)
            }
        }
    }

    // MARK: - Looking For Section

    private var lookingForSection: some View {
        VStack(spacing: DUSpacing.sm) {
            Text("Looking for")
                .font(DUFont.bodyMedium)
                .foregroundStyle(textSecondaryColor)

            // Tags wrapped
            FlowLayout(spacing: DUSpacing.xxs) {
                ForEach(person.lookingFor) { tag in
                    LookingForTagView(tag: tag)
                }
            }
        }
    }

    // MARK: - Network Button

    private var networkButton: some View {
        Button {
            // Initiate network request
        } label: {
            HStack {
                Text("Network")
                    .font(DUFont.buttonLarge)

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.system(size: 16, weight: .semibold))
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
        .padding(.horizontal, DUSpacing.screenHorizontal)
        .padding(.bottom, DUSpacing.bottomActionPadding)
        .background(
            Rectangle()
                .fill(cardBackground)
                .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: -5)
                .ignoresSafeArea(edges: .bottom)
        )
    }

    // MARK: - Toolbar Buttons

    private var logoButton: some View {
        Button {
            dismiss()
        } label: {
            LogoImage(size: 32)
        }
    }

    private var filterButton: some View {
        FilterButton(hasActiveFilters: false) {
            showFilters = true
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
}

// MARK: - Flow Layout

/// Custom layout for wrapping tags
struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let sizes = subviews.map { $0.sizeThatFits(.unspecified) }
        return layout(sizes: sizes, proposal: proposal).size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let sizes = subviews.map { $0.sizeThatFits(.unspecified) }
        let offsets = layout(sizes: sizes, proposal: proposal).offsets

        for (offset, subview) in zip(offsets, subviews) {
            subview.place(
                at: CGPoint(x: bounds.minX + offset.x, y: bounds.minY + offset.y),
                proposal: .unspecified
            )
        }
    }

    private func layout(sizes: [CGSize], proposal: ProposedViewSize) -> (offsets: [CGPoint], size: CGSize) {
        let maxWidth = proposal.width ?? .infinity
        var offsets: [CGPoint] = []
        var currentPosition: CGPoint = .zero
        var lineHeight: CGFloat = 0
        var maxX: CGFloat = 0

        for size in sizes {
            if currentPosition.x + size.width > maxWidth, currentPosition.x > 0 {
                currentPosition.x = 0
                currentPosition.y += lineHeight + spacing
                lineHeight = 0
            }

            offsets.append(currentPosition)
            lineHeight = max(lineHeight, size.height)
            maxX = max(maxX, currentPosition.x + size.width)
            currentPosition.x += size.width + spacing
        }

        return (offsets, CGSize(width: maxX, height: currentPosition.y + lineHeight))
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        ProfileScreen(person: MockData.people[0])
    }
}
