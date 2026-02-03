import SwiftUI

// MARK: - Spacing System

/// 4px base unit spacing scale
/// Generous spacing for premium, breathable layouts
enum DUSpacing {

    // MARK: - Base Units

    /// 4pt - Micro spacing (icon gaps, tight elements)
    static let xxxs: CGFloat = 4

    /// 8pt - Extra small (inline elements)
    static let xxs: CGFloat = 8

    /// 12pt - Small (compact spacing)
    static let xs: CGFloat = 12

    /// 16pt - Medium (standard element spacing)
    static let sm: CGFloat = 16

    /// 20pt - Medium-large
    static let md: CGFloat = 20

    /// 24pt - Large (section spacing)
    static let lg: CGFloat = 24

    /// 32pt - Extra large (major sections)
    static let xl: CGFloat = 32

    /// 40pt - 2XL (screen padding top/bottom)
    static let xxl: CGFloat = 40

    /// 48pt - 3XL (hero spacing)
    static let xxxl: CGFloat = 48

    /// 64pt - 4XL (major section breaks)
    static let huge: CGFloat = 64

    // MARK: - Semantic Spacing

    /// Screen horizontal padding
    static let screenHorizontal: CGFloat = 20

    /// Screen vertical padding (safe area aware)
    static let screenVertical: CGFloat = 16

    /// Card internal padding
    static let cardPadding: CGFloat = 16

    /// Space between cards in a list
    static let cardSpacing: CGFloat = 12

    /// Space between sections
    static let sectionSpacing: CGFloat = 32

    /// Space between section header and content
    static let sectionHeaderSpacing: CGFloat = 16

    /// Tab bar height (approximate for layout)
    static let tabBarHeight: CGFloat = 83

    /// Bottom safe area + button padding
    static let bottomActionPadding: CGFloat = 34
}

// MARK: - Corner Radius

/// Consistent corner radii for rounded elements
enum DURadius {

    /// 4pt - Subtle rounding (tags, badges)
    static let xs: CGFloat = 4

    /// 8pt - Small rounding (buttons, chips)
    static let sm: CGFloat = 8

    /// 12pt - Medium rounding (cards, inputs)
    static let md: CGFloat = 12

    /// 16pt - Large rounding (modals, sheets)
    static let lg: CGFloat = 16

    /// 20pt - Extra large rounding (hero cards)
    static let xl: CGFloat = 20

    /// 24pt - 2XL rounding (profile images medium)
    static let xxl: CGFloat = 24

    /// Full circle
    static let full: CGFloat = 9999
}

// MARK: - Shadow Definitions

/// Elevation shadows for depth hierarchy
struct DUShadow {

    /// Subtle elevation (cards at rest)
    static let sm = ShadowStyle(
        color: Color.black.opacity(0.04),
        radius: 8,
        x: 0,
        y: 2
    )

    /// Medium elevation (cards on hover/press)
    static let md = ShadowStyle(
        color: Color.black.opacity(0.08),
        radius: 16,
        x: 0,
        y: 4
    )

    /// Large elevation (modals, popovers)
    static let lg = ShadowStyle(
        color: Color.black.opacity(0.12),
        radius: 24,
        x: 0,
        y: 8
    )

    /// Inner shadow for inputs
    static let inner = ShadowStyle(
        color: Color.black.opacity(0.04),
        radius: 2,
        x: 0,
        y: 1
    )
}

struct ShadowStyle {
    let color: Color
    let radius: CGFloat
    let x: CGFloat
    let y: CGFloat
}

// MARK: - Shadow View Modifier

extension View {
    func duShadow(_ style: ShadowStyle) -> some View {
        self.shadow(
            color: style.color,
            radius: style.radius,
            x: style.x,
            y: style.y
        )
    }
}

// MARK: - Layout Helpers

extension View {
    /// Standard screen horizontal padding
    func screenPadding() -> some View {
        self.padding(.horizontal, DUSpacing.screenHorizontal)
    }

    /// Card padding
    func cardPadding() -> some View {
        self.padding(DUSpacing.cardPadding)
    }
}
