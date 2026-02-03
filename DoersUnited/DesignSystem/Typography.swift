import SwiftUI

// MARK: - Typography System

/// Type scale following iOS HIG with custom weights for premium feel
/// Uses SF Pro (system font) with intentional weight choices
enum DUFont {

    // MARK: - Display (Hero text, large titles)

    /// 34pt Bold - Screen titles, hero text
    static let displayLarge = Font.system(size: 34, weight: .bold, design: .default)

    /// 28pt Bold - Section headers
    static let displayMedium = Font.system(size: 28, weight: .bold, design: .default)

    /// 22pt Semibold - Card titles, important callouts
    static let displaySmall = Font.system(size: 22, weight: .semibold, design: .default)

    // MARK: - Headings

    /// 20pt Semibold - List section headers
    static let headingLarge = Font.system(size: 20, weight: .semibold, design: .default)

    /// 17pt Semibold - Card titles, names
    static let headingMedium = Font.system(size: 17, weight: .semibold, design: .default)

    /// 15pt Semibold - Emphasized body text
    static let headingSmall = Font.system(size: 15, weight: .semibold, design: .default)

    // MARK: - Body Text

    /// 17pt Regular - Primary body text
    static let bodyLarge = Font.system(size: 17, weight: .regular, design: .default)

    /// 15pt Regular - Secondary body text
    static let bodyMedium = Font.system(size: 15, weight: .regular, design: .default)

    /// 13pt Regular - Tertiary/caption text
    static let bodySmall = Font.system(size: 13, weight: .regular, design: .default)

    // MARK: - Labels & UI Elements

    /// 17pt Medium - Button labels
    static let buttonLarge = Font.system(size: 17, weight: .semibold, design: .default)

    /// 15pt Medium - Secondary buttons
    static let buttonMedium = Font.system(size: 15, weight: .medium, design: .default)

    /// 13pt Medium - Small buttons, chips
    static let buttonSmall = Font.system(size: 13, weight: .medium, design: .default)

    // MARK: - Captions & Metadata

    /// 12pt Regular - Timestamps, metadata
    static let caption = Font.system(size: 12, weight: .regular, design: .default)

    /// 11pt Medium - Badges, tags
    static let badge = Font.system(size: 11, weight: .medium, design: .default)

    /// 10pt Medium - Tiny labels
    static let micro = Font.system(size: 10, weight: .medium, design: .default)
}

// MARK: - Text Styles View Modifier

/// Convenience modifiers for common text styles
extension View {
    func duDisplayLarge() -> some View {
        self.font(DUFont.displayLarge)
    }

    func duDisplayMedium() -> some View {
        self.font(DUFont.displayMedium)
    }

    func duDisplaySmall() -> some View {
        self.font(DUFont.displaySmall)
    }

    func duHeadingLarge() -> some View {
        self.font(DUFont.headingLarge)
    }

    func duHeadingMedium() -> some View {
        self.font(DUFont.headingMedium)
    }

    func duHeadingSmall() -> some View {
        self.font(DUFont.headingSmall)
    }

    func duBodyLarge() -> some View {
        self.font(DUFont.bodyLarge)
    }

    func duBodyMedium() -> some View {
        self.font(DUFont.bodyMedium)
    }

    func duBodySmall() -> some View {
        self.font(DUFont.bodySmall)
    }

    func duCaption() -> some View {
        self.font(DUFont.caption)
    }
}

// MARK: - Line Height & Letter Spacing

/// Custom text style with full control
struct DUTextStyle: ViewModifier {
    let font: Font
    let color: Color
    let lineSpacing: CGFloat

    init(
        font: Font,
        color: Color = DUColors.textPrimaryLight,
        lineSpacing: CGFloat = 0
    ) {
        self.font = font
        self.color = color
        self.lineSpacing = lineSpacing
    }

    func body(content: Content) -> some View {
        content
            .font(font)
            .foregroundStyle(color)
            .lineSpacing(lineSpacing)
    }
}

extension View {
    func duTextStyle(_ style: DUTextStyle) -> some View {
        modifier(style)
    }
}
