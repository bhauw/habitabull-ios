# HabitaBull — UX & consistency re-test

2026-09-20 · tested against `npm run dev` at http://localhost:3000, live Supabase crew backend
Personas run: Erin (first-timer, full onboarding), Chaos tester (reload mid-workout, add-a-lift mid-session), two simulated devices for crew
Flows run: onboarding → week setup → workout → add-a-lift → finish · crew create/join · crew privacy · keyboard access on timed beats

## Summary

F-1 is closed, but **not by the first fix** — the first fix was wrong about the
cause and this run reproduced the bug against it. The real cause was found and
fixed: opening the Crew screen discarded the data the crew was about to be
told. A second device now sees the creator's training days and shared week with
no reload, and the privacy boundary holds with no numbers crossing.

Two smaller defects were found and fixed during the run. Nothing new is open.

## Fixed during this run

### F-1 (was Major) — a crew created after a workout was told nothing

**Root cause, corrected.** The first fix assumed check-ins lacked the pending
buffer the shared week already had. They did, and adding it was necessary, but
it was not sufficient and the bug survived it. The actual cause:

`Crew.tsx` calls `fetchCrew()` on mount. For anyone not yet in a crew the
server answers `code: null`. `fetchCrew` passed that to `rememberCrew`, whose
null branch means *she left*: forget the code, forget acknowledged check-ins,
and discard both pending buffers. So merely opening the screen that holds the
"start one and get a code" button threw away the week and the days trained,
and the flush on create had nothing left to send.

That is why only a reload appeared to fix it: a reload re-ran the effects,
re-populated the buffers, and by then a crew code existed so they sent
immediately.

**Evidence, before:** no `POST /api/crew/checkin` and no `POST /api/crew/publish`
in the server log between `create` and the reload. A joining device saw
`days: []`, `plan: null`.

**Evidence, after:** `create` → `checkin` → `publish` fire in sequence with no
reload. Joining device sees `days: ['2026-09-20']` and
`plan: ['Full body A:back-squat']`. Creator's own row reads "trained 1 time"
immediately (`crew-after-create.png`).

Leaving a crew still discards pending data, which is correct — it was meant for
those people. A poll that finds no crew now only clears the cache. The two
events had been sharing one function.

### Minor — screen-reader text said "trained 1 times this week"

`Crew.tsx` built that sentence by hand while `count()` was already imported into
the file. It is the only place the count is spoken rather than drawn as dots,
so it was heard by exactly the users who could not see the dots.

### Minor — timed beats were pointer-only (carried over from the last run)

Verified closed. The arrival beat and the set-logged beat now expose the skip as
a real `<button>`, focusable (`tabIndex: 0`) in both. The surface stays tappable
for thumbs; the button stops propagation so the skip cannot fire twice.

## Passed

- **Rest time.** Chose "1 minute" at signup; Back Squat, a compound, rested
  `of 1:00`. This is the exact case that produced 1:20 before — the per-lift
  multiplier is gone.
- **Add a lift mid-workout, with a chosen set count.** Added Cable Curl at 5
  sets from the Jump to sheet at 4/5. It appended as 6/6 at "Set 1 of 5" — the
  old build forced 3.
- **Add-in-the-middle safety.** After a hard reload mid-session the draft was
  intact: `back-squat:3, deadlift:3, bench-press:3, barbell-row:3, plank:3,
  cable-curl:5`. Nothing rebuilt, reordered or lost.
- **Jump to.** Swap appears only on lifts with no logged set; the started and
  finished ones correctly offer none, since swapping would orphan a real set.
  Current lift marked with `▸`.
- **Crew privacy.** Raw cross-user payload carries exactly
  `['days','id','mine','name','plan']`, and a plan entry exactly
  `['day','exercises','label']`. The session behind it was 135 lb × 5; the
  strings `135`, `weight`, `reps`, `sets`, `rank` appear nowhere in the
  response.
- **Onboarding.** Full first-timer path completed without a dead end.

## Couldn't test

- **Offline behaviour and the installed-PWA path.** Needs a real device or a
  service-worker-enabled build; the dev server does not exercise it.
- **Progression rules over time** (clear target reps → weight up; miss three →
  cut 10%). Needs several sessions across dates; not attempted this run.
- **Photo sharing and the crew feed** beyond confirming the endpoints respond.
- **The second device was simulated via the crew API**, not a second browser
  profile. That is stricter for the privacy check, since it inspects the raw
  payload, but it does not exercise B's rendering of A's data.

## Cleanup

Both simulated devices were removed from their crews via `/api/crew/leave`.
