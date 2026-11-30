import SwiftUI

extension LocalizedStringKey {
    /// The raw localization key. `LocalizedStringKey` is not `Equatable`, so tests read it by reflection.
    var key: String? {
        Mirror(reflecting: self).children.first { $0.label == "key" }?.value as? String
    }
}
