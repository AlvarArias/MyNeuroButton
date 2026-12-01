# ARCHITECTURE — MyNeuroUI

## Targets y dependencias
```
NeumorphicCore   (sin deps)   tokens, ViewModifiers, Color, NeuroPressable
      ↑
      ├── NeumorphicUI        componentes nuevos
      └── MyNeuroButton       legacy (compat)
```
Reglas:
- `NeumorphicCore` no importa ningún otro target.
- `NeumorphicUI` y `MyNeuroButton` solo dependen de `NeumorphicCore`; no se importan entre sí.
- Componentes nuevos van siempre en `NeumorphicUI`.
- Cero paquetes externos.

## Piezas clave
- `NeumorphicTheme` (struct `Sendable`): fondo, foreground, radios, duración de animación, radios de sombra.
- `NeumorphicSurface`: superficie elevada/presionada (escala + par de sombras). Sus opacidades y las de `NeumorphicInset` viven en el enum interno `NeumorphicOpacity` (Core): constantes con nombre, no tokens públicos (T-022).
- `NeumorphicInset<S: Shape>`: superficie hundida (sombra interior) en cualquier forma; `.neumorphicInset(theme:)` usa `RoundedRectangle` y `.neumorphicInset(in:theme:)` acepta otra forma. Para TextField, Slider y Progress.
- Componentes de `NeumorphicUI`: `NeuroToggle`, `NeuroCard`, `NeuroBadge`, `NeuroDivider`, `NeuroProgress`, `NeuroSlider`, `NeuroSegmentedControl` (con `NeuroSegment`; cada segmento es un `NeuroPressable`). Helper interno `NeumorphicTheme.cappingShadow(at:)` (`NeumorphicTheme+Relief.swift`) limita el radio de sombra de elementos pequeños (badge: 4, pomo del slider: 5, píldora del segmented: 5); esos valores, el espaciado del segmented y las opacidades del divider son constantes del enum interno `NeuroMetrics` (T-022). Helper interno `NeumorphicTheme.animation(reduceMotion:)` (`NeumorphicTheme+Motion.swift`) devuelve `nil` con "Reducir movimiento" activo; los componentes de UI lo usan para sus animaciones.
- Tema por `Environment` (ADR-003), presets `.default` y `.dark` (ADR-005).
- `NeuroPressable` (ADR-006): botón con seguimiento de pulsación y resolución de tema, base de los componentes pulsables.

## Patrón de componente
`@MainActor struct Neuro<Nombre>: View`, parámetro `theme: NeumorphicTheme? = nil` (cae al Environment), los componentes pulsables se construyen sobre `NeuroPressable` (que encapsula `Button` + `onLongPressGesture(minimumDuration: 0)`, no `ButtonStyle`, y la resolución de tema); estilo solo vía modifiers de Core. En tvOS el feedback lo da el focus engine; excepción: `NeuroSlider` no tiene `DragGesture` en tvOS y se controla con `onMoveCommand` (izquierda/derecha del mando) sobre una vista `focusable()`; el foco se ve porque el pomo crece (`focusedKnobScale`, 1.4; respeta Reducir movimiento) en vez de agrandar todo el control, para que un slider de ancho completo no se salga de la pantalla (T-026).

## ADRs
### ADR-001 — Core separado de UI
Estado: aceptada. Los tokens y modifiers viven aparte para reutilizarlos sin arrastrar componentes.

