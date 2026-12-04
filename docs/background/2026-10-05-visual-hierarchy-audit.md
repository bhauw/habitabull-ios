# HabitaBull visual hierarchy audit, 2026-10-05

Production build at `7d7df2b`, every `/frames` screen plus seven tap-through states, 56 screens and 113 stills at 390 × 844.

## How it was run

1. **Per-element scan.** A script measured every visible text node and control on every screen: size against the 11/13/15/17/20/26/32/44/56 scale, weight, contrast against its real background, display-size "heroes", filled orange controls and targets under 44px. In total that was 1,418 text elements and 599 controls.
2. **Deterministic detector.** `npx impeccable detect --json components app` (impeccable 4.1.0, 25 rules) found **0**.
3. **Three isolated design reviews.** Each reviewer saw one slice: arrival and Today, the workout and editor, or looking back and crew. They worked from the stills, PRODUCT.md, DESIGN.md and the source, and none saw the scan or the others' notes.
4. **Verification.** Every P1 below was checked against the code. Findings that turned out to be gallery-only are listed separately at the end.

## Scan results

| Check | Result |
|---|---|
| Filled orange controls per screen | Never more than one, on all 56 screens |
| Sizes off the type scale | One: the 10px ▾ in the logger's 1/3 pill (LogSession.tsx:895) |
| Several display heroes (32px and up, bold) | 16 After the workout: 5 · 08 Progress: 4 · 11 Calendar: 3 · 10b, 10d Crew: 3 · 04 Logging: 3 (intended: title plus two steppers) |
| Low contrast | Disabled primaries at 35% opacity read 1.76:1: Read it (03b), Build (14c), Send (10e), Join (10c). The ✓ in Crew is a false positive: it is dark on a cyan box. |
| Targets under 44px | Plates on the bar are 9 to 15px wide (PlateBar.tsx:180-195). Quick workout set chips are 44 × 36 (04f). Pill size sm is 40px tall (ui.tsx:33), used for Autofill for me and Choose a lift (14d). |
| Weak step from largest to next size | 18 Your data (17/15/11, no heading, because the frame shows a fragment) and 10e A post (20/17) |

## Verified cross-screen problems

1. **Orange on things that are not actions.** Upcoming days in Today's week strip are orange rings (Today.tsx:719). The calendar's planned dots are orange (Calendar.tsx:306). On 05c, the planned card has an orange border and an orange tag (PickWorkout.tsx:326, 335). The PR stat on After the workout is orange (AfterWorkout.tsx:202). DESIGN.md already says "A marker is not an action, so it does not get the action colour."
2. **The loudest control is wrong on decision screens.**
   - With Machine taken? open, Log set stays orange and live.
   - On a blank day, Save the week is orange while the next steps are 40px ghost chips.
   - The off-type prompt has a cyan-filled Save (RoutineEditor.tsx:1228) above the orange Save the week.
   - On Goal, orange is spent on Okay, and Change sits where Back sits on sibling screens (GoalScreen.tsx:68).
   - Crew join: Join is the weakest thing in its own flow.
3. **Several heroes at one size.**
   - 16: the title plus four 44px stat tiles.
   - 08: a 44px headline plus three 44px stats.
   - 11: October, 2026 and 4 weeks running, all 32px.
   - 06: the gain is said three times.
4. **Nested surfaces.**
   - "Because of what you starred" in the editor (RoutineEditor.tsx:1338)
   - Crew posts (Crew.tsx:483)
   - When-in-the-day tiles (WeekSetup.tsx:255)
   - Copy-workout options
   - The notes field on After the workout
5. **`.tap` beats spacing.** It is unlayered (globals.css:227), so its -12px/-8px margin overrides Tailwind margins. As a result, the 1/3 pill hangs 8px off the gutter, Back and Change float below their eyebrows, and links crowd inputs.
6. **The raised Progress tab** is the only box shadow in the app (TabBar.tsx:130), and it reads as a second primary.
7. **The tab bar is 95% opaque** (TabBar.tsx:43), so card text ghosts through it on scroll.
8. **First run routes to setup before logging.** On 01f and 01g the orange button opens week setup. That contradicts the 03 note ("after the first session, never before") and PRODUCT finding one.
9. **The comeback state has lost its signal.** The quote rises above Start on every unstarted training day (Today.tsx:190, deliberate per the comment), so 01d After a gap looks almost the same as 01 Today.
10. **04c Set logged, a best floods green** (SetLogged.tsx, `bg-done`), but its gallery note says cyan.

## Per screen

### Arrival and Today

