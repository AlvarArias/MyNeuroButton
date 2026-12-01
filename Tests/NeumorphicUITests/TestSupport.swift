import SwiftUI

/// Raw pixel bytes of a rendered view, used to prove that a theme or state really changes the output.
/// The view is padded so its shadows are not clipped by the render bounds.
/// - Parameters:
///   - padding: Space around the view inside the render bounds.
///   - width: Fixed width to render at; `nil` lets the view size itself.
@MainActor
func pixels<V: View>(_ view: V, padding: CGFloat = 30, width: CGFloat? = nil) -> Data? {
    let renderer = ImageRenderer(content: view.padding(padding).frame(width: width))
    renderer.scale = 1
    return renderer.cgImage?.dataProvider?.data as Data?
}