### ADR-002 — Modifier de sombra interior (aceptada, T-003)
Los componentes "hundidos" (TextField, Slider, Progress) necesitan un modifier inset en Core en vez de sombras propias.
Decisión: `NeumorphicInset` (ViewModifier) + `View.neumorphicInset(theme:)`. Pinta como fondo del contenido un `RoundedRectangle(theme.cornerRadius)` relleno con `theme.background`, con dos trazos desenfocados y recortados a la forma: oscuro desplazado hacia dentro desde arriba-izquierda, claro desde abajo-derecha. Es el espejo de `NeumorphicSurface`.
Nuevo token `NeumorphicTheme.insetShadowRadius` (por defecto 5), añadido al final del `init` con valor por defecto, sin romper llamadas existentes. El desplazamiento es `insetShadowRadius / 2`.
Enmienda (T-019): el texto anterior describe la versión inicial con `RoundedRectangle` fija; hoy `NeumorphicInset` es genérico sobre la forma (`S: Shape`). `.neumorphicInset(theme:)` sigue usando `RoundedRectangle(theme.cornerRadius)`; `.neumorphicInset(in: shape, theme:)` acepta cualquier forma (`Capsule`, un anillo...). Ningún componente dibuja sombras interiores por su cuenta ni copia el tema para cambiar `cornerRadius`; si necesita otra forma, la pasa aquí. Resuelve los hallazgos de la revisión independiente sobre `NeuroProgress`. Rotura de código fuente aceptada: el tipo `NeumorphicInset` pasó a ser genérico, así que escribirlo sin parámetro de tipo en una anotación ya no compila; `NeumorphicInset()`, `NeumorphicInset(theme:)` y `.neumorphicInset(theme:)` siguen funcionando. Se trata como minor porque ningún consumidor conocido usa el tipo directamente.

### ADR-003 — Tema por Environment (aceptada, T-004)
Evita pasar `theme:` a cada componente en una app; `theme:` explícito queda como override.
Decisión: `EnvironmentValues.neumorphicTheme` (`@Entry`, por defecto `.default`) y `View.neumorphicTheme(_:)` para inyectarlo en un subárbol. `NeumorphicTheme` pasa a ser `Equatable`.
Los componentes cambian el parámetro `theme: NeumorphicTheme = .default` por `theme: NeumorphicTheme? = nil` (compatible a nivel de código fuente). Resolución: tema explícito si lo hay; si no, el del Environment. La propiedad pública `theme` sigue siendo `NeumorphicTheme` no opcional (devuelve el explícito o `.default`) para no romper a quien la lea.
Los modifiers `NeumorphicSurface` y `NeumorphicInset` siguen recibiendo el tema explícito; los componentes les pasan el ya resuelto.
Regla para componentes nuevos: `theme: NeumorphicTheme? = nil` + `@Environment(\.neumorphicTheme)`.
Enmienda (T-020): la convención de la propiedad pública es única para todos los componentes: `private let explicitTheme: NeumorphicTheme?` y `public var theme: NeumorphicTheme { explicitTheme ?? .default }` (no opcional). Dentro de `body` se usa `explicitTheme ?? environmentTheme`. La propiedad `theme` no refleja el tema del Environment; su comentario de documentación lo dice.

### ADR-006 — `NeuroPressable` en Core (aceptada, T-006)
Contexto: `NeuroToggle` y `MyNeuroButton` repetían `@State isPressed`, lectura del Environment, resolución del tema, `Button` + `.plain` y el gesto de pulsación con su `#if !os(tvOS)`.
Decisión: `NeuroPressable<Content>` en `NeumorphicCore`. Recibe `theme: NeumorphicTheme?`, `action` y un `label: (isPressed, theme) -> Content`; el componente decide cómo dibuja cada estado. Vive en Core (no en UI) porque `MyNeuroButton` solo puede depender de Core.
`resolvedTheme` desaparece de los componentes; la regla de resolución queda en `NeuroPressable.resolve(explicit:environment:)` (interna, con tests).
No cambia la API pública de los componentes ni su aspecto. Los componentes nuevos pulsables (Stepper, SegmentedControl, TabBar) usan `NeuroPressable`.

### ADR-005 — Modo oscuro por preset y modificador adaptativo (aceptada, T-005)
Decisión: no hacer los colores del tema "dinámicos". Se añaden dos tokens, `shadowColor` (por defecto `.black`) y `highlightColor` (por defecto `.white`), que `NeumorphicSurface` y `NeumorphicInset` usan en lugar de negro/blanco fijos. Se añade el preset `NeumorphicTheme.dark` (fondo oscuro, luz tenue) y el modificador `View.neumorphicTheme(light:dark:)`, que elige el tema según `colorScheme` e inyecta el resultado en el Environment (ADR-003).
Por qué: mantiene `NeumorphicTheme` como valor simple y `Equatable`, sin depender de UIColor/NSColor, y el modo oscuro es explícito (la app decide). El tema por defecto no cambia: ninguna app existente cambia de aspecto.
Las opacidades de las sombras siguen en los modifiers; el preset oscuro baja la intensidad de la luz con un `highlightColor` semitransparente.

