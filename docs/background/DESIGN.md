---
name: HabitaBull
description: A gym companion for people who keep losing the lifting habit by week three.
colors:
  deep: "#0E1013"
  ground: "#16181D"
  card: "#1F232B"
  raise: "#2A2F39"
  line: "#333A45"
  line-strong: "#6a788f"
  fg: "#F4F6F7"
  dim: "#9AA3AE"
  cyan: "#8EB4BD"
  cyan-soft: "#C1D4D9"
  action: "#D57E5C"
  action-press: "#C27151"
  done: "#6BB88D"
  fault: "#D9746D"
  horn: "#B8B898"
typography:
  display:
    fontFamily: "Barlow Condensed, system-ui, sans-serif"
    fontSize: "58px"
    fontWeight: 700
    lineHeight: 0.88
    letterSpacing: "-0.01em"
  statement:
    fontFamily: "Barlow Condensed, system-ui, sans-serif"
    fontSize: "44px"
    fontWeight: 700
    lineHeight: 0.95
    letterSpacing: "-0.005em"
  aside:
    fontFamily: "Barlow Condensed, system-ui, sans-serif"
    fontSize: "24px"
    fontWeight: 500
    lineHeight: 1.15
    letterSpacing: "normal"
  head:
    fontFamily: "Barlow, system-ui, sans-serif"
    fontSize: "17px"
    fontWeight: 600
    lineHeight: 1.4
    letterSpacing: "normal"
  body:
    fontFamily: "Barlow, system-ui, sans-serif"
    fontSize: "17px"
    fontWeight: 400
    lineHeight: 1.5
    letterSpacing: "normal"
  label:
    fontFamily: "Barlow, system-ui, sans-serif"
    fontSize: "11px"
    fontWeight: 600
    lineHeight: 1
    letterSpacing: "0.1em"
scale:
  micro: "11px"
  caption: "13px"
  body: "15px"
  emphasis: "17px"
  head: "20px"
  title: "26px"
  display: "32px"
  figure: "44px"
  hero: "56px"
rounded:
  tick: "5px"
  card: "16px"
  device: "44px"
  pill: "999px"
spacing:
  gap: "10px"
  card: "18px"
  page: "24px"
  section: "32px"
motion:
  instant: "90ms"
  quick: "150ms"
  standard: "220ms"
  deliberate: "300ms"
  ease: "cubic-bezier(0.25, 1, 0.5, 1)"
components:
  button-primary:
    backgroundColor: "{colors.action}"
    textColor: "{colors.ground}"
    typography: "{typography.head}"
    rounded: "{rounded.pill}"
    height: "56px"
  button-ghost:
    backgroundColor: "transparent"
    textColor: "{colors.cyan}"
    typography: "{typography.head}"
    rounded: "{rounded.pill}"
    height: "56px"
  button-on-cyan:
    backgroundColor: "{colors.ground}"
    textColor: "{colors.fg}"
    typography: "{typography.head}"
    rounded: "{rounded.pill}"
    height: "56px"
  button-on-orange:
    backgroundColor: "{colors.ground}"
    textColor: "{colors.action}"
    typography: "{typography.head}"
    rounded: "{rounded.pill}"
    height: "56px"
  card:
    backgroundColor: "{colors.card}"
    textColor: "{colors.fg}"
    rounded: "{rounded.card}"
    padding: "18px"
  card-raise:
    backgroundColor: "{colors.raise}"
    textColor: "{colors.fg}"
    rounded: "{rounded.card}"
    padding: "18px"
  stepper-control:
    backgroundColor: "{colors.raise}"
    textColor: "{colors.cyan}"
    rounded: "{rounded.pill}"
    size: "56px"
  chip-selected:
    backgroundColor: "{colors.cyan}"
    textColor: "{colors.ground}"
    typography: "{typography.head}"
    rounded: "{rounded.pill}"
    height: "44px"
  chip:
    backgroundColor: "transparent"
    textColor: "{colors.dim}"
    typography: "{typography.head}"
    rounded: "{rounded.pill}"
    height: "44px"
  speech-bubble:
    backgroundColor: "{colors.cyan}"
    textColor: "{colors.ground}"
    typography: "{typography.aside}"
    rounded: "{rounded.card}"
    padding: "16px 20px"
---

# HabitaBull — Design

