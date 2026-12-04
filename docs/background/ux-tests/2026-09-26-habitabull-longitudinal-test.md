# HabitaBull — behaviour over time, and whether the saved data agrees

2026-09-26 · four simulated arcs of 6 to 52 weeks, then the real UI at `npm run dev`
Closes the item the 2026-09-20 run left open: "progression rules over time.
Needs several sessions across dates; not attempted this run."

## How it was tested

The clock is never faked. A harness drives the same functions `app/page.tsx`
drives, in the same order, one simulated day at a time, and between every day
it writes to storage and reads it back, which is what the app really does when
somebody closes it and opens it tomorrow. Four arcs were run: eight weeks with
a week away, twelve missed sessions in a row, a full year, and six weeks of
perfect compliance after one bad Friday. About 250 sessions in total.

Then two of those end states were written into `localStorage` and the real app
was opened on them. The arcs are anchored to the real calendar rather than the
clock being moved, so "today" in the browser is a genuine Saturday with a
genuine nine weeks behind it.

Harness: `scripts/longitudinal.probe.ts` in the app repo, run with
`npx vitest run --config vitest.probe.mts`. It is deliberately outside
`npm test` for now, so the README's count stays true. See the note at the end.

## Summary

The bookkeeping is clean. Across every arc, every session opened at exactly
the weight the rules derive from the sessions before it, storage survived
every close-and-reopen without a byte of drift, and the calendar, the year
view and the week strip never once disagreed with the history behind them.

The rules themselves are the problem. Two defects compound into one: a user
who does exactly what the app asks, and misses nothing, is walked from a 45 lb
deadlift down to 17.5 lb over six weeks, and told each time that three tough
sessions is a signal, not a failure. That is on screen, not in a log.

## Open, Major

### L-1 — a missed set silently rewrites the plan, and the engine never hears

