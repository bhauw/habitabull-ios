//
// the goal, and the home screen it reframes.
//
// The home screen used to be a date, a day name, two lifts, two buttons and
// seven circles, with the bottom half of the phone empty. These tests are
// about what fills it: the workout with its working weights in one card, then
// one card for how it is going, which is also the way to Progress.
//
// December testing took the rest off it. A tester opens the app to log a
// session or to check progress, so Today keeps one button for each, and the
// goal is set and read on Progress.

import XCTest

final class GoalTests: XCTestCase {
    private var app: XCUIApplication!

    override func setUp() {
        continueAfterFailure = false
        app = XCUIApplication()
        // a phone that has been used: six sessions, a week agreed to, no goal
        app.launchArguments = ["-uitest-skip-opening", "-uitest-reset", "-uitest-onboarded",
                               "-uitest-history", "-uitest-hold-beats"]
        app.launch()
    }

    private func still(_ named: String) {
        let shot = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
        shot.name = named
        shot.lifetime = .keepAlways
        add(shot)
    }

    func testTheDayComesFirstAndThenTheProof() {
        XCTAssertTrue(app.buttons["Start workout"].waitForExistence(timeout: 10))
        still("20-home-the-day-then-the-proof")

        // the plan says what is going on the bar, not just the set shape
        XCTAssertTrue(app.staticTexts["Back Squat"].exists)
        XCTAssertTrue(app.staticTexts.matching(NSPredicate(format: "label CONTAINS 'lb'"))
                        .firstMatch.exists,
                      "the plan has to say the weight: that is the reason to read it")

        // and the evidence under it, as one thing
        XCTAssertTrue(app.buttons["progress-card"].exists,
                      "how it is going belongs under the day, in one card")

        // and nothing else asking to be tapped. each of these has a home
        // elsewhere: the week in the profile, the goal and the days on
        // Progress, a different workout in the menu once she has started
        for gone in ["change-week", "set-a-goal", "goal-row", "last-time",
                     "Quick workout instead"] {
            XCTAssertFalse(app.buttons[gone].exists,
                           "\(gone) is back on Today, which testing found too busy")
        }
    }

    /// Checking progress is one of the two things she opens the app for, so
    /// the card that says how it is going is also the way there.
    func testTheProgressCardOpensProgress() {
        let card = app.buttons["progress-card"]
        XCTAssertTrue(card.waitForExistence(timeout: 10), "no progress card on Today")
        card.tap()
        XCTAssertTrue(app.staticTexts["YOUR RECORD"].waitForExistence(timeout: 10),
                      "the progress card led nowhere")
    }