Source of truth: the Figma file **HabitaBull 2026 Revisit** (`BjVipceccJuodPNLbl7G87`)
and the shipped code in `~/Desktop/habitabull`. The 2023 deck (`gym app.pdf`) is
the source of truth for *content* — the research, the flows, the tutorial copy —
not for appearance.

The previous light-teal direction is archived in `DESIGN-2023-light-teal.md`.

**The token values in the frontmatter above are a mirror, not the source.**
They live in `~/Desktop/habitabull/app/globals.css`, which carries the contrast
figures inline against the surface each was measured on. If the two disagree,
the CSS wins and this file is the stale one.

## Overview

**Register: product.** Design serves the task. The task is logging a set in four
seconds with one thumb, in a bright gym, while out of breath.

**This is a phone app and has no other layout.** 390 × 844, the Figma artboard
and an iPhone point size. There is exactly one breakpoint in the entire app
(460px) and it is not a layout breakpoint — the layout never changes. Past 460px
the app stops filling the screen and sits inside a drawn device instead: fixed
390 × 844, 44px corners, hairline edge, deepest ground behind it. It never
stretches. A column stretched to 480px renders the type ramp and the 18px card
padding at a scale they were never drawn for, and that is precisely what makes a
phone app read as a website.

Screens are flex columns with the primary action pushed down by `mt-auto`, so
the thumb finds it in the same place on every screen. 56px on steppers and every
primary action, 48px where a row can afford it, and **44px is the floor nothing
goes under** — enforced, not assumed. Seven day-circles across 390px is the case
that sets the floor: 18px card padding leaves 322px to share, so 48px each (336)
does not fit and no amount of care makes it. They sit at 45px.

**Theme: dark.** Not the category reflex — the 2023 direction deliberately
refused dark mode, and it was right to interrogate it. It lost to arithmetic.
`#8eb4bd` on `#c1d4d9` measures 1.45:1 and on white 2.23:1; only the maroon ever
carried text, which is why the original hi-fi buttons vanish into their own
background. The charcoal ground is what let the cyan survive as brand memory at
7.96:1 instead of being dropped altogether.

## Colors

**Strategy: Restrained.** Tinted neutrals carry the surface; one accent does the
work. Two screens earn a Committed treatment and are named below.

The grounds are a four-step ladder, darkest to lightest: `deep` → `ground` →
`card` → `raise`. Depth is expressed by moving up that ladder, never by a shadow.

Two border tokens, and the distinction is not cosmetic. **`line` is a
decorative hairline** — card edges, separators — at 1.55:1 on `ground`, which is
right for telling two surfaces apart and is not asked to do more.
**`line-strong` is a control boundary**, and everything you can press uses it:
ghost buttons, unselected chips, day circles, checkboxes. A hairline is not
enough to show someone where a button ends.

**A boundary token has to clear 3:1 on every surface it lands on, not the
darkest one.** `#596578` measured 3.01:1 on `ground` and was documented at that
number, but the same border on a `card` is 2.67:1 and on `raise` 2.27:1 — so the
token failed WCAG 1.4.11 exactly where controls sit inside cards. It is now
`#6a788f`: same hue (216.8°) and saturation, lightness raised until the
*lightest* surface clears the bar. 3.97:1 on `ground`, 3.52:1 on `card`,
3.00:1 on `raise`. Quote a contrast figure with the surface it was measured
against, or it is not a figure.

- **`action` is the one action per screen, and never two.** It is the only fill
  in the system that is not a shade of the ground, so a second one on the same
  screen costs the first its meaning. Text on it is always `ground`, never white.
  It is a **fill, not a text colour**: on `raise` it measures 4.45:1, under body
  AA, so where it has to carry text it goes on `ground` or `card`.
  `action-press` is the held state.
- **`cyan` is brand memory and secondary action.** Links, ghost-button labels,
  eyebrow labels, data figures, selected state, the bull's speech bubble.
- **`done` means completed, and only completed.** Completed sets, trained days.
- **Nothing is red for anything the user did.** A missed day is an absence, not
  an error state. This is the single most important colour decision in the
  product: the users this is for have already quit six apps that treated a gap
  as failure.
