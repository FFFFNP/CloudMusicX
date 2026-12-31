import XCTest

@MainActor
final class CloudToneUITests: XCTestCase {
    func testMusic() {
        continueAfterFailure = true
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages","(zh-Hans)","-AppleLocale","zh_CN"]
        app.launch()
        func capture(_ name: String, _ delay: TimeInterval = 1.5) {
            Thread.sleep(forTimeInterval: delay)
            let picture = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
            picture.name = "View-" + name
            picture.lifetime = .keepAlways
            add(picture)
        }
        func point(_ x: Double, _ y: Double) -> XCUICoordinate {
            app.coordinate(withNormalizedOffset: CGVector(dx: x, dy: y))
        }
        func shows(_ label: String) -> Bool {
            app.descendants(matching: .any).matching(NSPredicate(format: "label CONTAINS %@ OR value CONTAINS %@",label,label)).firstMatch.waitForExistence(timeout: 4)
        }
        let settings = app.buttons["设置"].firstMatch
        if settings.waitForExistence(timeout: 8) { settings.tap() }
        else { point(0.90,0.105).tap() }
        XCTAssertTrue(app.navigationBars["设置"].waitForExistence(timeout: 5))
        capture("01-settings",1.0)
        XCTAssertTrue(shows("CloudMusicX"))
    }
}
