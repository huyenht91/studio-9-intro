import XCTest
import SpriteKit
@testable import Studio9Intro

final class Studio9IntroSceneTests: XCTestCase {

    var scene: Studio9IntroScene!

    override func setUp() {
        super.setUp()
        scene = Studio9IntroScene {}
        scene.size = CGSize(width: 390, height: 844)
        scene.sceneDidLoad()
    }

    func test_scaleModeIsResizeFill() {
        XCTAssertEqual(scene.scaleMode, .resizeFill)
    }

    func test_backgroundColorIsInk() {
        var r1: CGFloat = 0, g1: CGFloat = 0, b1: CGFloat = 0, a1: CGFloat = 0
        var r2: CGFloat = 0, g2: CGFloat = 0, b2: CGFloat = 0, a2: CGFloat = 0
        scene.backgroundColor.getRed(&r1, green: &g1, blue: &b1, alpha: &a1)
        BrandAssets.inkColor.getRed(&r2, green: &g2, blue: &b2, alpha: &a2)
        XCTAssertEqual(r1, r2, accuracy: 0.001)
        XCTAssertEqual(g1, g2, accuracy: 0.001)
        XCTAssertEqual(b1, b2, accuracy: 0.001)
        XCTAssertEqual(a1, a2, accuracy: 0.001)
    }

    func test_hasCircleNode() {
        XCTAssertNotNil(scene.childNode(withName: "circle"))
    }

    func test_hasNineNode() {
        XCTAssertNotNil(scene.childNode(withName: "nine"))
    }

    func test_hasStudioNode() {
        XCTAssertNotNil(scene.childNode(withName: "studio"))
    }

    func test_circleStartsInvisible() {
        let circle = scene.childNode(withName: "circle")
        XCTAssertEqual(circle?.alpha, 0)
    }

    func test_nineStartsInvisible() {
        let nine = scene.childNode(withName: "nine")
        XCTAssertEqual(nine?.alpha, 0)
    }

    func test_studioStartsInvisible() {
        let studio = scene.childNode(withName: "studio")
        XCTAssertEqual(studio?.alpha, 0)
    }

    func test_customConfiguration_backgroundColor() {
        let yellow = UIColor.yellow
        let custom = Studio9IntroScene(configuration: .init(background: yellow)) {}
        custom.size = CGSize(width: 390, height: 844)
        custom.sceneDidLoad()
        XCTAssertEqual(custom.backgroundColor, yellow)
    }
}