- **`fault` is a fault in the software**, and nothing else: a save that failed,
  a sync that dropped, an import that would not parse. It is the colour of "This
  phone isn't saving" (`NotSaving.tsx`) and **must never reach the calendar or
  the consistency grid**. Kept inside the oxide family so it belongs to the set
  rather than arriving as a browser-default red. 5.64:1 on `ground`, 5.00 on
  `card`, 4.26 on `raise`, so not body text there.
- `dim` for secondary text, `fg` for primary. No pure black or white — `#F4F6F7`
  is cooled toward the brand hue.
- **`horn` is the mark on dark grounds**, sampled from the mascot's horns,
  8.75:1 on `ground`. Never on `action`: that pair is 1.49:1.

Two Committed screens invert the whole field, and the inversion *is* the event:

- **Welcome** is drenched in `cyan` with `ground` text. The only screen that
  keeps the 2023 field. Dark-on-cyan measures ~8:1 and was already canonical in
  the app icons; the original's white-on-cyan wordmark measured 2.23:1 and is
  the one thing from the guide that could not be carried forward.
- **PR celebration** is drenched in `action` with `ground` text. No confetti, no
  badge, no sound. Flipping the entire app is the celebration. A normal finish
  stays on the charcoal ground, because if every session is a party then none is.

## Typography

Two widths of one superfamily. Same skeleton, same terminals — which is what
stops the condensed headline from looking borrowed.

- **`.display`** — Condensed 700, uppercase, 0.88 leading. Reserved, and *not*
  used for the wordmark: uppercasing "HabitaBull" gives "HABITABULL" and throws
  away the capital B in the middle of the name, which is the identity rather
  than a styling accident. The wordmark is `.statement` at 54px, standing on its
  own. It used to carry **Lifting** tucked under it in `.head` at 15px tracked to
  0.34em, read as one lockup; the name is now just HabitaBull and the lockup went
  with it.
- **`.statement`** — Condensed 700, 0.95 leading. Screen headlines (42–44px) and
  any figure meant to be read at arm's length (20–56px). Condensed buys roughly
  four more characters per line at the same size, which is what lets a headline
  stay on one line at 390px.
- **`.aside`** — Condensed **500**, 1.15 leading, 24–28px. The bull's speaking
  voice: the form cue, the "Welcome to" above the wordmark. Lighter than a
  headline and wider than body copy, so it reads as something *said* rather than
  something labelled.
- **`.head`** — Barlow 600. Buttons, exercise names, anything interactive.
- **`.label`** — Barlow 600, 11px, 0.1em tracking, uppercase. Section eyebrows.
  Cyan on a headline, `dim` inside a card.
- **Body** — Barlow 400, 1.5 leading, capped 65–75ch.
- **`.tabular`** — tabular figures on every logged weight and rep, so columns do
  not jitter as they increment.

Scale ratio 1.25 minimum between steps.

## Elevation

**There are no shadows inside the app.** Depth is the ground ladder and nothing
else: a card is raised because it is `#1F232B` on `#16181D`, a stepper well
because it is `#2A2F39` on `#1F232B`. Hairlines are `line` at 1px, used sparingly.

The one shadow in the product is the desktop device frame, and it exists to
separate the phone from the page behind it, not to decorate a component.

**No blur either.** The photo dialog carried a `backdrop-blur` under a 95%
opaque scrim: a full compositing pass to be five percent visible. Depth is the
ground ladder.

Cards are used only where a raised surface is genuinely the affordance — the
active set, a stat, a progress track, the movement steps. **Never nested.** The
day list is a list, not a grid of cards.

## Components

- **Pill** — the only button shape. Fully rounded, 56px full-width, or a 40px
  inline chip. Four skins: `primary` (`action` fill, ink text), `ghost` (hairline
  border, cyan text), `onCyan` and `onOrange` for the two drenched screens.
  `active:scale-[0.985]`. The variant is still spelled `onOrange` in `ui.tsx`
  though the token is now `action`: a skin is named for the screen it is for,
  not the colour it carries.
- **Stepper** — a card with the label on top and 56px circular controls at the
  outer edges, value in Condensed 700 at 56px. **The value is tappable and can
  be typed into**, and the keyboard is opt-in: it appears only after a
  deliberate tap on the number, never on entering the screen.

  This overturns the earlier rule that the value must be "a button, not an
  input, because a keyboard covering the screen between sets is the fastest way
  to lose someone". The fear was right about the wrong thing — what loses
  people is a keyboard they did not ask for. Reaching 200 lb at 2.5 a tap is
  eighty taps, which loses them just as surely. The steppers remain the default
  and the only thing you can hit by accident.

  A typed weight is taken as given rather than snapped to the increment;
  someone entering 202.5 knows what was on the bar better than the app does.
  Reps and sets round to whole numbers, because a decimal on a rep count is a
  typo waiting to be logged.
