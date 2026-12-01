import SwiftUI

/// Applies a VoiceOver label only when one was given, so an absent label never overrides
/// what SwiftUI would infer (ADR-008).
struct OptionalAccessibilityLabel: ViewModifier {
    let label: LocalizedStringKey?

    @ViewBuilder
    func body(content: Content) -> some View {
        if let label {
            content.accessibilityLabel(label)
        } else {
            content
        }
    }
}
