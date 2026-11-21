//
// the week, said instead of tapped, driven through the real screen.
//
// What these protect is that typing a sentence never changes the week until
// she takes what was heard, and that a sentence the app cannot read says so
// and leaves her where she was.

import XCTest

final class SaidWeekTests: XCTestCase {
    private var app: XCUIApplication!

    override func setUp() {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launchArguments = ["-uitest-skip-opening", "-uitest-reset", "-uitest-onboarded",
                               "-uitest-noweek", "-uitest-hold-beats"]
        app.launch()
        let offer = app.buttons["build-your-week"]
        XCTAssertTrue(offer.waitForExistence(timeout: 10))
        offer.tap()
        XCTAssertTrue(app.staticTexts["Which days can you keep?"].waitForExistence(timeout: 5))
    }

    /// The days that are on right now, as weekday numbers, read off the circles.
    private var daysOn: [Int] {
        (0..<7).filter { app.buttons["day-\($0)"].isSelected }
    }

    private func say(_ sentence: String) {
        app.buttons["say-your-week"].tap()
        let field = app.textFields["week-sentence"]
        XCTAssertTrue(field.waitForExistence(timeout: 5))
        field.tap()
        // return rather than the button: the keyboard is over the button and
        // the field already answers on submit
        field.typeText(sentence + "\n")
    }

    func testASentenceIsOnlyAnOfferUntilSheTakesIt() {
        let before = daysOn
        say("Tuesdays and Saturdays")

        XCTAssertTrue(app.staticTexts["heard-days"].waitForExistence(timeout: 5),
                      "the sentence was not read back")
        XCTAssertEqual(app.staticTexts["heard-days"].label, "Tuesday and Saturday")
        XCTAssertEqual(daysOn, before, "the circles moved before she accepted anything")

        app.buttons["use-heard-days"].tap()
        XCTAssertEqual(daysOn, [2, 6], "accepting did not fill the circles with what was heard")

        // and the circles are still hers to adjust afterwards
        app.buttons["day-4"].tap()
        XCTAssertEqual(daysOn, [2, 4, 6])
    }

    func testNeverMindLeavesTheWeekAsItWas() {
        let before = daysOn
        say("Tuesdays and Saturdays")
        XCTAssertTrue(app.buttons["drop-heard-days"].waitForExistence(timeout: 5))
        app.buttons["drop-heard-days"].tap()

        XCTAssertFalse(app.buttons["use-heard-days"].exists)
        XCTAssertEqual(daysOn, before)
    }

    func testASentenceWithNoDaysInItSaysSoAndChangesNothing() {
        let before = daysOn
        say("whenever really")

        XCTAssertTrue(app.staticTexts["heard-nothing"].waitForExistence(timeout: 5),
                      "an unreadable sentence got no answer")
        XCTAssertFalse(app.buttons["use-heard-days"].exists, "there was nothing to accept")
        XCTAssertEqual(daysOn, before)
    }
}