### ADR-004 — Mínimo de plataforma: iOS 17 / macOS 14 / tvOS 17 (aceptada, T-002)
Contexto: el mínimo era 26 sin que ninguna API lo exigiera (T-001: compila hasta iOS 15/macOS 12/tvOS 15).
Decisión: bajar a iOS 17, macOS 14, tvOS 17. Bajar el mínimo no rompe a los consumidores actuales (cambio minor).
Por qué 17 y no menos: da acceso a `@Observable`, `sensoryFeedback`, `onChange` de dos parámetros y mejoras de gestos para los componentes de las fases siguientes, y cubre la mayoría de apps en uso.
visionOS: no se añade por ahora; no hay CI ni necesidad. Reabrir si una app lo pide.
Subir el mínimo en el futuro sí requiere nuevo ADR y versión major.

### ADR-007 — Textos de componentes como `LocalizedStringKey` (aceptada, T-029)
Contexto: `NeuroBadge`, `NeuroSegment` y `titles:` recibían `String` y no se podían localizar por clave; `NeuroTextField` ya usaba `LocalizedStringKey`.
Decisión: todo texto visible que el componente recibe del llamador es `LocalizedStringKey` (propiedad pública e init). Los literales se tratan como claves; un `String` en variable ya no compila y se envuelve con `LocalizedStringKey(str)`.
Por qué no un init genérico `StringProtocol` ahora: se solaparía con los literales y se decide aparte (ver tasks.md).
Compatibilidad: `NeuroBadge` y `NeuroSegmentedControl` no estaban en `v1.0.0`, así que no hay consumidores publicados que rompan.

### ADR-008 — Etiquetas de accesibilidad opcionales, sin valor por defecto (aceptada, T-027)
Contexto: `NeuroSlider` tenía `accessibilityLabel` opcional, `NeuroProgress` usaba "Progress" fijo en inglés y `NeuroSegmentedControl` no tenía etiqueta.
Decisión: los tres reciben `accessibilityLabel: LocalizedStringKey? = nil` antes de `theme`. Sin etiqueta no se inventa ninguna (VoiceOver dice rol y valor). Se aplica solo si existe (`OptionalAccessibilityLabel`), para que una cadena vacía no sobrescriba lo que SwiftUI infiere. El valor de `NeuroProgress` usa `.percent` localizado.
Consecuencia: `NeuroProgress` deja de anunciar "Progress"; quien lo quiera pasa su propia etiqueta. Mencionarlo en las notas de versión.
Descartado: etiqueta por defecto localizada (exige catálogo de cadenas) y parámetro obligatorio (rompe la API).

### ADR-009 — `thickness` para el grosor de barras y pistas (aceptada, T-028)
Contexto: `NeuroProgress` llamaba `thickness` al grosor de su barra o anillo y `NeuroSlider` llamaba `trackHeight` al de su pista: el mismo concepto con dos nombres. `NeuroToggle` y `MyNeuroButton` usan `width`/`height`.
Decisión: el grosor de una barra, pista o anillo se llama `thickness` (`NeuroProgress.thickness`, `NeuroSlider.thickness`); el diámetro del pomo sigue siendo `knobSize`; los botones, que son un rectángulo y no una barra, conservan `width` y `height`.
Compatibilidad: `NeuroSlider` no estaba en `v1.0.0`, así que se renombra sin alias deprecado (mismo criterio que ADR-007). `NeuroToggle` y `MyNeuroButton` no cambian.

## Versionado
SemVer. Añadir API = minor; cambiar o quitar API que aún no estaba en un tag publicado no cuenta como breaking (ADR-007, ADR-009). Subir mínimo de plataforma o quitar `MyNeuroButton` = major.