- **Set segments** — the sets you have finished, as a row of 6px bars above the
  active set. `done` when logged, tappable to reopen and correct. Replaces the
  scrolling list of set rows: on a phone that put the thing you are about to
  touch halfway down a list that grows as the session goes.
- **Stat** — a counted thing. Condensed 700 at 40px, label beneath in `dim`.
  Cyan variant for numbers that are good news the raw count doesn't carry —
  comebacks, above all.
- **GoalBar** — a plain bar, measured from where you started rather than zero.
  The 2023 guide drew this as a triangle filling from the base; right instinct,
  wrong shape, because a triangle's area grows as the square of its height, so
  a goal 90% complete by area sits at 68% by height and the graphic understates
  every number it is given.
- **Consistency grid** — 12 weeks × 7 days, 5px cells. Trained is `done`,
  comeback is cyan, missed is left as bare `raise`. Absence is drawn as absence.
- **Month calendar** — training days as `done` discs, comebacks in cyan, today
  as a cyan ring, and a small dot under any day carrying a photo. Month/Year
  toggle from the 2023 original. Its streak card counts **weeks, not days**, and
  carries no hype line: the Figma's "6 day streak / You're on fire" contradicts
  both the sobriety-app model and PRODUCT.md's ban on hustle language, so only
  its better half survives — "a streak is a nice-to-have, not the score."
- **Progress photos** — a horizontal strip with a second mode, *Compare months*,
  showing one photo per month oldest to newest. Comparison was the part the 2023
  flow never built. Stored in IndexedDB and downscaled on the way in; a phone
  photo would blow localStorage and take the whole history with it.
- **Monthly challenge** — what replaced the leaderboard. A target, not a
  ranking: the number of training days already on your own schedule this month.
  Ranked by load, a leaderboard shames the beginner the deck was written for,
  and beginners quit ladders.
- **Crew** — real now, and joined by a six-character code somebody reads out,
  never by an account. The roster gives each person **a week of dots**, drawn
  the same way as "This week" on the home screen because it is the same fact
  about the same seven days, with one row of day letters above them all.

  It used to read "1 this week / 1 this week / not yet this week", and that is
  a leaderboard with extra steps — a column of counts sorts itself in the
  reader's head however loudly the subtitle above it says "no rankings". Dots
  carry rhythm without carrying a score: you can see that Maya trains Monday
  and Thursday and that Sam has had a quiet week, and there is no number to be
  behind on. The only live signal is **in today**, which is presence, not
  performance. **There is no weight, no volume and no ranking anywhere in
  it, and the database has no column for one** — the restraint is enforced by
  the schema, not by the UI remembering to leave it out. Absent entirely when no
  backend is configured: the join form does not appear, and the screen says what
  it does not have rather than teasing it.
- **Crew photo** (`CrewPost`) — a dialog, and it behaves like one: focus
  trapped, the app behind marked `inert`, focus returned to the thumbnail on
  close. It renders into the device element rather than the viewport, so on a
  desktop it stays inside the 390px phone instead of taking over the browser
  window — a `fixed inset-0` overlay is the easiest way to accidentally break
  the one rule this layout exists to keep. A photo, who took it, a like and a
  reply. No counts except how many people liked a picture.
- **Motivation card** — their answer to "why do you lift", quoted verbatim in
  `statement` at 26px. It moves: on an ordinary day it sits below the primary
  action, and after a gap of a week or more it comes up above everything and
  gains one line, "Still true. The gap does not undo it." The model may never
  rewrite the quote. Improving on how someone phrased their own reason is the
  fastest way to make it stop being theirs, and the whole mechanism depends on
  it still sounding like them.