    func testSettingAGoalPutsItOnTodayAndOnProgress() {
        // set where it is read: Today has no goal button any more
        app.goTo("progress")
        let offer = app.buttons["set-a-goal"]
        XCTAssertTrue(offer.waitForExistence(timeout: 10))
        offer.tap()

        XCTAssertTrue(app.staticTexts["What are you working towards?"].waitForExistence(timeout: 5))
        // nothing to save before a lift is picked
        XCTAssertFalse(app.buttons["goal-save"].exists)

        app.buttons["goal-lift"].tap()
        let search = app.searchFields.firstMatch
        XCTAssertTrue(search.waitForExistence(timeout: 5))
        search.tap()
        search.typeText("Back Squat")
        app.buttons["Back Squat"].firstMatch.tap()

        // picking the lift is the whole picker: a goal has no sets to choose
        XCTAssertFalse(app.staticTexts["Sets"].exists)
        XCTAssertTrue(app.buttons["goal-save"].waitForExistence(timeout: 5))
        still("21-goal-screen")

        // eight weeks is already the standing answer, so saving is one tap
        XCTAssertTrue(app.buttons["goal-weeks-8"].isSelected,
                      "the screen should open on an answer, not on a blank")

        // a number she moved herself, so the rows have to carry her number
        // and not the suggestion. This test used to check only that a goal
        // row existed, which a screen saving the wrong weight, the wrong
        // lift or the wrong date would have passed.
        // Found by a codex audit 2026-11-18.
        app.buttons["Increase Target weight"].tap()
        let chosen = app.staticTexts["Target weight-number"].value as? String ?? ""
        XCTAssertFalse(chosen.isEmpty, "the goal screen never says what weight is being saved")
        app.buttons["goal-save"].tap()

        let row = app.buttons["goal-row"]
        XCTAssertTrue(row.waitForExistence(timeout: 10), "the goal never reached Progress")
        // read now, as a string. Holding the element and reading `.label`
        // after the tab change resolves the query on the screen she has moved
        // to, so the comparison below would be one screen against itself.
        // Found by a codex audit 2026-11-18.
        let onRecord = row.label
        // eight weeks out is 56 days, which the row says in weeks
        XCTAssertTrue(onRecord.contains("Back Squat at \(chosen) pounds"),
                      "the goal row says \(onRecord), and she asked for \(chosen) lb of squat")
        XCTAssertTrue(onRecord.contains("8 weeks left"),
                      "the goal row says \(onRecord), and she gave it eight weeks")
        still("23-progress-with-a-goal")

        // and the same goal, at a glance, in the card on Today
        app.goTo("today")
        let card = app.buttons["progress-card"]
        XCTAssertTrue(card.waitForExistence(timeout: 10))
        let onToday = card.label
        XCTAssertTrue(onToday.contains("Back Squat at \(chosen) pounds"),
                      "Today's card says \(onToday), and she asked for \(chosen) lb of squat")
        // the same percentage on both screens, or they are two goals
        let share = onRecord.components(separatedBy: " percent").first?
            .components(separatedBy: " ").last ?? "?"
        XCTAssertTrue(onToday.contains("\(share) percent"),
                      "Progress says \(share) percent and Today says \(onToday)")
        still("22-home-with-a-goal")
    }

    /// The seven circles say which days she trained, which are coming and
    /// which is today. The spoken strip said only how many, so the one
    /// distinction it exists to make could be seen and not heard.
    /// Found by a codex audit 2026-11-18.
    func testTheWeekStripSaysWhichDaysAndNotJustHowMany() {
        // the strip lives in the progress card now, and the card is read out
        // as one button, so what it says is the card's label
        let strip = app.buttons["progress-card"]
        XCTAssertTrue(strip.waitForExistence(timeout: 10), "no week strip on the home screen")
        let said = strip.label

        // the seed logs 2, 4, 7, 9, 11 and 14 days ago, and the strip is one
        // Sunday-to-Saturday week, so which of those it can show moves with
        // the day the test runs on. Worked out here rather than hardcoded.
        let names = ["Sunday", "Monday", "Tuesday", "Wednesday",
                     "Thursday", "Friday", "Saturday"]
        var cal = Calendar(identifier: .gregorian)
        cal.timeZone = .current
        let weekday = cal.component(.weekday, from: Date()) - 1   // 0 = Sunday
        for back in [2, 4, 7, 9, 11, 14] where back <= weekday {
            XCTAssertTrue(said.contains(names[weekday - back]),
                          "the strip says \"\(said)\" and never names "
                          + "\(names[weekday - back]), which she trained on")
        }
        XCTAssertTrue(said.contains("Today is \(names[weekday])"),
                      "the strip says \"\(said)\" and never says which circle is today")
    }

    func testAGoalCanBeTakenBackOff() {
        app.goTo("progress")
        XCTAssertTrue(app.buttons["set-a-goal"].waitForExistence(timeout: 10))
        app.buttons["set-a-goal"].tap()
        app.buttons["goal-lift"].tap()
        let search = app.searchFields.firstMatch
        XCTAssertTrue(search.waitForExistence(timeout: 5))
        search.tap()
        search.typeText("Deadlift")
        app.buttons["Deadlift"].firstMatch.tap()
        app.buttons["goal-save"].tap()
        XCTAssertTrue(app.buttons["goal-row"].waitForExistence(timeout: 10))

        app.buttons["goal-row"].tap()
        XCTAssertTrue(app.buttons["goal-remove"].waitForExistence(timeout: 5))
        app.buttons["goal-remove"].tap()

        XCTAssertTrue(app.buttons["set-a-goal"].waitForExistence(timeout: 10),
                      "removing the goal should put the offer back")
    }
}
