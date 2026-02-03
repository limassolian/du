import SwiftUI

// MARK: - Looking For Screen

/// Screen for selecting networking intent tags
///
/// Design:
/// - Multi-select chip/tag grid
/// - Minimum 1 selection required
/// - Tags flow naturally with wrapping layout
/// - Selected tags fill with primary color
struct LookingForScreen: View {
    @Binding var selectedTags: Set<LookingForTag>
    let onContinue: () -> Void

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        VStack(spacing: 0) {
            // Header
            VStack(spacing: DUSpacing.sm) {
                Text("What are you\nlooking for?")
                    .font(DUFont.displayMedium)
                    .foregroundStyle(textPrimaryColor)
                    .multilineTextAlignment(.center)

                Text("Select all that apply. This helps us find\nthe right connections for you.")
                    .font(DUFont.bodyLarge)
                    .foregroundStyle(textSecondaryColor)
                    .multilineTextAlignment(.center)
            }
            .padding(.horizontal, DUSpacing.screenHorizontal)
            .padding(.top, DUSpacing.xl)

            Spacer()

            // Tag grid
            VStack(spacing: DUSpacing.sm) {
                FlowLayout(spacing: DUSpacing.xs) {
                    ForEach(LookingForTag.allCases) { tag in
                        LookingForChip(
                            tag: tag,
                            isSelected: selectedTags.contains(tag)
                        ) {
                            toggleTag(tag)
                        }
                    }
                }
            }
            .padding(.horizontal, DUSpacing.screenHorizontal)

            Spacer()

            // Selection count
            if !selectedTags.isEmpty {
                Text("\(selectedTags.count) selected")
                    .font(DUFont.bodyMedium)
                    .foregroundStyle(DUColors.primary)
                    .padding(.bottom, DUSpacing.md)
            }

            // Continue button
            Button(action: onContinue) {
                Text("Continue")
                    .font(DUFont.buttonLarge)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(
                        RoundedRectangle(cornerRadius: DURadius.xl)
                            .fill(canContinue ? DUColors.primary : DUColors.primary.opacity(0.4))
                    )
            }
            .buttonStyle(.plain)
            .disabled(!canContinue)
            .padding(.horizontal, DUSpacing.screenHorizontal)
            .padding(.bottom, DUSpacing.xxl)
        }
    }

    // MARK: - Helpers

    private var canContinue: Bool {
        !selectedTags.isEmpty
    }

    private func toggleTag(_ tag: LookingForTag) {
        withAnimation(.easeInOut(duration: 0.2)) {
            if selectedTags.contains(tag) {
                selectedTags.remove(tag)
            } else {
                selectedTags.insert(tag)
            }
        }
    }

    // MARK: - Colors

    private var textPrimaryColor: Color {
        colorScheme == .dark ? DUColors.textPrimaryDark : DUColors.textPrimaryLight
    }

    private var textSecondaryColor: Color {
        colorScheme == .dark ? DUColors.textSecondaryDark : DUColors.textSecondaryLight
    }
}

// MARK: - Looking For Chip

private struct LookingForChip: View {
    let tag: LookingForTag
    let isSelected: Bool
    let onTap: () -> Void

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: DUSpacing.xxs) {
                Image(systemName: tagIcon)
                    .font(.system(size: 14))

                Text(tag.rawValue)
                    .font(DUFont.buttonMedium)
            }
            .foregroundStyle(isSelected ? .white : textColor)
            .padding(.horizontal, DUSpacing.md)
            .padding(.vertical, DUSpacing.sm)
            .background(
                Capsule()
                    .fill(isSelected ? DUColors.primary : backgroundColor)
            )
            .overlay(
                Capsule()
                    .stroke(isSelected ? Color.clear : borderColor, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }

    private var tagIcon: String {
        switch tag {
        case .introductionsToInvestors:
            return "chart.line.uptrend.xyaxis"
        case .marketExpansion:
            return "globe"
        case .pressVisibility:
            return "newspaper"
        case .cofounder:
            return "person.2"
        case .hiring:
            return "person.badge.plus"
        case .partnerships:
            return "handshake"
        case .advice:
            return "lightbulb"
        case .deals:
            return "briefcase"
        }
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

// MARK: - Preview

#Preview {
    LookingForScreen(selectedTags: .constant([.introductionsToInvestors, .hiring])) {}
}
