import SwiftUI

// MARK: - Chat Input Field

/// Text input for the SuperDoer AI chat
struct ChatInputField: View {
    @Binding var text: String
    let placeholder: String
    let onSend: () -> Void

    @FocusState private var isFocused: Bool
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        HStack(spacing: DUSpacing.sm) {
            TextField(placeholder, text: $text)
                .font(DUFont.bodyLarge)
                .foregroundStyle(textPrimaryColor)
                .focused($isFocused)
                .submitLabel(.send)
                .onSubmit {
                    if !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                        onSend()
                    }
                }

            // Send button
            Button(action: {
                if !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                    onSend()
                }
            }) {
                Image(systemName: "arrow.up")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 32, height: 32)
                    .background(
                        Circle()
                            .fill(canSend ? DUColors.primary : DUColors.primary.opacity(0.4))
                    )
            }
            .disabled(!canSend)
        }
        .padding(.horizontal, DUSpacing.sm)
        .padding(.vertical, DUSpacing.xxs)
        .background(
            RoundedRectangle(cornerRadius: DURadius.full)
                .stroke(isFocused ? DUColors.primary : borderColor, lineWidth: isFocused ? 2 : 1)
        )
    }

    private var canSend: Bool {
        !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    private var textPrimaryColor: Color {
        colorScheme == .dark ? DUColors.textPrimaryDark : DUColors.textPrimaryLight
    }

    private var borderColor: Color {
        colorScheme == .dark ? DUColors.borderDark : DUColors.borderLight
    }
}

// MARK: - Search Input Field

/// Search input for lists
struct SearchInputField: View {
    @Binding var text: String
    let placeholder: String
    var onClear: (() -> Void)? = nil

    @FocusState private var isFocused: Bool
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        HStack(spacing: DUSpacing.xxs) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 16))
                .foregroundStyle(textSecondaryColor)

            TextField(placeholder, text: $text)
                .font(DUFont.bodyLarge)
                .foregroundStyle(textPrimaryColor)
                .focused($isFocused)

            if !text.isEmpty {
                Button {
                    text = ""
                    onClear?()
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 16))
                        .foregroundStyle(textTertiaryColor)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, DUSpacing.sm)
        .padding(.vertical, DUSpacing.xs)
        .background(
            RoundedRectangle(cornerRadius: DURadius.md)
                .fill(backgroundColor)
        )
        .overlay(
            RoundedRectangle(cornerRadius: DURadius.md)
                .stroke(isFocused ? DUColors.primary : Color.clear, lineWidth: 2)
        )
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

    private var backgroundColor: Color {
        colorScheme == .dark ? DUColors.surfaceSecondaryDark : DUColors.surfaceSecondaryLight
    }
}

// MARK: - Dropdown Select Field

/// Dropdown-style select field for filters
struct SelectField: View {
    let title: String
    let placeholder: String
    let isExpanded: Bool
    let onTap: () -> Void

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        VStack(alignment: .leading, spacing: DUSpacing.xxs) {
            Text(title)
                .font(DUFont.headingSmall)
                .foregroundStyle(textPrimaryColor)

            Button(action: onTap) {
                HStack {
                    Text(placeholder)
                        .font(DUFont.bodyLarge)
                        .foregroundStyle(textSecondaryColor)

                    Spacer()

                    Image(systemName: "chevron.up.chevron.down")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(textSecondaryColor)
                }
                .padding(.horizontal, DUSpacing.sm)
                .padding(.vertical, DUSpacing.xs)
                .background(
                    RoundedRectangle(cornerRadius: DURadius.md)
                        .stroke(borderColor, lineWidth: 1)
                )
            }
            .buttonStyle(.plain)
        }
    }

    private var textPrimaryColor: Color {
        colorScheme == .dark ? DUColors.textPrimaryDark : DUColors.textPrimaryLight
    }

    private var textSecondaryColor: Color {
        colorScheme == .dark ? DUColors.textSecondaryDark : DUColors.textSecondaryLight
    }

    private var borderColor: Color {
        colorScheme == .dark ? DUColors.borderDark : DUColors.borderLight
    }
}

// MARK: - Preview

#Preview("Input Fields") {
    VStack(spacing: DUSpacing.xl) {
        ChatInputField(
            text: .constant(""),
            placeholder: "Ask SuperDoer anything...",
            onSend: {}
        )

        ChatInputField(
            text: .constant("I want someone in fintech"),
            placeholder: "Ask SuperDoer anything...",
            onSend: {}
        )

        SearchInputField(
            text: .constant(""),
            placeholder: "Search people..."
        )

        SearchInputField(
            text: .constant("John"),
            placeholder: "Search people..."
        )

        SelectField(
            title: "Locations",
            placeholder: "Select countries...",
            isExpanded: false,
            onTap: {}
        )
    }
    .padding()
}
