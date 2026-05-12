import XCTest
import SpriteKit
@testable import Studio9Intro

final class AnimationSequenceTests: XCTestCase {

    func test_totalDuration_atDefaultScale() {
        XCTAssertEqual(AnimationSequence.totalDuration(scale: 1.0), 3.25, accuracy: 0.01)
    }

    func test_totalDuration_scales_proportionally() {
        let scale = 4.0 / 3.5
        XCTAssertEqual(AnimationSequence.totalDuration(scale: scale), 3.25 * scale, accuracy: 0.01)
    }

    func test_build_returnsNonNilAction() {
        let nodes = AnimationSequence.Nodes(
            circle: SKShapeNode(circleOfRadius: 50),
            nine:   SKLabelNode(text: "9"),
            studio: SKLabelNode(text: "Studio9")
        )
        let action = AnimationSequence.build(nodes: nodes, scale: 1.0)
        XCTAssertNotNil(action)
    }
}
