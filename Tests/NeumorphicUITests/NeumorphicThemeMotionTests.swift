import NeumorphicCore
import SwiftUI
import XCTest

@testable import NeumorphicUI

@MainActor
final class NeumorphicThemeMotionTests: XCTestCase {

    func testAnimationIsNilWhenReduceMotionIsOn() {
        XCTAssertNil(NeumorphicTheme.default.animation(reduceMotion: true))
    }

    func testAnimationUsesTheThemeDurationWhenReduceMotionIsOff() {
        let theme = NeumorphicTheme(animationDuration: 0.4)
        XCTAssertEqual(theme.animation(reduceMotion: false), .easeInOut(duration: 0.4))
    }
}
