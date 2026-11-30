import NeumorphicCore
import SwiftUI

extension NeumorphicTheme {
    /// The theme's ease-in-out animation, or `nil` when the user asked to reduce motion.
    /// Components pass the result to `.animation(_:value:)` so state changes snap instead of animating.
    func animation(reduceMotion: Bool) -> Animation? {
        reduceMotion ? nil : .easeInOut(duration: animationDuration)
    }
}
