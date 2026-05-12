import XCTest
import SpriteKit
@testable import Studio9Intro

final class BrandAssetsTests: XCTestCase {

    func test_inkColor() {
        let c = BrandAssets.inkColor
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        c.getRed(&r, green: &g, blue: &b, alpha: &a)
        XCTAssertEqual(r, 26/255, accuracy: 0.01)
        XCTAssertEqual(g, 5/255,  accuracy: 0.01)
        XCTAssertEqual(b, 8/255,  accuracy: 0.01)
        XCTAssertEqual(a, 1.0,    accuracy: 0.01)
    }

    func test_paperColor() {
        let c = BrandAssets.paperColor
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        c.getRed(&r, green: &g, blue: &b, alpha: &a)
        XCTAssertEqual(r, 1.0,     accuracy: 0.01)
        XCTAssertEqual(g, 232/255, accuracy: 0.01)
        XCTAssertEqual(b, 214/255, accuracy: 0.01)
        XCTAssertEqual(a, 1.0,     accuracy: 0.01)
    }

    func test_fontNameMedium() {
        XCTAssertEqual(BrandAssets.FontName.medium, "SpaceGrotesk-Medium")
    }

    func test_fontNameSemiBold() {
        XCTAssertEqual(BrandAssets.FontName.semiBold, "SpaceGrotesk-SemiBold")
    }
}
