# MyNeuroUI

![Swift](https://img.shields.io/badge/Swift-6.2-orange?style=flat&logo=swift)
![SPM](https://img.shields.io/badge/SwiftPM-compatible-brightgreen?style=flat)
![iOS](https://img.shields.io/badge/iOS-17+-blue?style=flat&logo=apple)
![macOS](https://img.shields.io/badge/macOS-14+-blue?style=flat&logo=apple)
![tvOS](https://img.shields.io/badge/tvOS-17+-blue?style=flat&logo=apple)
![License](https://img.shields.io/badge/license-MIT-lightgrey?style=flat)

Neumorphic SwiftUI components with SF Symbols, smooth press animations, light and dark themes, and VoiceOver support. No external dependencies.

| Light | Dark |
|---|---|
| ![Controls, light](docs/images/gallery-controls-light.png) | ![Controls, dark](docs/images/gallery-controls-dark.png) |
| ![Display, light](docs/images/gallery-display-light.png) | ![Display, dark](docs/images/gallery-display-dark.png) |
| ![Text fields, light](docs/images/gallery-input-light.png) | ![Text fields, dark](docs/images/gallery-input-dark.png) |

---

## Components

| Component | What it is |
|-----------|------------|
| `NeuroToggle` | Pressable on/off icon button that stays pressed while on |
| `NeuroSlider` | Drag slider with optional step, VoiceOver adjust actions and tvOS remote support |
| `NeuroSegmentedControl` | Sunken track with a raised pill that slides to the selected segment |
| `NeuroTextField` | Sunken text field with focus ring, secure entry and error state |
| `NeuroCard` | Raised container |
| `NeuroBadge` | Small label with an optional SF Symbol |
| `NeuroDivider` | Horizontal or vertical groove |
| `NeuroProgress` | Progress bar or ring |
| `MyNeuroButton` | The original icon button, kept for backward compatibility |

All components live in the `NeumorphicUI` library (`MyNeuroButton` has its own). Each takes an optional `theme:` and otherwise reads the theme from the SwiftUI environment.

---

## Requirements

| Requirement | Minimum version |
|-------------|----------------|
| Swift       | 6.2            |
| iOS         | 17+            |
| macOS       | 14+            |
| tvOS        | 17+            |
| Xcode       | 26+            |

---

## Installation

### Swift Package Manager

In Xcode: **File → Add Package Dependencies**, then enter the repository URL:

```
https://github.com/AlvarArias/MyNeuroUI
```

Or add it to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/AlvarArias/MyNeuroUI.git", from: "1.1.0")
],
targets: [
    .target(
        name: "YourApp",
        dependencies: [
            .product(name: "NeumorphicUI", package: "MyNeuroUI"),
            .product(name: "NeumorphicCore", package: "MyNeuroUI"),
        ]
    )
]
```

> The repository used to be called `MyNeuroButton`. GitHub redirects the old URL, so existing projects keep resolving. New projects should use the `MyNeuroUI` URL above. The `MyNeuroButton` *library* (see below) keeps its name.

The package exposes three libraries:

| Library | Use it for |
|---------|-----------|
| `NeumorphicUI` | The components above (everything except `MyNeuroButton`) |
| `NeumorphicCore` | Themes, `neumorphicSurface` / `neumorphicInset` modifiers and `NeuroPressable`, to build your own neumorphic views |
| `MyNeuroButton` | The legacy `MyNeuroButton` view |

---

## Quick start

```swift
import SwiftUI
import NeumorphicCore
import NeumorphicUI

struct SettingsView: View {
    // The theme comes from the environment, so the background follows light and dark mode.
    @Environment(\.neumorphicTheme) private var theme
    @State private var notifications = false
    @State private var volume = 0.5
    @State private var period = 0

    var body: some View {
        VStack(spacing: 32) {
            NeuroToggle(icon: "bell", iconFilled: "bell.fill", isOn: $notifications)

            NeuroSlider(value: $volume, accessibilityLabel: "Volume")

            NeuroSegmentedControl(
                selection: $period,
                titles: ["Day", "Week", "Month"],
                accessibilityLabel: "Period")
        }
        .padding(32)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(theme.background)
    }
}

@main
struct DemoApp: App {
    var body: some Scene {
        WindowGroup {
            SettingsView()
                .neumorphicTheme()   // opt in once at the root: light and dark, picked by the color scheme
        }
    }
}
```

### Components in a few lines

```swift
// Raised container, with a badge and a divider inside
NeuroCard {
    VStack(alignment: .leading, spacing: 12) {
        Text("Weekly summary").font(.headline)
        NeuroDivider()
        NeuroBadge("New", systemImage: "sparkles", tint: .orange)
    }
}

// Progress: bar or ring, with an optional VoiceOver label
NeuroProgress(value: 0.7, accessibilityLabel: "Download")
NeuroProgress(value: 0.35, style: .ring, tint: .green, thickness: 14)
    .frame(width: 90, height: 90)

// Text field with an error state
NeuroTextField(
    "Name", text: $name, systemImage: "person",
    isError: true, errorMessage: "Name is required")
```

---

## Theming

Every color, radius and shadow comes from a `NeumorphicTheme`. Two presets ship with the package: `.default` (light) and `.dark`.

```swift
// Adaptive: light in light mode, dark in dark mode (opt in at the root of your app)
ContentView()
    .neumorphicTheme()

// A custom theme for a subtree
let warm = NeumorphicTheme(
    background: Color(red: 0.95, green: 0.9, blue: 0.85),
    cornerRadius: 16,
    normalShadowRadius: 12)

CardsScreen()
    .neumorphicTheme(warm)

// Or for a single component
NeuroCard(theme: warm) { Text("Custom") }
```

`Color.neumorphicBackground` is always the **light** default. In dark mode, read the theme from the environment instead:

```swift
@Environment(\.neumorphicTheme) private var theme
// ...
.background(theme.background)
```

---

## Accessibility and localization

- **Labels:** `NeuroSlider`, `NeuroProgress` and `NeuroSegmentedControl` take an optional `accessibilityLabel`. If you give none, none is invented and VoiceOver reads only the role and value.
- **Values and actions:** the slider exposes adjustable actions; progress and slider values are read as localized percentages.
- **Reduce Motion:** animations are skipped when the system setting is on.
- **Dynamic Type:** segmented-control titles shrink instead of being clipped.
- **Localization:** visible text (`NeuroBadge`, `NeuroTextField` title, segment titles) is a `LocalizedStringKey`, so string literals are looked up as keys. To pass a runtime `String`, wrap it: `NeuroBadge(LocalizedStringKey(text))`.
- **tvOS:** pressable components grow while focused, and the slider is controlled with the remote.

### Shadows and clipping

Raised components cast a shadow that extends past their frame by about the theme's `normalShadowRadius`. `ScrollView`, `List` and `.clipped()` cut anything outside the frame, so leave some padding around them.

---

## MyNeuroButton (legacy)

The original single-component library is still available. Its API is source compatible with `v1.0.0`, so existing code keeps working.

```swift
import MyNeuroButton

MyNeuroButton(
    icon: "heart",
    iconFilled: "heart.fill",
    fillColor: .red,
    width: 120,
    height: 80
) {
    performFavoriteAction()
}
```

| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `icon` | `String` | Required | SF Symbol name for normal state |
| `iconFilled` | `String` | Required | SF Symbol name for pressed state |
| `fillColor` | `Color` | `.blue` | Accent color when pressed |
| `width` | `CGFloat` | `100` | Button width in points |
| `height` | `CGFloat` | `100` | Button height in points |
| `theme` | `NeumorphicTheme?` | `nil` | Explicit theme; `nil` uses the environment theme |
| `action` | `() -> Void` | Required | Closure executed on tap |

The deprecated `init(icon:iconFull:fillColor:height:width:action:)` is kept until the next major version. For new code, use `NeuroToggle` (a button that keeps its state) from `NeumorphicUI`.

---

## Contributing

Read [`SPEC.md`](SPEC.md), [`ARCHITECTURE.md`](ARCHITECTURE.md) and [`tasks.md`](tasks.md) first. Run `swift build && swift test` before opening a pull request. Release notes are in [`CHANGELOG.md`](CHANGELOG.md).

---

## License

Available under the [MIT](LICENSE) license.

---

Developed by [Alvar Arias](https://github.com/AlvarArias) · [LinkedIn](https://www.linkedin.com/in/alvararias/) · [Portfolio](https://alvararias.github.io/)
