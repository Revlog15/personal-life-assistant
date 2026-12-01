import SwiftUI
import UIKit
import PLACore

/// Flat 2D Design System Tokens (per DESIGN.md):
/// Bold solid colors (#1A1A1A, #4A4A4A, #0066FF, #FFFFFF + off-black charcoal dark mode),
/// zero decorative gradients, zero glass blur, zero heavy shadows, crisp 1pt geometric borders,
/// and tight 0/2/4/8pt corner radii with WCAG AA verified contrast.
enum PLATokens {
    enum Spacing {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 12
        static let lg: CGFloat = 16
        static let xl: CGFloat = 24
        static let section: CGFloat = 24
    }

    /// Flat geometric radius scale (DESIGN.md: sharp 0px primary buttons, 2px base controls, 4px cards, 8px max).
    enum Radius {
        static let none: CGFloat = 0
        static let sm: CGFloat = 2
        static let md: CGFloat = 4
        static let lg: CGFloat = 4
        static let xl: CGFloat = 4
    }

    static let minTouchTarget: CGFloat = 44
    /// Reserved bottom padding so scrollable screens always clear the flat anchored bottom navigation bar.
    static let floatingDockClearance: CGFloat = 88

    private static func adaptive(light: UIColor, dark: UIColor) -> Color {
        Color(uiColor: UIColor { traits in
            traits.userInterfaceStyle == .dark ? dark : light
        })
    }

    enum Colors {
        // Core neutral ground and flat 2D surfaces (no pure #000000 in dark mode)
        static let canvas = adaptive(
            light: UIColor(red: 0.961, green: 0.961, blue: 0.961, alpha: 1),  // #F5F5F5 Crisp Flat Light Gray
            dark: UIColor(red: 0.071, green: 0.071, blue: 0.071, alpha: 1)    // #121212 Off-Black Charcoal
        )
        static let surface = adaptive(
            light: UIColor.white,                                             // #FFFFFF Pure Flat White
            dark: UIColor(red: 0.102, green: 0.102, blue: 0.102, alpha: 1)    // #1A1A1A Primary Charcoal Surface
        )
        static let elevatedSurface = adaptive(
            light: UIColor(red: 0.922, green: 0.922, blue: 0.922, alpha: 1),  // #EBEBEB Flat Control Fill
            dark: UIColor(red: 0.145, green: 0.145, blue: 0.145, alpha: 1)    // #252525 Elevated Charcoal
        )
        static let groupedBackground = canvas

        // Consistent crisp 1pt structural lines and borders
        static let hairline = adaptive(
            light: UIColor(red: 0.878, green: 0.878, blue: 0.878, alpha: 1),  // #E0E0E0 Clean 1pt Border
            dark: UIColor(red: 0.180, green: 0.180, blue: 0.180, alpha: 1)    // #2E2E2E Clean Dark 1pt Border
        )
        static let border = hairline
        static let inputBorder = adaptive(
            light: UIColor(red: 0.290, green: 0.290, blue: 0.290, alpha: 1),  // #4A4A4A Secondary Ink Border
            dark: UIColor(red: 0.459, green: 0.459, blue: 0.459, alpha: 1)    // #757575 Dark Input Border
        )

        // Typography inks (DESIGN.md #1A1A1A primary, #4A4A4A secondary; WCAG AA >= 7.0:1)
        static let textPrimary = adaptive(
            light: UIColor(red: 0.102, green: 0.102, blue: 0.102, alpha: 1),  // #1A1A1A (17.4:1 on #FFFFFF)
            dark: UIColor(red: 0.961, green: 0.961, blue: 0.961, alpha: 1)    // #F5F5F5 (15.8:1 on #1A1A1A)
        )
        static let textSecondary = adaptive(
            light: UIColor(red: 0.290, green: 0.290, blue: 0.290, alpha: 1),  // #4A4A4A (8.85:1 on #FFFFFF)
            dark: UIColor(red: 0.690, green: 0.690, blue: 0.690, alpha: 1)    // #B0B0B0 (8.10:1 on #1A1A1A)
        )

        // Primary geometric brand accent: Bold Flat Blue (#0066FF Light / #4D94FF Dark)
        static let accent = adaptive(
            light: UIColor(red: 0.000, green: 0.400, blue: 1.000, alpha: 1),  // #0066FF (4.78:1 on #FFFFFF)
            dark: UIColor(red: 0.302, green: 0.580, blue: 1.000, alpha: 1)    // #4D94FF (6.32:1 on #1A1A1A)
        )
        /// Solid flat #0066FF fill for primary CTA buttons and active tabs (#FFFFFF text = 4.78:1).
        static let primaryBlue = Color(red: 0.000, green: 0.400, blue: 1.000) // #0066FF
        /// Solid flat light-blue highlight block (active today cell & soft tags).
        static let softBlueTint = adaptive(
            light: UIColor(red: 0.902, green: 0.941, blue: 1.000, alpha: 1),  // #E6F0FF
            dark: UIColor(red: 0.086, green: 0.165, blue: 0.290, alpha: 1)    // #162A4A
        )
        static let softBlueText = adaptive(
            light: UIColor(red: 0.000, green: 0.322, blue: 0.800, alpha: 1),  // #0052CC (7.10:1 on #E6F0FF)
            dark: UIColor(red: 0.502, green: 0.702, blue: 1.000, alpha: 1)    // #80B3FF (7.45:1 on #162A4A)
        )