**00 Welcome**
- [P2] "One quick question, then you lift." is a 13px caption that is really a skip button (Onboarding.tsx:126-132). It also undercounts, because two screens follow. Make it a visible Skip, or plain text.
- [P3] The "Your name" placeholder is 32px bold at ground/75, so it reads as a typed value. Use ground/45.

**02 Why do you lift?**
- [P2] "One quick thing, then you lift." undercounts again. Say "1 of 2".
- [P2] The textarea placeholder nearly duplicates the first chip and is the same grey, so the field looks filled (Onboarding.tsx:225).
- [P3] "I workout because…": the verb is "work out" (Onboarding.tsx:217).

**03 Your week**
- [P2] "That's my week" is below the fold although the defaults are a complete answer. Cut the four dim aphorisms.
- [P2] The When-in-the-day tiles are nested, and their outline selection differs from the cyan fill used elsewhere (WeekSetup.tsx:255).
- [P2] The day-circle row breaks out of the card's inner line (WeekSetup.tsx:216).

**01a Opening, training day**
- [P1] The day name is the smallest type on screen (11px eyebrow, Arrival.tsx:149), though naming the day is this beat's job. Set it as the statement.
- [P3] "Tap to skip" has no `.tap` (Arrival.tsx:215).

**01b Opening, rest day**
- [P2] "Rest day. Recovery is training too." repeats the eyebrow, while "Next one's Monday." is the dimmest line.
- [P3] Nothing marks today in the week dots (Arrival.tsx:176).

**01 Today**
- [P1] The orange planned rings (see cross-screen problem 1).
- [P1] The raised Progress tab (see cross-screen problem 6).
- [P2] The goal title orphans "14". Use "Dec 14" or `text-wrap: balance`.
- [P2] "Before you start / Name your days" still shows in week 4 (Today.tsx:774).
- [P3] Three cyan Change links sit within 300px. "You workout because" (Today.tsx:209).

**01h Today, nothing on it yet**
- [P2] The emptiness is said three times, and the "pick them yourself" card is not tappable (Today.tsx:396, 807).
- [P2] Quick workout, Add music and Something's different all show on an empty day.

**01c Learned**
- [P1] Two cards sit above the action and push Start to y≈570. Move Noticed below it.
- [P2] The whole Noticed card is the yes, with no visible button and no dismiss (Today.tsx:494).

**01d After a gap**
- [P1] It looks the same as 01 (see cross-screen problem 9).
- [P3] "You came back. That's the whole trick." is buried in dim at the bottom.

**01e Today with a crew**
- [P2] After the session is done, it still shows Before you start and the planned lift list with no done state.

**01f / 01g Today, first run**
- [P1] The orange button opens setup (see cross-screen problem 8).
- [P2] 01g has two bulls and two "Build your workout" controls.
- [P2] An em dash in the empty-state copy (Today.tsx:764).

**04b Set logged**: clean.

**04c Set logged, a best**
- [P1] It floods green against its own note (see cross-screen problem 10). A best mid-session plus the PR flood makes two takeovers in one session.
- [P2] "New best" at 32px outranks the number "150 lb × 6" at 20px.

**04d Comeback**
- [P1] It is pixel-for-pixel the 01a beat, and the promised cyan is only the label.
- [P2] "Tap to start where you left off" is a `<p>` (Comeback.tsx:43), so it can't be reached by keyboard or switch.

**06 Personal record**
- [P1] The gain is said three times (Finished.tsx:105-114). Headline "New best on back squat", then "150 lb", then "Up from 147.5".
- [P2] "Keep going" goes home. Say "Done", as the plain finish does.

**16 After the workout**
- [P1] The PR stat is orange beside the orange Save (AfterWorkout.tsx:202).
- [P2] The 2 × 2 grid of 44px tiles is the hero-metric template. Use one line: "60 min · 3 lifts · 7 sets · 1 PR".
- [P2] "Save workout" implies it was not saved. "Save note".
- [P3] The notes textarea is nested.

### The workout and the editor

**04 Logging**
- [P2] The 1/3 pill carries `.tap`, which pulls it 8px off the gutter onto the title's cap line. Drop `tap` (LogSession.tsx:889); it is already h-11.
- [P2] The meta row wraps into a ragged two-line cluster with two cyan links. The set bars' 44px hit zones overlap it by about 9px (LogSession.tsx:910-963).
- [P3] REPS over a "reps" suffix. "Rest as long as you need. Nothing is counting." on every set.

