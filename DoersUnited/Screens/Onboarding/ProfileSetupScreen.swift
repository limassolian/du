import SwiftUI

// MARK: - Profile Setup Screen

/// Screen for entering basic profile information
///
/// Fields:
/// - First name
/// - Last name
/// - Job title
/// - Company name
///
/// Design:
/// - Clean, minimal form
/// - Floating labels on text fields
/// - Real-time validation
/// - Keyboard aware scrolling
struct ProfileSetupScreen: View {
    @Binding var data: OnboardingData
    let onContinue: () -> Void

    @FocusState private var focusedField: ProfileField?
    @Environment(\.colorScheme) private var colorScheme

    enum ProfileField: Hashable {
        case firstName, lastName, title, company
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // Header
                VStack(spacing: DUSpacing.sm) {
                    Text("Tell us about\nyourself")
                        .font(DUFont.displayMedium)
                        .foregroundStyle(textPrimaryColor)
                        .multilineTextAlignment(.center)

                    Text("This information will appear on your profile")
                        .font(DUFont.bodyLarge)
                        .foregroundStyle(textSecondaryColor)
                        .multilineTextAlignment(.center)
                }
                .padding(.horizontal, DUSpacing.screenHorizontal)
                .padding(.top, DUSpacing.xl)
                .padding(.bottom, DUSpacing.xxl)

                // Form fields
                VStack(spacing: DUSpacing.lg) {
                    // Name row
                    HStack(spacing: DUSpacing.md) {
                        OnboardingTextField(
                            label: "First name",
                            text: $data.firstName,
                            placeholder: "John"
                        )
                        .focused($focusedField, equals: .firstName)
                        .submitLabel(.next)
                        .onSubmit { focusedField = .lastName }

                        OnboardingTextField(
                            label: "Last name",
                            text: $data.lastName,
                            placeholder: "Doe"
                        )
                        .focused($focusedField, equals: .lastName)
                        .submitLabel(.next)
                        .onSubmit { focusedField = .title }
                    }

                    OnboardingTextField(
                        label: "Job title",
                        text: $data.title,
                        placeholder: "CEO, Founder, Partner..."
                    )
                    .focused($focusedField, equals: .title)
                    .submitLabel(.next)
                    .onSubmit { focusedField = .company }

                    OnboardingTextField(
                        label: "Company",
                        text: $data.company,
                        placeholder: "Your company name"
                    )
                    .focused($focusedField, equals: .company)
                    .submitLabel(.done)
                    .onSubmit { focusedField = nil }
                }
                .padding(.horizontal, DUSpacing.screenHorizontal)

                Spacer(minLength: DUSpacing.xxl)
            }
        }
        .safeAreaInset(edge: .bottom) {
            // Continue button
            VStack(spacing: 0) {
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
                .padding(.vertical, DUSpacing.md)
            }
            .background(backgroundColor)
        }
        .onTapGesture {
            focusedField = nil
        }
    }

    // MARK: - Helpers

    private var canContinue: Bool {
        data.isProfileComplete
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

// MARK: - Onboarding Text Field

struct OnboardingTextField: View {
    let label: String
    @Binding var text: String
    let placeholder: String

    @FocusState private var isFocused: Bool
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        VStack(alignment: .leading, spacing: DUSpacing.xxs) {
            // Label
            Text(label)
                .font(DUFont.bodySmall)
                .foregroundStyle(isFocused ? DUColors.primary : textSecondaryColor)

            // Text field
            TextField(placeholder, text: $text)
                .font(DUFont.bodyLarge)
                .foregroundStyle(textPrimaryColor)
                .focused($isFocused)
                .padding(.horizontal, DUSpacing.sm)
                .padding(.vertical, DUSpacing.sm)
                .background(
                    RoundedRectangle(cornerRadius: DURadius.md)
                        .stroke(isFocused ? DUColors.primary : borderColor, lineWidth: isFocused ? 2 : 1)
                )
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

#Preview {
    ProfileSetupScreen(
        data: .constant(OnboardingData(
            firstName: "John",
            lastName: "",
            title: "",
            company: ""
        ))
    ) {}
}
