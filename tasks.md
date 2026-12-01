# tasks.md

Una tarea = una rama `feat/T-xxx-nombre`. Estado: [ ] pendiente, [~] en curso, [x] hecho.

## Fase 0 — Estructura de agente
- [x] F0-1 SPEC, ARCHITECTURE, tasks, AGENTS (`chore/F0-1-project-docs`)
- [x] F0-2 Ampliar CLAUDE.md (workflow y reglas duras) (PR #5)
- [x] F0-3 `.claude/agents/` y `docs/reviews/` (PR #6)
- [x] F0-4 Linter/formatter y `.githooks` (PR #7; el lint solo avisa: quedan diffs de formato en NeuroToggle, MyNeuroButton y NeumorphicSurface)
- [x] F0-5 CI iOS/tvOS (ya resuelto upstream en `e1625ca`)

## Fases de producto
- [x] T-001 Revisar APIs de iOS 26 usadas (`feat/T-001-platform-api-audit`)
  - Resultado: ninguna API exclusiva de 26. Se usa `Button`, `onLongPressGesture`, `foregroundStyle`, `scaleEffect`, `shadow`, `Color(red:)`.
  - Verificado compilando `MyNeuroUI-Package` para iOS Simulator, tvOS Simulator y macOS con mínimos iOS 15/macOS 12/tvOS 15, 16/13/16 y 17/14/17: los tres compilan.
  - Para T-004: `@Entry` requiere Xcode 16+ pero hace back-deploy.
- [x] T-002 Decidir mínimo de plataforma (y visionOS) + ADR-004 (`feat/T-002-platform-minimum`): iOS 17 / macOS 14 / tvOS 17, visionOS no por ahora
  - Compilación verificada (2026-11-27, Xcode 26.4, rama `fix/review-T-011`): `xcodebuild -scheme MyNeuroUI-Package` con destino iPhone 15 Pro (iOS 17.4) termina con `BUILD SUCCEEDED` (`-target arm64-apple-ios17.0-simulator`, SDK 26.4). Solo compilación: no se ha ejecutado la app en un runtime de iOS 17.4.
- [x] T-003 `NeumorphicInset` en Core + tests + ADR-002 (`feat/T-003-neumorphic-inset`)
  - Prueba manual del propietario (2026-11-27, app `NeuroPlayground,` con `InsetView`, paquete local en `fix/review-T-011`, simulador iPhone 17 Pro, iOS 26.4): todo OK. `.neumorphicInset()` en rectángulo redondeado y `Capsule`, dentro de `ScrollView` y de `List`: la sombra interior no se recorta, ni en reposo ni al entrar y salir de pantalla; también en modo oscuro.
- [x] T-004 Tema por `Environment` + ADR-003 (`feat/T-004-theme-environment`)
- [x] T-005 Modo oscuro en `NeumorphicTheme` (`feat/T-005-dark-mode`)
- [x] T-006 Extraer `NeuroPressable` (`feat/T-006-neuro-pressable`)
- [x] T-007 `NeuroCard` (`feat/T-007-neuro-card`)
- [x] T-008 `NeuroBadge` / `NeuroDivider` (`feat/T-008-badge-divider`)
  - Prueba manual del propietario de T-007 y T-008 (2026-11-27, app `NeuroPlayground,` con `CardView`, paquete local en `fix/review-T-011`, simulador iPhone 17 Pro, iOS 26.4): todo OK con contenido real y Dynamic Type grande. Tarjeta con texto largo, badges con icono y color, badge con texto muy largo, divisor horizontal y vertical, tarjeta anidada, sombras al hacer scroll y modo oscuro.
- [x] T-009 `NeuroProgress` (`feat/T-009-neuro-progress`)
  - Prueba manual del propietario (2026-11-27, app `NeuroPlayground,` con `ProgressView2`, paquete local en `fix/review-T-011`, simulador iPhone 17 Pro, iOS 26.4): todo OK. Valores 0, 1 y fuera de rango (-0.3 y 1.7) en barra y anillo, surco del anillo, anillo fino (4) y grueso (30), y modo oscuro con `.neumorphicTheme()`.
- [x] T-010 `NeuroSlider` (`feat/T-010-neuro-slider` + `fix/review-T-010`; arrastre solo verificado por lógica pura, no con dedo real; tvOS solo compila)
  - Prueba manual del propietario (2026-11-27, app `NeuroPlayground,` con el paquete local en `fix/review-T-011`, simulador iPhone 17 Pro, iOS 26.4):
    - Arrastre con paso: OK. "Paso 0.1" marcó 0,6 y "Rango 20…80" con paso 5 marcó 65, sin ruido de coma flotante.
    - Accesibilidad en Accessibility Inspector: OK. Etiqueta "Volumen", valor "61 %", rasgo Adjustable y acciones Increment/Decrement. Increment y Decrement funcionan y cambian el valor.
    - Sin probar todavía: arrastre desde cualquier punto de la pista, límites, dentro de `ScrollView`, derecha a izquierda, VoiceOver real en iPhone (T-032) y mando de tvOS.
- [x] T-011 `NeuroSegmentedControl` (`feat/T-011-segmented-control`; toque y animación de la píldora solo verificados por lógica y render, sin revisión independiente todavía)
  - Prueba manual del propietario (2026-11-27, app `NeuroPlayground,` con `SegmentView`, paquete local en `fix/review-T-011`, simulador iPhone 17 Pro, iOS 26.4): todo OK. Píldora deslizante, área de toque completa, títulos largos, 6 segmentos, solo iconos, "Reducir movimiento" y VoiceOver (Accessibility Inspector).
    - Sin probar todavía: Dynamic Type con tamaños de texto grandes (T-031) y VoiceOver real en iPhone (T-032).
- [x] T-012 `NeuroTextField` (`feat/T-012-neuro-textfield`; foco, estado de error, `NeumorphicInset`, textos como `LocalizedStringKey` por D4; foco y teclado solo verificados por compilación y render, sin revisión independiente todavía)
  - Prueba manual del propietario (2026-11-27, app `NeuroPlayground,` con `TextFieldView`, paquete local en `feat/T-012-neuro-textfield`, simulador iPhone 17 Pro y Apple TV): todo OK. Anillo de foco y teclado, error en rojo con mensaje, `isSecure`, `.keyboardType(.emailAddress)` desde fuera, modo oscuro, Dynamic Type grande, derecha a izquierda, "Reducir movimiento", VoiceOver (Accessibility Inspector), recorte dentro de `ScrollView`/`List` y foco con teclado del sistema en tvOS.
- [ ] T-013 `NeuroStepper` / `NeuroTabBar`
- [ ] T-014 Accesibilidad transversal
  - Avance (2026-11-30): hecho `reduceMotion` en toda la librería (T-023, T-038, T-039) y textos localizables (T-029). Hecho en `feat/T-014-a11y-labels` (revisión independiente hecha el 2026-12-01 y hallazgos corregidos; prueba manual del propietario OK el 2026-12-01 en el simulador: Dynamic Type grande, etiquetas en el Accessibility Inspector y no regresión; ADR-008): T-027 y T-031. Pendiente: VoiceOver en dispositivo (T-032); comprobar ahí que el segmented sin etiqueta no añade una parada muda y anotar el cambio de "Progress" en las notas de versión. Fuera de alcance: el valor de `NeuroProgress` se formatea con `Locale.current`, no con `\.locale` del Environment.
- [x] T-015 Prueba en ScrollView/List (recorte de sombras) (`feat/T-015-scroll-shadows`, PR #26)
  - Antes: `NeumorphicInset` ya probado dentro de `ScrollView` y `List` sin recorte (ver T-003), y `NeuroCard`/`NeuroBadge`/`NeuroDivider` en `ScrollView` (ver T-008).
  - Primera prueba del propietario (2026-12-01, app `NeuroPlayground,` con `ClipView`, simulador) encontró 2 problemas **de la vista de prueba, no de la librería**: con `.clipped()` el contenido se dibujaba fuera de la caja, tapaba el selector y no se podía volver a `ScrollView` ni `List`. Corregido en `ClipView` (altura fija de 440 pt y `.clipped()` aplicado después).
  - Segunda prueba del propietario (2026-12-01, mismo montaje, simulador): OK. `NeuroToggle`, `MyNeuroButton` y `NeuroSlider` dentro de `ScrollView`, `List` y `.clipped()`, con y sin margen de 24 pt, y volver de `.clipped()` al resto de contenedores. Sin más detalle anotado.
  - Añadido el aviso de recorte de sombras a la documentación de `NeuroToggle` y `MyNeuroButton` (ya lo tenían `NeuroSlider`, `NeuroCard` y `NeuroBadge`). Sin cambio de comportamiento.
- [ ] T-016 README con galería + release
- [ ] T-017 Aplicar `swift format` a NeuroToggle, MyNeuroButton y NeumorphicSurface y pasar el lint a `--strict` en el hook (viene de F0-4)
- [x] T-018 Sincronizar la sección "Public API" de CLAUDE.md con la API de las Fases 1 a 3 (incluye `NeuroCard`, `NeuroBadge`, `NeuroDivider`, `NeuroProgress` y `NeuroPressable`: CLAUDE.md aún dice que cada componente repite el gesto de pulsación y la receta "Adding a new component" no lo menciona) Hecho en `feat/T-018-claude-md-api`: CLAUDE.md describe `NeumorphicInset`, tema por Environment, `.dark`, tokens nuevos, `NeuroPressable` y los 8 componentes de `NeumorphicUI`; árbol, receta "Adding a new component" y patrones actualizados.

## Hallazgos fuera de alcance
(añadir aquí líneas en vez de arreglarlas en otra tarea)
- [x] README decía Xcode 16+ y Swift 6.0 pero `swift-tools-version: 6.2` exige Xcode 26 y Swift 6.2: README corregido (`fix/readme-xcode-version`).
- CLAUDE.md "Public API" sigue describiendo el tema antiguo: sincronizar con `NeumorphicInset`, `neumorphicTheme` (Environment), `.dark` y los tokens nuevos (T-018, hallado al cerrar la Fase 1).
- `NeuroProgress` usa textos de accesibilidad fijos en inglés ("Progress", "N percent"): localizarlos y permitir `accessibilityLabel` propio (hallado en T-009; encaja con T-014).

## Hallazgos de la revisión independiente de T-007 a T-009 (pendientes de decisión)
Corregidos en `fix/review-T-007-T-009`: casos límite de `NeuroProgress` (grosor < 4, 0 o negativo; anillo más grueso que su marco), icono del badge oculto a VoiceOver, documentación `///` de los inits públicos y aviso de recorte de sombras.
- [x] T-019 (`feat/T-019-inset-shape`) `NeumorphicInset` pasó a ser genérico sobre la forma (`.neumorphicInset(in:theme:)`); `NeuroProgress` usa `Capsule` y `RingShape` y ya no dibuja sombras a mano ni copia el tema para cambiar `cornerRadius`. Ver ADR-002.
- [x] T-020 (`feat/T-020-theme-property`) Todos los componentes comparten la convención de ADR-003: `public var theme: NeumorphicTheme` no opcional (explícito o `.default`). Ver ADR-003.
- [ ] T-021 **Decidir** si se hace público un único helper de resolución de tema en Core (hoy `theme ?? environmentTheme` se repite en 4 componentes; `NeuroPressable.resolve` es interno).
- [x] T-022 (`feat/T-022-named-constants`) **Decidido (2026-12-01): camino B, constantes internas con nombre, sin tokens públicos.** UI: `NeuroMetrics` (topes de sombra de badge/pomo/píldora, espaciado y relleno del segmented, opacidad del segmento pulsado, opacidades del divider) en `NeumorphicTheme+Relief.swift`. Core: `NeumorphicOpacity` (opacidades de `NeumorphicSurface` y `NeumorphicInset`). Sin cambio de apariencia ni de API; los tests de píxeles existentes siguen pasando. Revisión independiente hecha el 2026-12-01 (sin defectos; docs corregidas). Si alguien pide personalizarlas, pasar a tokens de `NeumorphicTheme` con ADR. Quedan sueltos a propósito: la opacidad 0.7 de la etiqueta de `NeuroTextField` y su espaciado 6, que no estaban en la lista.
- [x] T-023 (`feat/T-023-reduce-motion`) `NeuroProgress`, `NeuroToggle` y `NeuroSlider` leen `accessibilityReduceMotion` y no animan si está activo, con el ayudante interno `NeumorphicTheme.animation(reduceMotion:)`. Fuera de alcance a propósito: la animación de pulsación de `NeuroPressable` (Core) sigue usando `withAnimation` sin mirar `reduceMotion` (ver T-038), y `NeuroSegmentedControl`, `NeuroTextField` y `KnobFocusScale` ya respetaban `reduceMotion` con su propio código (ver T-039).
  - Prueba manual del propietario (2026-11-30, app `NeuroPlayground,`, paquete local en `feat/T-023-reduce-motion`, simulador): todo OK. Con "Reducir movimiento" activo, `NeuroToggle`, `NeuroSlider` y `NeuroProgress` cambian sin animar.
- [x] T-038 (`feat/T-038-pressable-reduce-motion`) `NeuroPressable` (Core) ya no anima la pulsación con "Reducir movimiento" activo: escala y sombras cambian al instante (opción A; se descartó dejar las sombras como fundido, que obligaba a tocar `NeumorphicSurface`). La condición está en `NeuroPressable.pressAnimation(theme:reduceMotion:)`, que repite la de `NeumorphicTheme.animation(reduceMotion:)` de UI porque Core no ve ese helper (y `FocusScale` la repite también): unificarlo exigiría moverlo a Core.
  - Prueba manual del propietario (2026-11-30, app `NeuroPlayground,`, paquete local en `feat/T-038-pressable-reduce-motion`, simulador): todo OK. Con "Reducir movimiento" activo, `NeuroToggle` y `NeuroSegmentedControl` cambian escala y sombra al instante al pulsar y soltar; sin la opción animan como antes.
- [x] T-039 (`feat/T-039-motion-helper`) Migrados `NeuroSegmentedControl`, `NeuroTextField` (se quita su `animation(for:)` privado) y `KnobFocusScale` (ahora recibe el tema en vez de la duración) al helper; compilado también para tvOS con `xcodebuild`. Sin cambio de comportamiento.
- [x] T-024 (`feat/T-024-test-support`) Helper `pixels` movido a `Tests/NeumorphicUITests/TestSupport.swift`: sale de 6 archivos (Card, Badge, Progress, Slider, Segmented, Toggle). Quedaban aparte a propósito (`NeuroTextFieldTests` ya se unificó en T-037): `NeuroTextFieldTests` (además fija `frame(width: 260)`), `NeumorphicCoreTests` (relleno 20) y `MyNeuroButtonTests` (una sola copia en su target, sin repetición que quitar).
- [x] T-037 (`feat/T-037-pixels-helper`) `pixels(_:padding:width:)` parametrizado en `TestSupport.swift`; `NeuroTextFieldTests` deja su copia y usa `width: 260`. **Recortada a propósito:** `NeumorphicCoreTests` y `MyNeuroButtonTests` están en otros targets de test y no ven ese archivo; compartirlo exigiría un target de soporte en `Package.swift`, desproporcionado para un helper de 4 líneas, así que conservan su copia. Revisión independiente hecha el 2026-12-01 (sin defectos).
- [x] T-025 Docs: añadir los 5 componentes nuevos (incluido `NeuroSlider`) al árbol y a "Public API" de CLAUDE.md, (incluido en T-018); el ADR-002 ya cubre la técnica del anillo y `cappingShadow(at:)` está descrito en "Piezas clave". Incluido en T-018.
- `NeuroProgress` debería formatear su valor de accesibilidad con `.percent` como hace `NeuroSlider` (localizado) en vez de "N percent" fijo (hallado en T-010; parte de T-014).

## Hallazgos de la revisión independiente de T-019, T-020 y T-010
Corregidos en `fix/review-T-010`: el arrastre ignoraba `layoutDirection` (en derecha-a-izquierda el pomo saltaba al lado contrario), ruido de coma flotante en `snapped` (0.30000000000000004 con paso 0.1), el pomo podía quedarse hundido si SwiftUI cancelaba el gesto (ahora `@GestureState`), `step!` sin desempaquetar de forma segura, test vacío del binding eliminado, aviso de scroll/sombras en la documentación y comentario de `theme` unificado en `NeuroToggle` y `MyNeuroButton`.
- [x] T-026 (`feat/T-026-slider-tvos-focus`) tvOS: `NeuroSlider` es `focusable()` pero no mostraba foco. Ahora el pomo crece (`focusedKnobScale` = 1.4, `@Environment(\.isFocused)` en un modificador privado solo tvOS, respeta Reducir movimiento). Compila para tvOS 17.4 e iOS 17.4. Prueba manual del propietario en el simulador de Apple TV (2026-11-27): OK. El pomo se agranda con el foco, y la prueba con el mando (izquierda/derecha), Reducir movimiento y los extremos salió bien.
- [x] T-027 (**decidido 2026-12-01: parámetro opcional `accessibilityLabel: LocalizedStringKey? = nil`, sin etiqueta por defecto**; `NeuroProgress` y `NeuroSegmentedControl` lo reciben, el valor de `NeuroProgress` pasa a `.percent` localizado) `NeuroSlider` y `NeuroSegmentedControl` sin `accessibilityLabel` de grupo; el slider sin etiqueta por defecto: VoiceOver solo dice "ajustable, 50 %". `NeuroProgress` sí tiene "Progress". Decidir una política común (T-014).
- [x] T-028 (`feat/T-028-thickness-naming`, ADR-009) **Decidido (2026-12-01): unificar.** `NeuroSlider.trackHeight` pasa a `thickness`, como `NeuroProgress`; `knobSize` y los `width`/`height` de `NeuroToggle` y `MyNeuroButton` no cambian. Sin alias deprecado: `NeuroSlider` no estaba en `v1.0.0`. Cambio de API de un componente no publicado: mencionarlo en las notas de la release (T-016).
- [x] T-029 (`feat/T-029-localized-keys`) **Decidido: sí, localizar por clave (2026-11-26).** Hecho: `NeuroBadge`, `NeuroSegment` y `titles:` de `NeuroSegmentedControl` reciben `LocalizedStringKey` (cambio de API: un `[String]` en variable ya no compila; usar literales o `[LocalizedStringKey]`).
- [ ] T-036 Valorar un init genérico `init<S: StringProtocol>(_ text: S, …)` en `NeuroBadge`/`NeuroSegment` para textos de runtime, como `Text` (surgió en la revisión de T-029; ver ADR-007).
- [ ] T-030 Tests que faltan: ruta arrastre → binding (no testeable sin un gesto real; valorar una prueba de interfaz) y comportamiento del slider dentro de `ScrollView`/`List` (junto a T-015).

## Hallazgos de la revisión independiente de T-011
Corregidos en `fix/review-T-011`: con valores de segmento repetidos el control se rompía (un segmento no se dibujaba y aparecía una píldora sin etiqueta; ahora se identifican por posición y solo se resalta el primero), el área pulsable de un segmento no seleccionado era solo el texto (añadido `contentShape`), `reduceMotion` ignorado, `segmentHeight` ausente del init `titles:`, y documentación (sombras, selección sin coincidencia, duplicados).
- [x] T-031 (`minimumScaleFactor(0.7)` en los títulos) Dynamic Type en `NeuroSegmentedControl`: `lineLimit(1)` recorta títulos con tamaños grandes; valorar `minimumScaleFactor` o disposición vertical (parte de T-014).
- [ ] T-032 Verificar en un dispositivo que VoiceOver anuncia "seleccionado" en el segmento activo (el rasgo está sobre un `Button`).
- [x] T-035 (`fix/tvos-focus-indicator`) tvOS: `NeuroToggle` y `MyNeuroButton` no mostraban foco (probado por el propietario en el simulador: «no se ve ningún foco»). `NeuroPressable` agranda el control un 10 % mientras tiene foco y quita el borde blanco del sistema (estilo de botón propio en tvOS: `focusEffectDisabled` solo no bastaba), que era grande y no seguía la forma del botón (visto por el propietario en el simulador; el Canvas de Xcode no muestra el foco). Fusionado en el PR #11. Prueba manual del propietario en el simulador de tvOS (2026-11-27): OK. `NeuroSlider` sigue pendiente (T-026).
- [x] T-033 (`feat/T-033-segmented-tests`) Tests de `NeuroSegmentedControl`: opacidad del segmento pulsado (0,6 si no está seleccionado) y cambio de selección con un binding con estado. Para poder probar la opacidad se extrajo `contentOpacity(isPressed:isSelected:)` (sin cambio de comportamiento).

## Decisiones del propietario (2026-11-26)
- D1 Mínimo iOS 17 / macOS 14 / tvOS 17: se mantiene (ADR-004). D2 visionOS queda fuera por ahora. D3 `NeuroPressable` se queda en `NeumorphicCore` (ADR-006). D4 Localización por `LocalizedStringKey` (T-029).
- Flujo: nada se fusiona en `main` sin PR; el propietario prueba y comenta cada PR. Cadena T-001..T-011 en el PR #4; `chore/F0-2..F0-4` en los PR #5, #6 y #7.

## Tareas nuevas
- [ ] T-034 Halo alrededor del icono de `NeuroToggle` (la sombra se aplica a toda la cara del botón, icono incluido; ya venía así antes de la Fase 1). **Primero lo prueba y lo valora el propietario**; solo se arregla si le molesta.
- [x] T-040 (`docs/T-040-divider-exception`) **Decidido (2026-11-30): opción 1, excepción documentada.** `NeuroDivider` dibuja dos tiras de 1 pt con los colores de sombra del tema (opacidades 0.25/0.8) sin pasar por `neumorphicSurface` ni `neumorphicInset`; no es una superficie y no tiene desenfoque, desplazamiento ni escala. Pasarlo por `NeumorphicInset` con una cápsula de 2 pt dejaría que las sombras de radio 5 se coman la línea y cambiaría un aspecto ya probado. Documentado en `CLAUDE.md`. Sus opacidades siguen sueltas: las cubre T-022.
