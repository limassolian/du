import SwiftUI

// MARK: - Filters Modal

/// Filters modal for networking/people filtering
///
/// Layout:
/// 1. Header with title and close button
/// 2. Locations section (dropdown/multi-select)
/// 3. Roles section (chip selection)
/// 4. Apply CTA button (sticky bottom)
///
/// Design Philosophy:
/// - Modal presentation
/// - Chip-style selection for roles
/// - Clear Apply CTA
struct FiltersModal: View {
    let onApply: () -> Void
    let onDismiss: () -> Void

    @State private var selectedLocations: Set<String> = []
    @State private var selectedRoles: Set<UserRole> = []
    @State private var showLocationPicker = false

    @Environment(\.colorScheme) private var colorScheme

    private let locations = MockData.locations

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                // Content
                ScrollView {
                    VStack(alignment: .leading, spacing: DUSpacing.sectionSpacing) {
                        // Locations section
                        locationsSection

                        // Roles section
                        rolesSection
                    }
                    .padding(.horizontal, DUSpacing.screenHorizontal)
                    .padding(.top, DUSpacing.md)
                    .padding(.bottom, 100) // Space for button
                }

                // Apply button
                applyButton
            }
            .background(backgroundColor)
            .navigationTitle("Filters")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        onDismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(textSecondaryColor)
                            .frame(width: 32, height: 32)
                            .background(
                                Circle()
                                    .fill(surfaceSecondaryColor)
                            )
                    }
                }
            }
            .sheet(isPresented: $showLocationPicker) {
                LocationMultiPickerSheet(
                    selectedLocations: $selectedLocations,
                    locations: locations
                )
                .presentationDetents([.medium, .large])
            }
        }
    }

    // MARK: - Locations Section

    private var locationsSection: some View {
        VStack(alignment: .leading, spacing: DUSpacing.sm) {
            Text("Locations")
                .font(DUFont.headingSmall)
                .foregroundStyle(textPrimaryColor)

            Button {
                showLocationPicker = true
            } label: {
                HStack {
                    Text(locationPlaceholder)
                        .font(DUFont.bodyLarge)
                        .foregroundStyle(selectedLocations.isEmpty ? textTertiaryColor : textPrimaryColor)

                    Spacer()

                    Image(systemName: "chevron.up.chevron.down")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(textSecondaryColor)
                }
                .padding(.horizontal, DUSpacing.sm)
                .padding(.vertical, DUSpacing.sm)
                .background(
                    RoundedRectangle(cornerRadius: DURadius.md)
                        .stroke(borderColor, lineWidth: 1)
                )
            }
            .buttonStyle(.plain)

            // Selected location chips
            if !selectedLocations.isEmpty {
                FlowLayout(spacing: DUSpacing.xxs) {
                    ForEach(Array(selectedLocations), id: \.self) { locationId in
                        if let location = locations.first(where: { $0.id == locationId }) {
                            selectedLocationChip(location)
                        }
                    }
                }
            }
        }
    }

    private var locationPlaceholder: String {
        selectedLocations.isEmpty
            ? "Select countries..."
            : "\(selectedLocations.count) selected"
    }

    private func selectedLocationChip(_ location: Location) -> some View {
        HStack(spacing: DUSpacing.xxxs) {
            Text(location.name)
                .font(DUFont.buttonSmall)

            Button {
                selectedLocations.remove(location.id)
            } label: {
                Image(systemName: "xmark")
                    .font(.system(size: 10, weight: .bold))
            }
        }
        .foregroundStyle(.white)
        .padding(.horizontal, DUSpacing.xs)
        .padding(.vertical, DUSpacing.xxs)
        .background(
            Capsule()
                .fill(DUColors.primary)
        )
    }

    // MARK: - Roles Section

    private var rolesSection: some View {
        VStack(alignment: .leading, spacing: DUSpacing.sm) {
            Text("Roles")
                .font(DUFont.headingSmall)
                .foregroundStyle(textPrimaryColor)

            HStack(spacing: DUSpacing.xxs) {
                ForEach(UserRole.allCases) { role in
                    SelectableChip(
                        title: role.displayName,
                        isSelected: selectedRoles.contains(role)
                    ) {
                        if selectedRoles.contains(role) {
                            selectedRoles.remove(role)
                        } else {
                            selectedRoles.insert(role)
                        }
                    }
                }
            }
        }
    }

    // MARK: - Apply Button

    private var applyButton: some View {
        Button {
            onApply()
            onDismiss()
        } label: {
            Text("Apply Filters")
                .font(DUFont.buttonLarge)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 52)
                .background(
                    RoundedRectangle(cornerRadius: DURadius.xl)
                        .fill(Color.black)
                )
        }
        .buttonStyle(.plain)
        .padding(.horizontal, DUSpacing.screenHorizontal)
        .padding(.bottom, DUSpacing.bottomActionPadding)
        .background(
            Rectangle()
                .fill(cardBackground)
                .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: -5)
                .ignoresSafeArea(edges: .bottom)
        )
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

    private var textTertiaryColor: Color {
        colorScheme == .dark ? DUColors.textTertiaryDark : DUColors.textTertiaryLight
    }

    private var surfaceSecondaryColor: Color {
        colorScheme == .dark ? DUColors.surfaceSecondaryDark : DUColors.surfaceSecondaryLight
    }

    private var borderColor: Color {
        colorScheme == .dark ? DUColors.borderDark : DUColors.borderLight
    }
}

// MARK: - Location Multi-Picker Sheet

struct LocationMultiPickerSheet: View {
    @Binding var selectedLocations: Set<String>
    let locations: [Location]

    @Environment(\.dismiss) private var dismiss
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        NavigationStack {
            List {
                ForEach(locations) { location in
                    Button {
                        if selectedLocations.contains(location.id) {
                            selectedLocations.remove(location.id)
                        } else {
                            selectedLocations.insert(location.id)
                        }
                    } label: {
                        HStack {
                            Text(location.name)
                                .foregroundStyle(textPrimaryColor)

                            Spacer()

                            if selectedLocations.contains(location.id) {
                                Image(systemName: "checkmark")
                                    .foregroundStyle(DUColors.primary)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Select Countries")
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
    FiltersModal(
        onApply: {},
        onDismiss: {}
    )
}