- **Arrival** — what the app says when you open it, once a calendar day. The
  sibling of the comeback beat and built to its measurements: centred column,
  bull at `hero`, tap to skip, auto-advance, then a fade into a Today that
  rises rather than cuts in.

  A training day and a rest day are told apart by **how they move, not by what
  colour they are**. Training arrives from below and braces, and the bull nods;
  rest comes down and lands, holds 2800ms instead of 2400, and the bull stays
  still, because a mascot bouncing about a day off is the app pretending it is
  an event. Giving the rest day its own field was the obvious alternative and
  was refused: there are two drenched screens in this product and spending that
  scarcity on the most frequent moment in the app would cost Welcome and the PR
  both of theirs.

  Every line comes from the existing `voice.ts` pools — `greet`, `rest`,
  `first`, `return` — and no new copy was written for it beyond the rest day's
  forward line, "Next one's Thursday.", which exists so a rest day points at
  the next session instead of reading as a closed door. It is left out when the
  schedule cannot name one; a shrug is worse than silence.

  **When it stays quiet is the feature**, and it lives in `lib/arrival.ts`
  under test rather than in the component:
  - Once a day, on the date, so someone reopening the app between sets pays for
    it once at most.
  - Never under `prefers-reduced-motion`. Motion is the whole substance here;
    without it there is nothing left but a delay.
  - Never before the plan is hers (`!planChosen && sessions.length === 0`). The
    home screen already refuses this — `placeDays` invents a schedule nobody has
    agreed to, so a Thursday signup was being told to rest before she had done
    anything — and the refusal has to hold harder here, where it would be the
    first thing the app ever said.
  - Never a rest day for someone with nothing logged. A rest day is only good
    news to somebody who has trained; to anyone else it is the app opening with
    a reason not to start.
  - A welcome back said here means `Comeback` stands down for the day. One
    welcome, at the door rather than again on the way to the bar.

- **Bull** — the mascot, from `/public/mascot.png`. The 2026 drawing: a
  closed, easy smile rather than the 2023 grin, softer linework, filled eyes.
  Its artwork ratio is **531 / 634 = 0.8375**, and `Bull.tsx` holds that as a
  constant — get it wrong and every `<Bull size={n}>` stretches. The previous
  bull is kept at `art/mascot-2023.png` and the untouched 2026 source at
  `art/mascot-source-2026.jpeg`. Both moved out of `public/`, which is the
  deployed web root: a source file sitting there is publicly downloadable and
  ships on every deploy while no screen ever asks for it, and there was about
  a megabyte of that. Provenance stays in git and out of the build.

  The source arrived as a JPEG with a transparency checkerboard *painted into
  the pixels*, so the background had to be cut rather than simply used. It was
  removed with a flood fill from the canvas edges, not a brightness threshold:
  the horns sit at lightness 0.75 and the checkerboard at 0.79, so any
  threshold that caught the background also ate the horns. A fill cannot reach
  them because they are enclosed by dark outlines. Two other screens build
  their own `<Image>` instead of using `<Bull>` — the coach bubble and Welcome —
  and both carry the ratio independently.

  **His size is a scale, not a number typed per screen.** `BULL` in `Bull.tsx`
  holds four steps about 1.25 apart, matching the type ramp, named for the job
  rather than the pixels: `inline` 72 (beside her reason), `speak` 96 (next to
  a bubble that carries the words), `companion` 120 (carrying an empty state on
  his own), `hero` 152 (Welcome, and a personal record). There were ten
  hand-typed widths before this — 206, 180, 168, 132, 120, 112, 104, 96, 72 —
  which is not a scale, it is ten decisions that happened to land near each
  other. `hero` came down from 206, where he was 53% of a 390px screen and
  pushed the wordmark and the name field down it; the 2026 silhouette is denser
  than the 2023 one, so the same number reads larger than it did.

  He now appears on **eight** screens, not three: Welcome, the PR, the coach
  moment, the finished session, beside her reason on a training day, the first
  run, a rest day, and a crew that is still just her. The rule that governs it
  has not changed — he turns up where there is something to react to — but
  "you did not train, and that is fine" turned out to be one of those things,
  and it is the sentence this whole product argues for. He stays off the
  ordinary mid-week home screen with a plan already on it, where he would be
  decoration.

**Motion.** Ease-out-quart, 150–260ms, **transform and opacity only, and that
includes progress bars.** Both filling bars animated `width`, which lays the
page out again on every frame; they animate `scaleX` from `origin-left` instead.
(Scaling does squash a `rounded-full` cap horizontally — invisible at the 8–12px
these bars stand, and the reason to check rather than assume.) `rise` on newly
promoted content, `nod` on the bull — the one place motion is allowed to be
expressive. Under `prefers-reduced-motion` the bull swaps pose instead of
animating.

