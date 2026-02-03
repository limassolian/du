import SwiftUI

// MARK: - Color Tokens

/// Design System Colors
/// Calm, high-status, minimal palette inspired by Apple Wallet × Airbnb × Superhuman
extension Color {

    // MARK: - Brand Colors

    /// Primary brand color - used for primary CTAs
    static let duPrimary = Color("Primary", bundle: .main)

    /// Secondary accent - used for links and highlights
    static let duAccent = Color("Accent", bundle: .main)

    // MARK: - Semantic Colors

    /// Success state (accept actions)
    static let duSuccess = Color("Success", bundle: .main)

    /// Destructive/decline actions
    static let duDestructive = Color("Destructive", bundle: .main)

    // MARK: - Surface Colors

    /// Primary background
    static let duBackground = Color("Background", bundle: .main)

    /// Secondary/elevated surface (cards)
    static let duSurface = Color("Surface", bundle: .main)

    /// Tertiary surface (input fields, chips)
    static let duSurfaceSecondary = Color("SurfaceSecondary", bundle: .main)

    // MARK: - Text Colors

    /// Primary text color
    static let duTextPrimary = Color("TextPrimary", bundle: .main)

    /// Secondary/muted text
    static let duTextSecondary = Color("TextSecondary", bundle: .main)

    /// Tertiary/placeholder text
    static let duTextTertiary = Color("TextTertiary", bundle: .main)

    // MARK: - Border Colors

    /// Subtle border for cards and inputs
    static let duBorder = Color("Border", bundle: .main)

    /// Stronger border for selected states
    static let duBorderStrong = Color("BorderStrong", bundle: .main)
}

// MARK: - Fallback Colors (Runtime)

/// Fallback color definitions when asset catalog is not available
/// These match the design spec exactly
struct DUColors {
    // Brand
    static let primary = Color(hex: "4F46E5") // Indigo/violet blue
    static let accent = Color(hex: "7C3AED")  // Purple accent

    // Semantic
    static let success = Color(hex: "10B981") // Emerald
    static let destructive = Color(hex: "EF4444") // Red

    // Surfaces - Light Mode
    static let backgroundLight = Color(hex: "F9FAFB")
    static let surfaceLight = Color.white
    static let surfaceSecondaryLight = Color(hex: "F3F4F6")

    // Surfaces - Dark Mode
    static let backgroundDark = Color(hex: "111827")
    static let surfaceDark = Color(hex: "1F2937")
    static let surfaceSecondaryDark = Color(hex: "374151")

    // Text - Light Mode
    static let textPrimaryLight = Color(hex: "111827")
    static let textSecondaryLight = Color(hex: "6B7280")
    static let textTertiaryLight = Color(hex: "9CA3AF")

    // Text - Dark Mode
    static let textPrimaryDark = Color.white
    static let textSecondaryDark = Color(hex: "9CA3AF")
    static let textTertiaryDark = Color(hex: "6B7280")

    // Borders
    static let borderLight = Color(hex: "E5E7EB")
    static let borderDark = Color(hex: "374151")
}

// MARK: - Adaptive Colors

/// Environment-aware color provider
struct AdaptiveColors {
    @Environment(\.colorScheme) private var colorScheme

    var background: Color {
        colorScheme == .dark ? DUColors.backgroundDark : DUColors.backgroundLight
    }

    var surface: Color {
        colorScheme == .dark ? DUColors.surfaceDark : DUColors.surfaceLight
    }

    var surfaceSecondary: Color {
        colorScheme == .dark ? DUColors.surfaceSecondaryDark : DUColors.surfaceSecondaryLight
    }

    var textPrimary: Color {
        colorScheme == .dark ? DUColors.textPrimaryDark : DUColors.textPrimaryLight
    }

    var textSecondary: Color {
        colorScheme == .dark ? DUColors.textSecondaryDark : DUColors.textSecondaryLight
    }

    var textTertiary: Color {
        colorScheme == .dark ? DUColors.textTertiaryDark : DUColors.textTertiaryLight
    }

    var border: Color {
        colorScheme == .dark ? DUColors.borderDark : DUColors.borderLight
    }
}

// MARK: - Hex Color Extension

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

// MARK: - Gradient Definitions

/// Soft gradients for premium feel
struct DUGradients {
    /// Primary CTA gradient
    static let primary = LinearGradient(
        colors: [DUColors.primary, DUColors.accent],
        startPoint: .leading,
        endPoint: .trailing
    )

    /// Networking card background gradient
    static let networking = LinearGradient(
        colors: [
            Color(hex: "F5F3FF"),
            Color(hex: "FDF4FF")
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    /// Card shimmer effect
    static let shimmer = LinearGradient(
        colors: [
            Color.white.opacity(0),
            Color.white.opacity(0.5),
            Color.white.opacity(0)
        ],
        startPoint: .leading,
        endPoint: .trailing
    )
}
