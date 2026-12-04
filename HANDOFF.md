# HANDOFF: finish the HabitaBull MoLab final

Written 2026-12-03 by Lucy's Claude for Braxton's Claude. Read this whole file, then `README.md` (222 lines, the design reasoning for every screen), before touching code.

## who and what

- **Lucy** (wl3512-lab) owns this app. It is her final for NYU MoLab, Mobile App Development Lab (IMNY-UT 220, the `molab-itp/content-2026-ima` class, taught by Thompson). The final is 40% of the grade. She also plans to ship it on the App Store later, so don't cut corners that only work for the demo.
- **HabitaBull** is a lifting log for iPhone, built for the gym floor: log one set at a time with one thumb, and the rest timer keeps counting on the Lock Screen and Dynamic Island (Live Activity). Everything is saved on the phone (JSON + Codable), with no account and no signal needed. It is the native SwiftUI version of her web app, [habitabull.vercel.app](https://habitabull.vercel.app) (repo `wl3512-lab/habitabull-lifting`, local at `~/Desktop/habitabull`). The web app is "v1": a reference, not a spec. Her Swift decisions override it.
- **Claude writes the code; Lucy learns it.** She does not want to type Swift, but she has to explain everything she demos on Dec 11. So: change things in small slices, and after each slice explain in plain words what changed and why (key lines, the idea), with a one-line check question she can answer. The AI credit already in README says Claude wrote the code. Keep it true.
- Lucy has ADHD/autism. Keep screens clean: few buttons, small ones, nothing redundant. Don't port v1 clutter back in. Short, casual messages to her.

## deadlines

| when | what |
| --- | --- |
| **Thu Dec 4** | due: working build, docs, test notes (someone other than Lucy tested it) |
| Fri Dec 11 | present in class |

The plan she committed to (in `molab-2026-ima-wl3512-lab/Week10/README.md`): no new features after Dec 1, only fixes from testing. The home screen change below is a fix that came from testing, so it's in scope. Don't add anything else.

## where it came from (2023 research, settled, don't relitigate)

HabitaBull started as Lucy's NYU IMA UX Studio project in **Fall 2023**. Problem: about 90% of people quit fitness goals within three months, and gym apps don't help with goal setting or habit building. Core thesis: **habit infrastructure is the product.** Retention is the problem, not workout programming.

Research: a competitive audit of 6 fitness apps; a cross-industry study of sobriety apps (I Am Sober's CBT motivation loops); 6 Atomic Habits principles turned into features (identify, schedule, flex, set a goal, repeat, reward); and **6 in-person interviews in Vancouver** across three cohorts (formerly used / currently active / never used an app). Three archetypes came out of it: the Competitor (beating people), the Organizer (structure and tracking), and the Self-Disciplinarian (personal standards). All three hit the same friction.

- **Wanted:** simple interfaces usable mid-workout · progress visible over time, not just today · a community/accountability layer · workouts that adapt to level and equipment
- **Pushed them out:** logging too slow mid-set · generic routines · no beginner guidance on form, pacing, rest · ads, paywalls, unrelated features
- **Settled findings:** (1) **log first, goals later**: the 2023 prototype opened on goal-setting and tested badly, which is why onboarding doesn't ask for a week; (2) logging must survive mid-set, a few seconds with one thumb; (3) progress over time; (4) adapts to level/equipment; (5) community needs accounts, not in v1; (6) no ads, paywalls or generic routines
- **2023 design:** six "How might we" questions, two user flows (custom routine; auto-generate from equipment + muscles + time), lo-fi screens (account setup, routine builder, auto-generate, streak calendar + photo album, leaderboard, exercise tutorial)
- **Mascot:** a grinning grey bull, strong, a bit stubborn, on your side. He does real UX work (skipping feels like letting him down); he's not decoration. Tagline: *Unleash Your Inner Bull, Your Habit-Building Fitness Partner.*
- **Tone:** encouraging, not a cheerleader. Short, second person. Never streak-shaming, guilt, "crush it", "beast mode", "no excuses", stacked exclamation marks. Rest days read as absence, not failure.
- **Anti-references:** neon-on-black fitness SaaS, Nike Training Club / Strava polish with no personality, light-mode telehealth, Duolingo-style guilt gamification.
- **Principles:** the habit loop outranks every feature; usable fully offline with zero AI; deterministic rules pick every number (a language model never chooses sets, reps or load); speed is a design value, and logging is the product.

This fits the Dec 2026 tester: he wants to open the app and log or check progress, which is findings 1–3.

### background files

- **In this repo, `docs/background/`** (public, names removed): `PRODUCT.md` (the brief above in full), `DESIGN.md` (the web design system: colours, type, components, do's/don'ts), `DESIGN-2023-light-teal.md` (the original 2023 look), `SWIFT-READINESS.md` (the native port plan), a competitive analysis, a return-journey spec review, a visual hierarchy audit, `ux-tests/` (Sept 2026 web retest, longitudinal test, audit), and `brand/` (brand guide, tokens, mark, app icon, mascot system).
- **Private zip from Lucy, `habitabull-private-for-braxton.zip`** (do NOT commit any of it; it names real interviewees and has her email): the 2023 research deck (`gym app.pdf`, 40 pages), the recruiter deck (`HabitaBull_Lifting_Deck.pdf`), the 2023 lo-fi and final screens and demo video, the 2026 web redesign screens, the brand folder, and the two trailer mp4s.
- **In the app already:** mascot PNGs (`mascot`, `-cheer`, `-confused`, `-rest`, `-show`, `tab-bull`), the app icon, and the Barlow fonts (OFL, `licenses/`).
- The web app for reference: [habitabull.vercel.app](https://habitabull.vercel.app), repo `wl3512-lab/habitabull-lifting`. Her portfolio case study: lucyliu.xyz/habitabull.html.

## where things are

- **This repo:** `wl3512-lab/habitabull-ios` (public). On Lucy's Mac: `~/Desktop/Portfolio Documentation/2026/Fall 2026 - NYU/molab/habitabull-ios`
- **Branch:** all real work is on `feat/workout-loop` (54 commits ahead of `main`, all pushed, tree clean, last commit 2026-11-21). `main` still shows an old rest-timer build. Other branches (`feat/animated-launch`, `slice/availability`, `slice/per-set-counts`) are already merged into `feat/workout-loop`.
- **Class repo:** `wl3512-lab/molab-2026-ima-wl3512-lab`, local at `.../molab/molab-2026-ima-wl3512-lab`. One `WeekNN/` folder per week. Last entry is `Week10` (proposal, Nov 12).
- **Class wiki:** `https://github.com/molab-itp/content-2026-ima/wiki/05‐Lucy` (note the `‐` is U+2010). Each week gets a "Week NN" section: resource, progress, hours, project link, issues. Voice: short, lowercase, informal, hand-written, and it says Claude helped write and explain the code.
- **Trailer:** `.../molab/habitabull-trailer/` already has `habitabull-trailer-16x9.mp4` and `-4x5.mp4` for the presentation.
- **Flow board (FigJam):** `swVhy5MqOqjtYe914keqcM`. Has the user flow, the sticky-note build plan and a build log. Update the build log when something lands.
- **Device:** her iPhone 15 (Dynamic Island, no Action button), free Personal Team signing, bundle IDs `xyz.lucyliu.habitabull` and `xyz.lucyliu.habitabull.RestWidget`. **Free signing expires after 7 days**, and the last install was around Nov 21, so it has to be reinstalled from Xcode over a cable before the demo.

## code map (10.6k lines of Swift)

- `HabitaBull/` is the app. Big ones: `SessionStore.swift` (926, all workout data and saving), `TodayView.swift` (610, **the home screen**), `LogView.swift` (544, logging a set), `ProgressScreen.swift` (525), `Components.swift` (504, `Pill`, `Card`, `SectionLabel`, fonts, colours), `RestTimerView.swift`, `Plates.swift`, `GoalScreen.swift`, `WeekView.swift`, `OnboardingView.swift`, `Opening.swift` + `OpeningMotion.swift` (the launch screen with the falling bull), `TabBar.swift` (Today / Progress raised in the middle / Profile).
- `HabitaBull/Home.swift` (80 lines) decides **which face** the home screen shows: `HomeShape` is `.firstWorkout`, `.plan(label)`, `.rest`, `.done(lifts:)`. The launch screen reads the same `Home.shape`, so the two never disagree (test `testARestDayReadsTheSameOnBothScreens`).
- `HabitaBullKit/` is a Swift package with the pure rules (Planner, Progression/deload, Attendance/comebacks, Schedule, Split, Goal, Insight, DayFit, AvailabilityParser). `cd HabitaBullKit && swift test` runs in about 3 s.
- `HabitaBullWidget/RestLiveActivity.swift` is the Lock Screen / Dynamic Island rest countdown, with skip rest from the Lock Screen.
- Tests: unit tests plus ten UI suites seeded by `-uitest-*` launch arguments (all 11 are listed in README "running it"). Full run is about 9 min:
  `xcodebuild test -scheme HabitaBull -destination 'platform=iOS Simulator,name=iPhone 17 Pro'` (use a simulator name that `xcrun simctl list devices available` actually prints). Read the `Failing tests:` block at the end; a crashed runner still prints `0 failures`, so check the executed count too. Run one UI suite at a time.
- Archive check (TestFlight takes an archive, not a debug build): see README. It must end `** ARCHIVE SUCCEEDED **` and contain `PlugIns/RestWidget.appex`.

## what testing found

Lucy ran testers over break. Only people who already go to the gym so far.

**Tester 1: 21-year-old man who lifts and also plays basketball.**
1. **The home page has too many action buttons.** When he opens the app he's doing one of two things: **checking progress** or **logging a gym session**. Everything else on Today is in the way.
2. He was confused that there was **no basketball part**. Lucy explained it's a habit app for lifting, not a sports tracker. Treat this as a framing issue (the first screen / onboarding could say "lifting" more clearly), **not** a request for basketball features. No new features after Dec 1.

**Gap:** nobody has tested it who *doesn't* already go to the gym, which is who a habit app is for. Lucy has a friend who is just starting to go. Get her to test before Dec 4 if possible, or at least before Dec 11. Watch the first run (three questions → "Your first workout" → quick workout) closely with her.

### what's on the home screen now (TodayView, `.plan` day)

Top to bottom: date line with a `Change` link (to the week) · headline (the workout's name) · subtitle · an "Unfinished / Resume" card if yesterday was left open · a work card listing the lifts with a **Start workout** pill inside · **Quick workout instead** text button · the week's seven circles · goal line (or `Set a goal`) · "last time" row, which opens that day · plus the tab bar (Today / Progress / Profile). On the first run it's the mascot, a quick-workout action, the week, and a "Build your week →" card. On a rest day it's the sleeping bull and **Train anyway**. In DEBUG builds only there's also a "Start over" pill (doesn't ship).

So on a normal day there are about 6–7 tappable things competing (Change, Resume, Start, Quick instead, Set a goal, Last time, tabs), when the tester wants two: **log** and **progress**.

### suggested fix (check with Lucy before building, show her options first)

Make Today about one action: **log today's session**. Progress already has its own raised tab in the middle of the bar, so "progress check" is one tap from anywhere. Candidates to cut or move off Today:
- `Quick workout instead`: move into the start flow (e.g. inside the plan card's menu, or only show it when there's no plan).
- `Set a goal` + goal line: Progress already shows the same goal row. Keep it there only.
- "last time" row: belongs on Progress (it opens DayView, which Progress already reaches through the month grid).
- `Change` (week): Profile already edits the week. Could go.
- Keep: headline, the one orange Start/Continue pill, the Resume card when relevant, and maybe the week circles (they're the habit proof at a glance).

Lucy likes to pick between options. Before changing code, show her 2–3 versions side by side (screenshots from the simulator, or a quick mock), and let her choose. Then implement it in one slice, update the UI tests that look for removed elements (grep `accessibilityIdentifier` and the UI suites), update README's "the home screen" section so the docs match, and explain the change to her.

## checklist to finish (in order)

1. **Home screen declutter** (above), after she picks a direction. Small slice, tests green.
2. **Onboarding/launch says "lifting" clearly** if it doesn't already, so a basketball player knows what the app is for. Wording only.
3. **Run everything:** `swift test` in HabitaBullKit, then the full xcodebuild test, then the archive check.
4. **Merge `feat/workout-loop` into `main`** and push, so the repo's front page is the real app (Lucy's repo; she should OK the merge).
5. **Test notes in the docs.** Add a "testing" section to README: who tested (age, lifts, plays basketball; no full names, the repo is public), what they said, what changed because of it, and the open gap (no non-gym-goer tested yet / results from her friend if that happens).
6. **Class repo:** add `Week11/README.md` (or `Final/`) in `molab-2026-ima-wl3512-lab` linking this repo, what's done, test notes, hours, and the AI credit. Same style as `Week10/README.md`. Commit and push.
7. **Wiki:** draft the final section for the wiki page in her voice and give it to Lucy to paste (or push if you have wiki access).
8. **Reinstall on her iPhone** from Xcode before Dec 4 and Dec 11 (7-day signing).
9. **FigJam build log** (`swVhy5MqOqjtYe914keqcM`): note the home change and the test findings.

## rules

- No new features. Fixes from testing and docs only.
- Commits: small, one slice each. Her commit style is lowercase-ish sentences about the person using it, e.g. `feat: a count carries set by set, so 45, 30, 30 comes back 45, 30, 30` / `fix: a test phone's "today" stops being yesterday after midnight`.
- Don't touch `~/Desktop/habitabull` (the web repo has big uncommitted work on `feat/oxide-brand-and-workout-features`).
- Only one Claude edits this app at a time. Check `git log` for commits you didn't make before pushing.
- Never put testers' full names or personal details in this public repo.