**04g Logging, the first bar**
- [P2] The plates offer sits above the weight stepper, so the first barbell set opens on a decision (LogSession.tsx:970).
- [P3] "Instead of typing the total": she was tapping, not typing (PlatesOffer.tsx:18).

**Machine taken? open**
- [P1] Log set stays orange and live while she picks a replacement (LogSession.tsx:1083).
- [P2] "Other quads lifts, other kit first" (LogSession.tsx:1002) vs "Also trains quads" in Jump to.
- [P3] "The 1 set left move" should be "The set left moves" (:996).

**04e Jump to**
- [P2] The current-lift marker is weaker than the cyan Swap words.
- [P2] The row and Swap sit side by side, two targets with a wet thumb.

**04f Quick workout**
- [P2] Set chips are about 36px tall, and the selected solid cyan is the loudest thing on screen (LogSession.tsx:595).

**05 Rest**
- [P2] "Skip the rest" right above "End the workout here" can read as the rest of the workout. Try "Start next set" (RestTimer.tsx:401).
- [P2] "− Set · 2 sets left · + Set" sits under the next lift's card but edits the one just finished (RestTimer.tsx:367-396).
- [P3] The countdown is 44px while the stepper is 56px.

**05c Something else today**
- [P1] Tapping the planned card starts at once while every other card previews first. Start is sr-only (PickWorkout.tsx:334), and its orange border and tag are a marker.
- [P2] OR SWITCH TO and CUSTOM WORKOUTS stack with nothing between, and "Saved by you" repeats on every card.
- [P2] Log as you go is the 13th card.

**05b Rest day, pick a workout**
- [P2] Two cards titled Push day (hers from before and the template).
- [P3] The intro repeats itself, and the lift counts are cyan.

**Pick preview**
- [P3] The lift rows look tappable, and Back floats below the eyebrow. Otherwise clean.

**03b Import a workout**
- [P1] The three-line 17px placeholder makes the field look filled, and the disabled Read it turns muddy brown (ImportWorkout.tsx:185).
- [P3] The title orphans "have".

**09 Bull coach**
- [P2] Common mistakes at 17px outrank the steps at 15px (ExerciseInfo.tsx:129).
- [P2] "Shown once, on the set where it usually goes wrong" is false when she opened it herself (:136).
- [P3] The ★ has no label.

**14 Edit the week**
- [P2] "Because of what you starred" is nested and has no add affordance (RoutineEditor.tsx:1338).
- [P3] Five cyan Edit words out-colour the lift names. A long dash in the copy at :1016.

**14d A blank day**
- [P1] Save the week is the loudest thing on a day with nothing on it. The next steps are 40px chips, and "leave it as a rest day" has no control.
- [P3] "No lifts yet" and "Nothing on this day yet" say the same thing.

**Off-type prompt** (from code; the still could not reach it)
- [P1] The cyan-filled Save sits above the orange Save the week: two saves with different scopes (RoutineEditor.tsx:1228).

**14b Add a lift**
- [P2] Opening the panel changes nothing in the first viewport. Scroll it into view.

**14c Describe the week**
- [P1] "Or describe your week" rebuilds the whole week but sits inside Monday's card.
- [P2] Build is a cyan fill, and the placeholder truncates (:951).

### Looking back, setup and crew

**08 Progress**
- [P1] A 44px headline plus three 44px stats (Progress.tsx:167-175).
- [P2] "17 day gap, survived" makes a gap a hero number.
- [P2] The Your data card interrupts the look back (Progress.tsx:222-224).
- [P3] "+27.5" in done green. The goal title orphans "14".

**08b Profile**
- [P2] "You workout because" (Profile.tsx:119). Six caps eyebrows, and "YOU" heads one row.
- [P3] Edit links come in three sizes.

**08c Profile, a row open**
- [P3] The summary repeats the open chips.

**08d Load the bar**
- [P2] Four layers of explanation, with the one saving setting last.
- [P3] The off switch reads as disabled.

**11 Calendar**
- [P1] The orange planned dots (Calendar.tsx:306).
- [P2] Cyan means both came back and photo, told apart by size.
- [P2] Three ghost pills for reminders outweigh the month.

**11b Progress photos**
- [P3] Newest-first archive vs oldest-left pair. Seven caps month headers.

**11c A photo, opened**
- [P2] Then/now, first/latest and "compare with latest" are three vocabularies.
- [P2] "Sure?" turns orange on a delete (ProgressPhotos.tsx:631).
- [P3] The arrows float below the photo.

**17 Day detail**
- [P2] Three exits ("‹ October", ✕, a 56px pill) (DayDetail.tsx:131, 138, 352).
- [P2] Lift values in cyan read as links (DayDetail.tsx:325).

