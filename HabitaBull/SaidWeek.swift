//
// her week, said in her own words.
//
// The parser in the rules package turns "free most evenings, but Wednesdays
// are bad" into days she is free and days she is not. What it hands back is
// availability, not a week, so this is the small piece between it and the
// screen: it decides what week to offer. It never applies anything. The
// screen shows what was heard and she accepts it or does not.

import Foundation
import HabitaBullKit

enum SaidWeek {
    /// What the sentence came to, against the week she has now.
    enum Reading: Equatable {
        /// No day and no number in it, or nothing left to train on once the
        /// bad days were taken out. Her week stays exactly as it was.
        case nothing
        /// It describes the week she already has, so there is nothing to accept.
        case same
        /// A week to offer, and what in her words it came from.
        case heard(Heard)
    }

    struct Heard: Equatable {
        var days: [Int]
        /// Days she called bad, so a wrong reading is visible on the screen
        /// instead of only in the result.
        var avoided: [Int]
        /// Only when she said a number. A number the app made up is not "heard".
        var count: Int?
    }

    static let names = ["Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"]

    static func hear(_ text: String, current: [Int]) -> Reading {
        let said = Schedule.parseAvailability(text)
        // anchors ("evenings") are read and ignored: nothing in the app
        // schedules by time of day yet, and saying we heard it would promise it
        guard !said.days.isEmpty || !said.avoid.isEmpty || said.count != nil else { return .nothing }

        var wanted = said
        let kept = current.filter { !said.avoid.contains($0) }
        if said.days.isEmpty {
            // "not Wednesdays" or "three times a week" names no days, and the
            // parser would then lay down its own default week. She already has
            // days, so they are the ones to start from and only what she ruled
            // out moves
            wanted.days = kept
            wanted.count = said.count ?? max(1, min(7, current.count))
        } else if said.count == nil {
            // "Monday and Thursday" is two days, not two days and a third the
            // parser would add to reach its default of three. But "free most
            // evenings" lists six and means pick from them, so she keeps the
            // number of days she already trains
            let usual = current.isEmpty ? 3 : current.count
            wanted.count = max(1, min(usual, said.days.count))
        }

        let week = Schedule.planWeek(wanted)
        if week.isEmpty { return .nothing }
        if Set(week) == Set(current) { return .same }
        return .heard(Heard(days: week, avoided: said.avoid, count: said.count))
    }

    /// "Monday, Wednesday and Friday", the way she would say it.
    static func say(_ days: [Int]) -> String {
        let words = days.sorted().map { names[$0] }
        switch words.count {
        case 0: return ""
        case 1: return words[0]
        default: return words.dropLast().joined(separator: ", ") + " and " + words[words.count - 1]
        }
    }

    /// What was picked up besides the days, or nil when it was only days.
    static func detail(_ heard: Heard) -> String? {
        var parts: [String] = []
        if let count = heard.count { parts.append("\(count) day\(count == 1 ? "" : "s") a week.") }
        if !heard.avoided.isEmpty { parts.append("Leaving out \(say(heard.avoided)).") }
        return parts.isEmpty ? nil : parts.joined(separator: " ")
    }
}
