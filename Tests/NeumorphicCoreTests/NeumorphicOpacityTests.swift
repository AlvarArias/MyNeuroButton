import XCTest

@testable import NeumorphicCore

final class NeumorphicOpacityTests: XCTestCase {

    func testSurfaceOpacitiesMatchTheDocumentedValues() {
        XCTAssertEqual(NeumorphicOpacity.surfaceShadow(isPressed: false), 0.3)
        XCTAssertEqual(NeumorphicOpacity.surfaceShadow(isPressed: true), 0.1)
        XCTAssertEqual(NeumorphicOpacity.surfaceHighlight(isPressed: false), 0.8)
        XCTAssertEqual(NeumorphicOpacity.surfaceHighlight(isPressed: true), 0.4)
    }

    func testInsetOpacitiesMatchTheDocumentedValues() {
        XCTAssertEqual(NeumorphicOpacity.insetShadow, 0.3)
        XCTAssertEqual(NeumorphicOpacity.insetHighlight, 0.8)
    }
}
