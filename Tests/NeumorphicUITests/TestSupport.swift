import SwiftUI

/// Raw pixel bytes of a rendered view, used to prove that a theme or state really changes the output.
/// The view is padded so its shadows are not clipped by the render bounds.
@MainActor
func pixels<V: View>(_ view: V) -> Data? {
    let renderer = ImageRenderer(content: view.padding(30))
    renderer.scale = 1
    return renderer.cgImage?.dataProvider?.data as Data?
}
