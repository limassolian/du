import SwiftUI

// MARK: - My Profile Screen

/// Current user's profile (Profile Tab)
///
/// Layout:
/// 1. Profile header (image, name, role)
/// 2. Quick stats (connections, events attended)
/// 3. Settings sections
///
/// This is the current user's own profile view
struct MyProfileScreen: View {
    @Environment(\.colorScheme) private var colorScheme

    // Mock current user
    private let currentUser = MockData.people[0]

    @State private var showEditProfile = false
    @State private var showSettings = false

    var body: some View {
        ScrollView {
            VStack(spacing: DUSpacing.sectionSpacing) {
                // Profile header
                profileHeader

                // Quick stats
                statsSection

                // Menu sections
                menuSections
            }
            .padding(.top, DUSpacing.md)
            .padding(.bottom, DUSpacing.tabBarHeight)
        }
        .background(backgroundColor)
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    showSettings = true
                } label: {
                    Image(systemName: "gearshape")
                        .font(.system(size: 18))
                        .foregroundStyle(textPrimaryColor)
                }
            }
        }
        .sheet(isPresented: $showEditProfile) {
            // Edit profile sheet
            Text("Edit Profile")
        }
        .sheet(isPresented: $showSettings) {
            // Settings sheet
            Text("Settings")
        }
    }

    // MARK: - Profile Header

    private var profileHeader: some View {
        VStack(spacing: DUSpacing.md) {
            // Profile image
            ProfileImage(person: currentUser, size: .xlarge)

            // Name
            Text(currentUser.fullName)
                .font(DUFont.displaySmall)
                .foregroundStyle(textPrimaryColor)

            // Title and company
            HStack(spacing: DUSpacing.xxs) {
                Text(currentUser.title)
                    .font(DUFont.bodyMedium)
                Text("at")
                    .font(DUFont.bodyMedium)
                Text(currentUser.company)
                    .font(DUFont.bodyMedium)
                    .foregroundStyle(DUColors.accent)
            }
            .foregroundStyle(textSecondaryColor)

            // Role badge
            RoleBadge(role: currentUser.role)

            // Edit profile button
            Button {
                showEditProfile = true
            } label: {
                Text("Edit Profile")
                    .font(DUFont.buttonMedium)
                    .foregroundStyle(DUColors.primary)
            }
        }
        .padding(.horizontal, DUSpacing.screenHorizontal)
    }

    // MARK: - Stats Section

    private var statsSection: some View {
        HStack(spacing: DUSpacing.md) {
            StatCard(value: "47", label: "Connections")
            StatCard(value: "3", label: "Events")
        }
        .padding(.horizontal, DUSpacing.screenHorizontal)
    }

    // MARK: - Menu Sections

    private var menuSections: some View {
        VStack(spacing: DUSpacing.md) {
            // Account section
            MenuSection(title: "Account") {
                MenuRow(icon: "person", title: "Personal Information")
                MenuRow(icon: "briefcase", title: "Professional Details")
                MenuRow(icon: "target", title: "Networking Goals")
            }

            // Preferences section
            MenuSection(title: "Preferences") {
                MenuRow(icon: "bell", title: "Notifications")
                MenuRow(icon: "globe", title: "Location Settings")
                MenuRow(icon: "eye", title: "Privacy")
            }

            // Support section
            MenuSection(title: "Support") {
                MenuRow(icon: "questionmark.circle", title: "Help Center")
                MenuRow(icon: "envelope", title: "Contact Us")
                MenuRow(icon: "doc.text", title: "Terms of Service")
            }

            // Sign out
            Button {
                // Sign out action
            } label: {
                Text("Sign Out")
                    .font(DUFont.buttonMedium)
                    .foregroundStyle(DUColors.destructive)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, DUSpacing.sm)
            }
            .padding(.horizontal, DUSpacing.screenHorizontal)
            .padding(.top, DUSpacing.md)
        }
    }

    // MARK: - Colors

    private var backgroundColor: Color {
        colorScheme == .dark ? DUColors.backgroundDark : DUColors.backgroundLight
    }

    private var textPrimaryColor: Color {
        colorScheme == .dark ? DUColors.textPrimaryDark : DUColors.textPrimaryLight
    }

    private var textSecondaryColor: Color {
        colorScheme == .dark ? DUColors.textSecondaryDark : DUColors.textSecondaryLight
    }
}

// MARK: - Stat Card

private struct StatCard: View {
    let value: String
    let label: String

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        VStack(spacing: DUSpacing.xxs) {
            Text(value)
                .font(DUFont.displaySmall)
                .foregroundStyle(textPrimaryColor)

            Text(label)
                .font(DUFont.bodySmall)
                .foregroundStyle(textSecondaryColor)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, DUSpacing.md)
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
}

// MARK: - Menu Section

private struct MenuSection<Content: View>: View {
    let title: String
    @ViewBuilder let content: () -> Content

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        VStack(alignment: .leading, spacing: DUSpacing.xxs) {
            Text(title)
                .font(DUFont.headingSmall)
                .foregroundStyle(textSecondaryColor)
                .padding(.horizontal, DUSpacing.screenHorizontal)

            VStack(spacing: 0) {
                content()
            }
            .background(cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: DURadius.lg))
            .padding(.horizontal, DUSpacing.screenHorizontal)
        }
    }

    private var cardBackground: Color {
        colorScheme == .dark ? DUColors.surfaceDark : DUColors.surfaceLight
    }

    private var textSecondaryColor: Color {
        colorScheme == .dark ? DUColors.textSecondaryDark : DUColors.textSecondaryLight
    }
}

// MARK: - Menu Row

private struct MenuRow: View {
    let icon: String
    let title: String
    var action: (() -> Void)? = nil

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        Button {
            action?()
        } label: {
            HStack(spacing: DUSpacing.sm) {
                Image(systemName: icon)
                    .font(.system(size: 18))
                    .foregroundStyle(textSecondaryColor)
                    .frame(width: 24)

                Text(title)
                    .font(DUFont.bodyLarge)
                    .foregroundStyle(textPrimaryColor)

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(textTertiaryColor)
            }
            .padding(.horizontal, DUSpacing.md)
            .padding(.vertical, DUSpacing.sm)
        }
        .buttonStyle(.plain)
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
        MyProfileScreen()
    }
}
