import XCTest

@testable import NeumorphicUI

final class NeuroMetricsTests: XCTestCase {

    func testShadowCapsMatchTheValuesComponentsUsedBeforeTheyWereNamed() {
        XCTAssertEqual(NeuroMetrics.badgeShadowCap, 4)
        XCTAssertEqual(NeuroMetrics.knobShadowCap, 5)
        XCTAssertEqual(NeuroMetrics.pillShadowCap, 5)
    }

    func testSegmentAndDividerMetrics() {
        XCTAssertEqual(NeuroMetrics.segmentContentSpacing, 6)
        XCTAssertEqual(NeuroMetrics.segmentTrackPadding, 4)
        XCTAssertEqual(NeuroMetrics.pressedSegmentOpacity, 0.6)
        XCTAssertEqual(NeuroMetrics.dividerShadowOpacity, 0.25)
        XCTAssertEqual(NeuroMetrics.dividerHighlightOpacity, 0.8)
    }
}
