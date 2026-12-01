# Changelog

Format based on [Keep a Changelog](https://keepachangelog.com/). The project follows [SemVer](https://semver.org/).

## [1.1.0] — Unreleased

Adds a component library on top of `v1.0.0` (which shipped `MyNeuroButton`, `NeuroToggle`, `NeumorphicTheme` and `NeumorphicSurface`). Nothing published in `v1.0.0` is removed or renamed, so this is a minor release.

### Added
- **Components** in `NeumorphicUI`: `NeuroSlider`, `NeuroSegmentedControl` (with `NeuroSegment`), `NeuroTextField`, `NeuroCard`, `NeuroBadge`, `NeuroDivider` and `NeuroProgress` (bar and ring).
- **Theming through the environment** (ADR-003, ADR-005): `View.neumorphicTheme(_:)`, an adaptive `View.neumorphicTheme(light:dark:)` and a `.dark` preset. Every component now resolves `explicit theme ?? environment theme`.
- **`NeumorphicInset`** (ADR-002): sunken surfaces in any shape, via `.neumorphicInset(theme:)` and `.neumorphicInset(in:theme:)`.
- **`NeuroPressable`** in `NeumorphicCore` (ADR-006): the pressable base used by the toggle, the button and the segmented control. Available to build your own components.
- New theme tokens, all with defaults: `insetShadowRadius`, `shadowColor`, `highlightColor`. `NeumorphicTheme` is now also `Equatable`.
- **Accessibility:** optional `accessibilityLabel` on `NeuroSlider`, `NeuroProgress` and `NeuroSegmentedControl` (ADR-008); VoiceOver adjust actions on the slider; Reduce Motion is respected everywhere, including the press animation; segmented-control titles shrink with large Dynamic Type instead of clipping.
- **Localization** (ADR-007): visible text on the new components is a `LocalizedStringKey`.
- **tvOS:** focus feedback for `NeuroToggle` and `MyNeuroButton` (they grow while focused), a focusable `NeuroSlider` controlled with the remote.

### Changed
- The repository is renamed from `MyNeuroButton` to **`MyNeuroUI`**, matching the package name in `Package.swift`. The old URL redirects. In `.product(name:package:)`, the package is now `"MyNeuroUI"`. The `MyNeuroButton` library product is unchanged.
- Components take `theme: NeumorphicTheme? = nil` instead of `theme: NeumorphicTheme = .default`. Calls that pass or omit `theme:` keep compiling. When no theme is given, the environment theme applies, so on a view inside `.neumorphicTheme(...)` the component now follows it. The public `theme` property stays non-optional (the explicit theme or `.default`) and does **not** reflect the environment.
- Minimum platforms lowered from iOS 26 / macOS 26 / tvOS 26 to **iOS 17 / macOS 14 / tvOS 17** (ADR-004). Swift 6.2 and Xcode 26 are still required to build the package.

### Notes on the new components' API
These are decisions taken before the components were first released, so they are not breaking, but they are worth knowing:
- `NeuroProgress` does **not** announce a default "Progress" label; pass `accessibilityLabel:` if you want one (ADR-008).
- Text parameters are `LocalizedStringKey`. A runtime `String` must be wrapped: `NeuroBadge(LocalizedStringKey(text))` (ADR-007).
- The thickness of a bar, track or ring is `thickness` in both `NeuroProgress` and `NeuroSlider`; the knob is `knobSize` (ADR-009).

### Compatibility
- `MyNeuroButton` keeps its API (source compatible with `v1.0.0`), including its deprecated `init(icon:iconFull:fillColor:height:width:action:)`, which stays until the next major version.

### Not verified yet
- VoiceOver on a physical device (tracked as T-032 in `tasks.md`).
