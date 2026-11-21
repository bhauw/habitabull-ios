//
// her week, said in her own words, and what the screen offers back.
//
// The parser itself is covered by the parity tests in the rules package.
// These are about the step after it: what week is put in front of her, and
// that a sentence the app cannot read changes nothing.

import XCTest
import HabitaBullKit
@testable import HabitaBull

final class SaidWeekTests: XCTestCase {
    private func heard(_ reading: SaidWeek.Reading, file: StaticString = #filePath, line: UInt = #line)
        -> SaidWeek.Heard? {
        guard case .heard(let h) = reading else {
            XCTFail("expected a week to be offered, got \(reading)", file: file, line: line)
            return nil
        }
        return h
    }

    // MARK: - a sentence the app cannot read

    func testASentenceWithNoDaysInItLeavesHerWhereSheWas() {
        for text in ["", "   ", "whenever", "lol", "every day", "weekends"] {
            XCTAssertEqual(SaidWeek.hear(text, current: [1, 3, 5]), .nothing,
                           "\"\(text)\" was taken for a week")
        }
    }

    func testOnlyAMomentOfTheDayIsNotAWeek() {
        // "evenings" is understood by the parser, but nothing here can use
        // it, so it must not be offered back as if it were something heard
        XCTAssertEqual(SaidWeek.hear("mornings", current: [1, 3, 5]), .nothing)
    }

    // MARK: - not overwriting the week she has

    func testSayingTheWeekSheAlreadyHasOffersNothingToAccept() {
        XCTAssertEqual(SaidWeek.hear("Monday, Wednesday and Friday", current: [1, 3, 5]), .same)
        XCTAssertEqual(SaidWeek.hear("Fridays, Mondays and Wednesdays", current: [1, 3, 5]), .same,
                       "the order she says them in is not a different week")
    }

    func testRulingOutADayKeepsTheOtherDaysSheTrainsOn() throws {
        // Tuesday, Thursday and Saturday, and Thursday is bad. The parser on
        // its own would lay down its default Monday, Wednesday, Friday here
        // and throw away the two days she had chosen.
        let h = try XCTUnwrap(heard(SaidWeek.hear("Thursdays are bad", current: [2, 4, 6])))
        XCTAssertFalse(h.days.contains(4))
        XCTAssertTrue(h.days.contains(2) && h.days.contains(6), "her other days were moved: \(h.days)")
        XCTAssertEqual(h.days.count, 3, "she went from three days to \(h.days.count) without asking")
        XCTAssertEqual(h.avoided, [4])
    }

    func testTheWeekSheHasIsNeverTouchedByHearingSomething() {
        // hearing is a question, not an edit: the same current week goes in
        // and a separate answer comes out, so nothing can reach her week
        // until the screen applies it
        let current = [1, 3, 5]
        _ = SaidWeek.hear("Tuesdays and Thursdays", current: current)
        XCTAssertEqual(current, [1, 3, 5])
        XCTAssertEqual(SaidWeek.hear("nonsense", current: current), .nothing)
    }

    // MARK: - what she says is what is offered

    func testTwoNamedDaysAreTwoDaysNotThree() throws {
        let h = try XCTUnwrap(heard(SaidWeek.hear("Mondays and Thursdays", current: [1, 3, 5])))
        XCTAssertEqual(h.days, [1, 4], "a third day she never mentioned was added")
        XCTAssertNil(h.count, "no number was said, so none is claimed")
    }

    func testFreeMostEveningsButNotWednesdayKeepsHowManyDaysSheTrains() throws {
        let h = try XCTUnwrap(heard(SaidWeek.hear("free most evenings, but Wednesdays are bad",
                                                  current: [1, 3, 5])))
        XCTAssertFalse(h.days.contains(3), "the bad day is in the week")
        XCTAssertEqual(h.days.count, 3)
        XCTAssertEqual(h.avoided, [3])
    }

    func testANumberSheSaysBeatsTheNumberSheHas() throws {
        let h = try XCTUnwrap(heard(SaidWeek.hear("twice a week", current: [1, 3, 5])))
        XCTAssertEqual(h.days.count, 2)
        XCTAssertEqual(h.count, 2)
        XCTAssertTrue(Set(h.days).isSubset(of: [1, 3, 5]), "two days a week moved her off her own days: \(h.days)")
    }

    // MARK: - saying it back

    func testTheDaysAreReadBackInOrderTheWayAPersonSaysThem() {
        XCTAssertEqual(SaidWeek.say([5, 1, 3]), "Monday, Wednesday and Friday")
        XCTAssertEqual(SaidWeek.say([2, 4]), "Tuesday and Thursday")
        XCTAssertEqual(SaidWeek.say([0]), "Sunday")
    }

    func testWhatWasHeardBesidesTheDaysIsSaidSoAWrongReadingShowsItself() {
        XCTAssertEqual(SaidWeek.detail(.init(days: [1, 5], avoided: [3], count: 2)),
                       "2 days a week. Leaving out Wednesday.")
        XCTAssertEqual(SaidWeek.detail(.init(days: [1], avoided: [], count: 1)), "1 day a week.")
        XCTAssertNil(SaidWeek.detail(.init(days: [1, 4], avoided: [], count: nil)),
                     "there was nothing to add to the days")
    }
}