`rememberLineup` ([engine.ts:441](../../../habitabull/lib/engine.ts#L441)) carries
the finished day's lineup back onto its routine, and it carries the reps with
it: `reps: e.sets[0]?.reps`. So the reps she *managed* become the reps the plan
*asks for*. Miss once, at 6 of 8, and Monday's plan now says 6 forever.

`nextTarget` ([engine.ts:228](../../../habitabull/lib/engine.ts#L228)) never hears
about this. It judges `clearedAll` against `repsFor(ex, level)`, the level's
target, which is still 8. So the screen asks for 6, she does 6, and the engine
records a miss. She cannot clear the bar by following the plan, because the
plan no longer reaches it.

The two numbers are both visible and neither is labelled. Nothing on any screen
says the target moved.

### L-2 — the back-off has no cooldown and no floor

Three missed sessions cut 10%. The window that counts them is never reset by
the cut, so on the next session the same three misses are still in it and it
cuts again, and again, every session, for as long as the misses continue.

`roundToIncrement` ([engine.ts:73](../../../habitabull/lib/engine.ts#L73)) floors
at the increment, 2.5 lb, not at the bar. So there is nothing to stop it.

Twelve missed sessions in a row, starting from a 60 lb back squat:

```
60 -> 60 -> 60 -> 55 -> 50 -> 45 -> 40 -> 35 -> 32.5 -> 30 -> 27.5 -> 25
```

Nine separate cuts, ending at 25 lb. An empty barbell is 45 lb. The app is
prescribing a back squat that cannot be loaded.

### The two together

This is the one that matters, because it needs no bad weeks at all. One missed
Friday in week 2, then six weeks of doing exactly what each screen asked, every
set, no misses:

```
Deadlift      45 -> 47.5 -> 50 -> 52.5 -> 52.5 -> 52.5 -> 47.5 -> 42.5 -> 37.5
              -> 35 -> 32.5 -> 30 -> 27.5 -> 25 -> 22.5 -> 20
Bench Press   45 -> ... -> 20
Plank         30s -> 28s, and 28s for the next six weeks
```

L-1 pins the plan below the target, L-2 reads that as failure and cuts, every
session, with no floor. Week 9 on the real app, screenshot in
`week-9-compliant-user.png`:

```
TODAY'S LIFTS
Back Squat    72.5 lb   3 × 6
Deadlift      17.5 lb   3 × 3
Bench Press   17.5 lb   3 × 6
Barbell Row   72.5 lb   3 × 6
Plank                   3 × 28
```

Back Squat escaped only by accident: it also sits on the Full body B day, whose
plan was never rewritten, so it clears 8 there once a week and climbs. The same
lift is progressing on Wednesday and being deloaded on Monday.

Two things are worth separating before fixing. The floor at bar weight is a
plain bug. Whether a missed set should lower the plan at all, and whether the
engine should judge against the plan's reps or the level's, is a product call
with two defensible answers, so I have not touched it.

## Open, Minor

### L-3 — a first-run card that never expires

Today shows "Now the useful bit / Set up your week / You have done one. Pick
the days you can actually keep." above the Start button
([Today.tsx:440](../../../habitabull/components/Today.tsx#L440)). It is gated on
`done.length > 0 && profile.anchors === undefined`, and `Onboarding.tsx` never
sets `anchors`; only `WeekSetup` does. Somebody who never opens Week Setup sees
it forever. On the seeded run it is the most prominent thing on the home screen
at 24 sessions and nine weeks, still saying "you have done one".

### L-4 — Progress can only show progress

[Progress.tsx:239](../../../habitabull/components/Progress.tsx#L239) renders
`{delta > 0 && <span> +{delta}</span>}`. A lift that fell 25 lb renders as a
bare number, identical to one that never moved. On the seeded run:

```
Back Squat    70 lb  +25    24 entries
Deadlift      20 lb         16 entries
Bench Press   20 lb         16 entries
```

The one screen that would let her notice the slide says nothing about it. If
that silence is deliberate, it currently also hides the bug above.

### L-5 — two days share a label, so they share a plan

`rememberLineup` matches on `r.label`, and a three-day week is generated as
A / B / A. Finishing either A day rewrites both. That is what leaves back squat
asking for 3 × 6 on one day and 3 × 8 on another, with nothing on screen to
explain the difference.

### L-6 — the comeback rule is written twice

`comebackDates` ([calendar.ts:84](../../../habitabull/lib/calendar.ts#L84)) and an
inline copy in [Progress.tsx:45](../../../habitabull/components/Progress.tsx#L45).
They agree today and this run confirmed it, but only one of them is reachable
from a test. The repo has been here before, with `topSet`.

## Passed

- **Targets always match history.** Across roughly 250 sessions in four arcs,
  every session opened at exactly the weight `nextTarget` derives from the
  sessions before it. Zero mismatches. Whatever else is wrong, the number on
  screen is the number the rules produce from what is saved.
- **Storage survives every close and reopen.** State was written and read back
  on all 56, 42, 364 and 56 simulated days of the four arcs. Zero drift, in any
  field, on any day.
- **The calendar, the year view and the week strip never disagree** with the
  history behind them, checked on every simulated day.
- **No duplicate dates, no future-dated sessions, and no unfinished set ever
  reached history.** A personal record never exceeded the heaviest set stored.
- **The streak is weeks, and behaves.** A fortnight away broke it; a current
  week with no session yet did not. Four weeks after the break, 44 across the
  year arc.
- **A comeback is announced exactly when the calendar marks one.** The two
  agreed on every arc.
- **Moving a training day carries the day.** Friday to Saturday mid-arc kept
  the lineup and the label, un-trained nothing already finished, and left three
  routines for three days. The `bbc2363` fix holds up over dates.
- **An abandoned session stays out of history and stays in storage.** It is
  never counted, never painted on the calendar, never fed to the engine, and it
  is still there as a record that she turned up.
- **Storage is not a constraint.** 892 bytes per session, 138 sessions and
  120 KB across a year, which is about 43 years inside a 5 MB quota. Photos are
  in IndexedDB and were not part of this.

## Couldn't test

- **Photos and IndexedDB growth over time.** The probe is node, with no
  IndexedDB, and the year arc measured `localStorage` only.
- **The crew over time.** Whether check-ins and the shared week stay coherent
  across weeks and a rejoin. Only the solo state was driven here.
- **The monthly challenge regenerating when the month turns.** `state.challenge`
  was never written by the arcs, so the rollover path was not exercised.
- **Offline and the installed PWA**, still. Same reason as last time.
- **A real device clock crossing midnight.** Dates were anchored to the real
  calendar rather than the clock being moved, which tests the rules but not the
  moment the date turns under a running app.

## Notes on the harness

`scripts/longitudinal.probe.ts` and `vitest.probe.mts` are new, in the app repo.
The probe is not matched by `npm test`'s include patterns, so the README's
"541 tests across 25 files" is still true and the probe runs out of band:

```bash
npx vitest run --config vitest.probe.mts                  # four arcs, with the timelines
SEED_DIR=/tmp npx vitest run --config vitest.probe.mts    # also writes seed states for the UI
```

Folding it into `npm test` is one rename and a README edit, if that is wanted.
It is fast, 1.5s for all four arcs, and it asserts rather than just prints, so
it would catch a regression in any of the invariants above.

## Cleanup

The seeded `localStorage` was cleared and the browser session closed. The dev
server was stopped. Nothing was written to the app's state outside the
throwaway browser session.