**Nothing animates on its own; motion answers a tap.** This is the rule the rest
of the vocabulary is measured against, and it is what keeps a product used
mid-set from spending the user's time on itself. It has exactly two exceptions,
and both of them are moments where the app is the one speaking because nothing
has been tapped yet: the boot screen, and the daily arrival beat. Everywhere
else a screen either answers a finger or stays still. The tab wrapper carries
`rise` only once it has already rendered a different tab, and it stands down
entirely for a screen that brings its own entrance.

**A screen may assemble; it may not perform.** `.stage` gives a screen a
top-down entrance out of `--stagger` set once on the screen and `--step` set
once per block, so the order lives in the markup rather than in a pile of
hand-typed delays. The whole of Today is on screen inside 500ms and every block
is doing the same 10px the rest of the app does. Two rules keep it from
becoming a performance: nothing waits on a scroll position, and nothing that
answers a tap is ever staged. The second one is why `.stage` is a class of its
own rather than a line added to `.rise`. Custom properties inherit, so a block
carrying `--step` passes it to everything inside it, and two of the panels
inside Today's staged blocks are `.rise` elements that open on a tap. Folding
the delay into `.rise` would have put a 160ms pause between a finger and an
answer, which is the exact failure this vocabulary exists to prevent.

- `veil` + `rise` — a dialog arriving, in two parts. The covering surface fades
  at `quick` and the column it carries rises at `standard`. Decomposed because
  translating the covering surface itself uncovers a strip of the screen
  underneath along one edge for the length of the animation: a seam where there
  should be a sheet.
- `from-earlier` / `from-later` — a month arriving from the direction asked for.
  Months run oldest-left, so ← brings the new month in from the left and → from
  the right, name and grid together on one key. Back and forward used to look
  identical, which on a calendar loses the entire content of the gesture. A jump
  out of the year view has no direction and so gets none.
- `boot-in` + `breathe` — the boot screen, in two acts. The mark rises and
  grows the last 8% into place over `deliberate`, the wordmark follows it at
  160ms, and at 900ms the mark starts to breathe: 2.8s a cycle, 2.5% of travel,
  forever. A breath rather than a spinner, and the difference between them is a
  claim about time. A spinner says the wait is long enough to be worth watching;
  the honest length of this one is usually a flicker, so a spinner here would be
  a progress bar for progress nobody can see. A breath says only that the thing
  on screen is alive, and promises nothing about when it stops, which is the
  only promise a screen that cannot see the network is in a position to make.
  `breathe` carries the one curve in the system that is not `ease-out-quart`: a
  cycle is not arriving anywhere, and easing out of both halves of it produces a
  twitch instead of a breath.
- `settle` + `depart` — the arrival beat. `settle` is `rise` turned over: down
  and landing at `deliberate` rather than up and bracing at `standard`, which is
  what breathing out looks like against what getting ready looks like. `depart`
  is the exit, at `quick`, and it is the second of the two animations that keep
  `forwards` — it ends at nothing, so handing the element back to its own styles
  would put it straight back on screen.
- **A rest day and a training day are told apart four ways, and not one of them
  is a colour.** Direction: training comes up, rest comes down. Tempo: training
  steps at 60ms on `standard`, rest at 140ms on `deliberate`. The bull: he
  braces on a training day and is still on a rest day, because nothing is being
  asked of anybody and a mascot bouncing about a day off would be the app
  pretending it is an event. And what the screen is of: a training day names the
  day ("Push day", not "Today") and points at it, while a rest day looks the
  other way and draws the week already banked, one session at a time, which is
  this product's whole argument said as a picture instead of a sentence. The
  tempo carries past the beat into the home screen behind it, so the two read as
  one gesture rather than two features. Giving the rest day a field of its own
  was refused: there are two drenched screens in this system, and spending that
  scarcity on the most frequent moment in the app would cost Welcome and the PR
  both of theirs.
- `cell-in` — the consistency grid drawing itself, staggered 26ms per week,
  oldest first. **Only the days she trained animate.** The lattice is already on
  screen and stays put: an app whose whole argument is that a gap is not a
  failure cannot then spend a third of a second drawing attention to every gap.
  No overshoot — the over-then-settle belongs to `stamp` and to one event, a set
  going down.