**17b Day detail with a crew**
- [P2] An approximately 430px photo pushes notes and lifts below the fold.
- [P2] A card for one line of likes.

**Goal**
- [P1] Change in the Back slot, and orange on Okay (GoalScreen.tsx:68).
- [P2] "42% achieved" with no start weight to check it against.

**18 Your data**
- [P2] Save and Restore are identical pills though Restore replaces everything.
- [P3] "In this browser".

**10 Crew**
- [P1] "13 sessions in October." at 32px reads as done (Crew.tsx:274).
- [P2] "27 days left" in bold cyan (Crew.tsx:289).

**10b Crew, joined**
- [P2] Only some rows show "See". Today's empty segment reads as trained (Crew.tsx:423).

**10c Crew, join**
- [P1] Join at 30% cyan is the weakest control, and the unrelated Send is a full pill (Crew.tsx:571).

**10d What they posted**
- [P1] Nested post panels (Crew.tsx:483).

**10e A post, opened**
- [P2] "Stop sharing this photo" is about 12px under the reply field (CrewPost.tsx:237).
- [P2] "Add a note" collides with the private Notes.

**10f A friend, opened**
- [P1] The cyan "12 weeks" above a 6-week grid names the other state (FriendSheet.tsx:115).
- [P2] The grid is transposed compared with Progress. Two closes.

**10g Copy their workout**
- [P2] Nested option panels, and the destructive Replace that day is preselected.

**10h No signal**
- [P2] There is no retry. The "Nobody here yet" card under it is gallery-only, because the crew backend is off in local builds (`NEXT_PUBLIC_CREW_ENABLED`).

## Gallery-only issues (not in the app)

- Two frames share `n="14d"` (frames/page.tsx:623 and :641), so `?shot=14d` renders both stacked, and the her-own-workouts editor has never had its own still.
- Frame 04 passes `onChange={f.noop}`, so logged sets vanish, and One more set and Finish here? can never be reached in the gallery.
- 01c, 01d, 01e and 01h omit `onPickWorkout`, so their stills show button stacks production never renders.
- The 04c note says cyan, but the code is green. One of them is out of date.

## Scores

Nielsen, combining the three slices (28, 27 and 26 of 40): **27 / 40**, at the top of the 20 to 27 band.

## Status after the fix pass (commit 43af3a4, same day)

Lucy chose all four areas, all P1s, the raised Progress tab kept but flat, and a cyan best-set beat with no flood. Fixed:

- **Orange off markers.** Today rings, calendar dots and the peek label, the 05c planned card (now a cyan outline with a visible Start), the PR count, and the photo delete confirm.
- **Loudest control.**
  - Log set hides while Machine taken? is open.
  - The blank day has two full-width next steps, and the false "leave it as a rest day" is gone.
  - The off-type Save and Build are outlines, and describe-your-week sits in its own card under the type card.
  - Goal has Back top right and a ghost "Change the goal".
  - Join fills only with a valid code.
  - A disabled primary is a dim outline app-wide (ui.tsx).
- **One headline per screen.**
  - After the workout: one recap line.
  - Progress: the counts under the grid, and the "day gap" stat is removed.
  - Calendar streak and crew target: head size, with "Aiming for".
  - PR: the gain said once, and Done instead of Keep going.
  - Best set: a cyan disc on the dark ground.
- **Today states.**
  - First run's orange is "Start a quick workout", and the setup card reads "Build your week".
  - The comeback day has a cyan return line under the title.
  - The training-day opening's day name is the headline.
  - Comeback's "Welcome back" is a cyan headline, and its skip is a button.
  - Noticed sits under Start.
- **At the rack.**
  - Each end of the bar removes its outer plate.
  - Set chips and Pill sm are 44px.
  - The 1/3 pill has no `.tap`, so it sits on the gutter, and its chevron is 11px.
- **Also fixed.**
  - The flat Progress tab.
  - Copy: "work out", "Start next set", "The set left moves", and em dashes removed from shipped strings.
  - Divided rows for crew posts and starred suggestions.
  - The friend sheet's 6/12 weeks switch.
  - The import placeholder.
  - The second 14d frame renamed 14e.

Re-scan: screens with competing heroes 11 → 6 (the rest intended), small targets 14 → 5 (skip hints on fully tappable screens), off-scale sizes 2 → 0, still never two fills.

Still open, all P2/P3:

- the `.tap` utility overriding margins globally
- exit controls varying between screens
- Day detail's three exits
- the cyan versus orange meaning on the calendar legend
- the other P2s listed above
