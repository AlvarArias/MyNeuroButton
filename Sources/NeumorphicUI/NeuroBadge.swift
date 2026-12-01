import NeumorphicCore
import SwiftUI

/// Small raised capsule with a label and an optional SF Symbol.
///
/// The shadow extends a few points past the badge; leave room around it inside clipped containers.
@MainActor
public struct NeuroBadge: View {

    // MARK: - Private Properties

    @Environment(\.neumorphicTheme) private var environmentTheme

    // MARK: - Public Properties

    /// Badge text, looked up as a localization key
    public let text: LocalizedStringKey

    /// Optional SF Symbol shown before the text
    public let systemImage: String?

    /// Text and icon color. `nil` uses the theme foreground.
    public let tint: Color?

    private let explicitTheme: NeumorphicTheme?

    /// Theme given at init, or `.default` when none was given. When none was given the
    /// environment theme is applied at render time (ADR-003), which this property cannot see.
    public var theme: NeumorphicTheme { explicitTheme ?? .default }

    // MARK: - Initialization

    /// - Parameters:
    ///   - text: Badge label; looked up as a localization key.
    ///   - systemImage: Optional SF Symbol shown before the text. Hidden from VoiceOver.
    ///   - tint: Text and icon color; `nil` uses the theme foreground.
    ///   - theme: Explicit theme; `nil` uses the environment theme.
    public init(
        _ text: LocalizedStringKey,
        systemImage: String? = nil,
        tint: Color? = nil,
        theme: NeumorphicTheme? = nil
    ) {
        self.text = text
        self.systemImage = systemImage
        self.tint = tint
        self.explicitTheme = theme
    }

    // MARK: - Body

    public var body: some View {
        let resolved = explicitTheme ?? environmentTheme
        // Badges are small: cap the shadow so it does not swallow the label.
        let relief = resolved.cappingShadow(at: NeuroMetrics.badgeShadowCap)

        HStack(spacing: 4) {
            if let systemImage {
                Image(systemName: systemImage)
                    .accessibilityHidden(true)
            }
            Text(text)
        }
        .font(.caption.weight(.semibold))
        .foregroundStyle(tint ?? resolved.foreground)
        .padding(.horizontal, 10)
        .padding(.vertical, 5)
        .background {
            Capsule()
                .fill(resolved.background)
                .neumorphicSurface(theme: relief, isPressed: false)
        }
    }
}