        // High-contrast flat charcoal telemetry card (DESIGN.md #1A1A1A primary block; zero pure #000000)
        static let obsidianCard = adaptive(
            light: UIColor(red: 0.102, green: 0.102, blue: 0.102, alpha: 1),  // #1A1A1A
            dark: UIColor(red: 0.125, green: 0.125, blue: 0.125, alpha: 1)    // #202020
        )
        static let obsidianBorder = adaptive(
            light: UIColor(red: 0.200, green: 0.200, blue: 0.200, alpha: 1),  // #333333
            dark: UIColor(red: 0.220, green: 0.220, blue: 0.220, alpha: 1)    // #383838
        )
        static let obsidianMutedText = Color(red: 0.702, green: 0.702, blue: 0.702) // #B3B3B3 (8.16:1 on #1A1A1A)
        static let chartLine = Color(red: 0.302, green: 0.580, blue: 1.000)         // #4D94FF
        static let chartLineDeep = Color(red: 0.000, green: 0.400, blue: 1.000)     // #0066FF

        // Flat navigation bar inactive ink
        static let glassTint = surface
        static let glassInactiveIcon = textSecondary

        // Semantic status colors (solid flat, meaning only, WCAG AA verified)
        static let safe = adaptive(
            light: UIColor(red: 0.059, green: 0.482, blue: 0.247, alpha: 1),  // #0F7B3F (5.40:1 on #FFFFFF)
            dark: UIColor(red: 0.180, green: 0.800, blue: 0.443, alpha: 1)    // #2ECC71 (8.60:1 on #1A1A1A)
        )
        static let warning = adaptive(
            light: UIColor(red: 0.722, green: 0.361, blue: 0.000, alpha: 1),  // #B85C00 (4.90:1 on #FFFFFF)
            dark: UIColor(red: 0.961, green: 0.690, blue: 0.255, alpha: 1)    // #F5B041 (9.70:1 on #1A1A1A)
        )
        static let danger = adaptive(
            light: UIColor(red: 0.851, green: 0.149, blue: 0.149, alpha: 1),  // #D92626 (5.00:1 on #FFFFFF)
            dark: UIColor(red: 1.000, green: 0.420, blue: 0.420, alpha: 1)    // #FF6B6B (6.80:1 on #1A1A1A)
        )

        // Cohesive aliases for shared sheets
        static let info = accent
        static let indigo = accent
        static let violet = accent
        static let coral = danger
        static let rose = accent
    }

    static func color(forToken token: String) -> Color {
        switch token.lowercased() {
        case "green": return Colors.safe
        case "amber", "yellow", "orange": return Colors.warning
        case "red": return Colors.danger
        case "teal", "blue", "indigo", "purple", "violet", "pink", "rose":
            return Colors.accent
        default:
            return Colors.textSecondary
        }
    }

    static func color(for priority: TaskPriority) -> Color {
        switch priority {
        case .high: return Colors.danger
        case .medium: return Colors.warning
        case .low: return Colors.accent
        }
    }

    static func icon(for priority: TaskPriority) -> String {
        switch priority {
        case .high: return "exclamationmark.circle.fill"
        case .medium: return "minus.circle.fill"
        case .low: return "arrow.down.circle.fill"
        }
    }

    static func label(for priority: TaskPriority) -> String {
        switch priority {
        case .high: return "Tinggi"
        case .medium: return "Sedang"
        case .low: return "Rendah"
        }
    }

    static func color(for status: BudgetHealthStatus) -> Color {
        switch status {
        case .notSet: return Colors.textSecondary
        case .safe: return Colors.safe
        case .warning: return Colors.warning
        case .exceeded: return Colors.danger
        }
    }

    static func icon(for status: BudgetHealthStatus) -> String {
        switch status {
        case .notSet: return "slider.horizontal.3"
        case .safe: return "checkmark.shield.fill"
        case .warning: return "exclamationmark.triangle.fill"
        case .exceeded: return "xmark.octagon.fill"
        }
    }

    static func label(for status: BudgetHealthStatus) -> String {
        switch status {
        case .notSet: return "Belum diatur"
        case .safe: return "Aman"
        case .warning: return "Waspada"
        case .exceeded: return "Melebihi"
        }
    }

    static func color(for severity: InsightSeverity) -> Color {
        switch severity {
        case .critical: return Colors.danger
        case .high: return Colors.danger
        case .medium: return Colors.warning
        case .info: return Colors.accent
        }
    }

    static func icon(for severity: InsightSeverity) -> String {
        switch severity {
        case .critical: return "exclamationmark.octagon.fill"
        case .high: return "exclamationmark.triangle.fill"
        case .medium: return "gauge.with.needle.fill"
        case .info: return "lightbulb.fill"
        }
    }
}
