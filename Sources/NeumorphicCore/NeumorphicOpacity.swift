import SwiftUI

/// Opacities applied to `shadowColor` / `highlightColor` by the surface and inset modifiers.
/// The theme colors carry no opacity of their own (see `NeumorphicTheme`); these are the single source.
enum NeumorphicOpacity {
    /// Raised surface, resting / pressed: dark shadow
    static func surfaceShadow(isPressed: Bool) -> Double { isPressed ? 0.1 : 0.3 }
    /// Raised surface, resting / pressed: light highlight
    static func surfaceHighlight(isPressed: Bool) -> Double { isPressed ? 0.4 : 0.8 }
    /// Sunken surface: dark inner shadow
    static let insetShadow = 0.3
    /// Sunken surface: light inner highlight
    static let insetHighlight = 0.8
}