**Entrances fill `backwards`, never `both`.** A retained `transform: none`
computes to an identity matrix rather than to `none`, and an identity matrix
still makes the element a containing block for `position: fixed` descendants,
permanently, after the animation is long over — which pins a full-screen overlay
to that wrapper instead of the viewport and scrolls it away. `backwards` holds
the first keyframe through any delay and then hands the element back to its own
styles. `ring-pulse` and `depart` are the exceptions and keep
`both` / `forwards`: both end at `opacity: 0`, so reverting would put the thing
back on screen.

**Reduced motion resets delays, not just durations.** Collapsing the duration
alone leaves a staggered entrance holding its later elements at `opacity: 0` for
the length of the delay, which turns the grid's fill into twelve columns
appearing one after another with the smoothness taken out — the worst of both.

**The steppers stay still, deliberately.** They are the fastest-repeating control
in the product and reaching a working weight is tens of taps; an animation on
the value is the one place where motion would cost the thing the whole app is
built around. The controls already answer with `active:bg-line`, and the figure
is tabular so it does not jitter as it climbs.

**Copy.** Plain, on the user's side, never scolding. Empty states teach what the
screen will become rather than apologising for being empty. Never claim a number
you cannot back: no "you beat it by 70 lb" on a first session, when there was
nothing to beat.

## Do's and Don'ts

**Do**

- Give every screen exactly one `action` fill, in the same place.
- Move up the ground ladder to raise something.
- Let the bull speak when there is something to react to.
- State a streak in weeks, plainly. A missed day is not a failure state.
- Keep numbers tabular so columns don't jitter.
- Write the true number: if the flow is two steps, don't say five.
- Give every control a 44px hit area even when it is drawn smaller. The `.tap`
  utility adds padding and subtracts the same amount in margin, so the target
  grows and the layout does not move — and it floors `min-width` and
  `min-height` at 44px outright, because padding alone only guarantees the
  height. "Edit" is 27px of text and landed at 43px wide with 8px either side.
  This app is used one-handed, mid-set, with wet hands; an under-sized target is
  not a technicality here.

**Known deviation**

The consistency grid's *missed* cells sit at 1.44:1 against the card, below the
3:1 that WCAG 1.4.11 asks of meaningful graphics. It is deliberate and it is the
one place the system knowingly trades a checkbox for the thesis. The information
in that grid is the `done` green — trained days, at 7:1 — and the missed cells are the
substrate the green sits on; raising them to 3:1 makes every skipped day as loud
as every completed one, in an app built for people who quit six others that
shamed them for a gap. A screen-reader summary carries the same counts as text.
Revisit if user testing shows the lattice is genuinely unreadable.

**Don't**

- **Don't put two `action` fills on one screen.** The second one costs the first
  its meaning. The coach screen broke this for a while with three `action`
  markers beside an `action` button; the markers are `dim` now. A marker is not
  an action, so it does not get the action colour.
- **Don't use red for anything the user did.** There is no error colour for a
  missed workout. `fault` exists, but it belongs to the software: a failed save,
  a dropped sync, an import that would not parse.
- **Don't add a side-stripe border** — a coloured `border-left` on a card, row,
  or callout. Use a leading marker, a full border, or nothing.
- **Don't add a nav item that points at an unbuilt screen.** The tab bar exists
  now — Today, Calendar, Progress, Crew — and every tab leads somewhere real.
  A nav pointing at nothing is the exact bug the 2023 hi-fi was criticised for.
  It is hidden during a workout: mid-session there is one thing to do.
- **Don't nest cards**, and don't reach for a card grid when a list will do.
- **Don't use the display face for UI labels, buttons, or form controls.**
- **Don't stretch the app past 390px.** There is no tablet layout and no desktop
  layout.
- **Don't gamify.** No points, badges, levels, flames, or streak-shaming. The
  reward is being seen accurately.
- **Don't let the model choose a number.** It proposes constraints and, in the
  lift picker, one id from a shortlist the server built. Anything outside the
  allowed enum or the shortlist is discarded and logged, and a suggestion
  sentence containing a digit is thrown away whole. The rules engine states
  every number in this product.
