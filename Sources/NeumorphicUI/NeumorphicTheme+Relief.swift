import NeumorphicCore
import SwiftUI

/// Sizes and opacities that are specific to individual components and not part of the theme.
/// Named here so each number has one place and one reason.
enum NeuroMetrics {
    /// Largest shadow radius of a badge: it is small, so a bigger shadow swallows the label.
    static let badgeShadowCap: CGFloat = 4
    /// Largest shadow radius of the slider knob.
    static let knobShadowCap: CGFloat = 5
    /// Largest shadow radius of the segmented-control pill.
    static let pillShadowCap: CGFloat = 5
    /// Space between the symbol and the title inside a segment.
    static let segmentContentSpacing: CGFloat = 6
    /// Space between the sunken track and its pill, also between segments.
    static let segmentTrackPadding: CGFloat = 4
    /// Opacity of a segment's content while it is pressed and not selected.
    static let pressedSegmentOpacity = 0.6
    /// `NeuroDivider` groove: opacity of the dark strip.
    static let dividerShadowOpacity = 0.25
    /// `NeuroDivider` groove: opacity of the light strip.
    static let dividerHighlightOpacity = 0.8
}

extension NeumorphicTheme {
    /// Copy of the theme whose raised and pressed shadows never exceed `radius`.
    /// Small elements (badges, slider knobs, segmented-control pills) use it so the shadow does not swallow them.
    func cappingShadow(at radius: CGFloat) -> NeumorphicTheme {
        var capped = self
        capped.normalShadowRadius = min(normalShadowRadius, radius)
        capped.pressedShadowRadius = min(pressedShadowRadius, radius)
        return capped
    }
}
