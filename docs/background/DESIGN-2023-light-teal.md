# HabitaBull — Design

The 2023 Figma hi-fi brand guide is the source of truth for how this looks. The
deck (slides 32–40) is the source of truth for what it does. Where the two
disagree about appearance, the Figma wins.

## Color strategy: Committed, teal throughout

Register is **product** — design serves the task — but this app does not get the
Restrained treatment. The brand guide grounds every screen in `#8eb4bd`, and
that single calm colored field *is* the product's argument: this is a training
partner, not a performance dashboard. Dropping to a white ground on the logging
screen, which an earlier pass did, breaks the guide and makes the app feel like
two different products stitched together.

So: one teal field everywhere, with one exception.

- **Teal field (`--teal`)** is the ground on every screen but one.
- **Light teal (`--teal-soft`)** raises anything you can touch or read a number
  from — cards, exercise rows, the active set, chips.
- **Paper (`--paper`)** is the third step up, reserved for the control you are
  meant to press right now: stepper wells, the Done button.
- **Ink / maroon (`--ink`)** is text, and it is the ground for exactly one
  screen: the finish celebration. That inversion is what makes finishing feel
  like an event without adding a single confetti particle.

Contrast on the logging screen comes from that three-step light ladder — teal →
teal-soft → paper — not from switching grounds.

Deliberately not the category reflex: fitness apps default to dark mode with a
neon accent, and the second-order reflex (avoid dark, so go stark white and
Swiss) is just as tired. This is a light, dusty, slightly unsaturated teal.

### Tokens

| Role | Hex (source) | OKLCH |
|---|---|---|
| Field | `#8eb4bd` | `oklch(74.5% 0.043 213.8)` |
| Raised | `#c1d4d9` | `oklch(85.7% 0.022 215.3)` |
| Ink / celebration ground | `#361a22` | `oklch(26.0% 0.046 2.4)` |

Derived, all tinted toward the brand hue. No pure black or white anywhere.

- `--paper` `oklch(96.5% 0.008 215)` — lightest ground, still teal-tinted
- `--teal-deep` `oklch(64% 0.052 213)` — the triangle gradient's far end
- `--ink-soft` `oklch(42% 0.030 5)` — secondary text
- `--line` `oklch(68% 0.030 214)` — hairlines, used rarely
- `--gain` `oklch(58% 0.11 150)` — progress positive, used sparingly
- `--bull` `oklch(58% 0.020 250)` — the mascot's grey, illustration only

## Theme

**Light.** The scene: someone standing between sets in a bright fluorescent-lit
gym, phone in one hand, sweaty, glancing down for four seconds. Dark mode loses
to glare. The screen must be legible at arm's length in bad light, which drives
the contrast floor and the tap-target sizes.

## Typography

Three faces, each with one job. The rule that matters: **the display face never
touches UI labels, buttons, or data.** Product register — a heavy condensed
grotesque on a set count reads as branding where a number should be.

- **`.display`** — Anton, uppercase, line-height 0.9. The wordmark, and nothing
  else. Stands in for the guide's licensed title face.
- **`.statement`** — Montserrat 700, tracking −0.02em, line-height 1.1. Screen
  headlines, goal statements, streak numerals, big figures.
- **`.head`** — Montserrat 600. Buttons, exercise names, anything interactive.
- **`.label`** — Montserrat 600, 11px, tracking 0.12em, uppercase. Section
  eyebrows.
- **Body** — Source Sans 3, substituting for the guide's licensed Adelle Sans.
  Leading 1.55, capped 65–75ch.
- **`.tabular`** — tabular figures on every logged weight and rep so columns do
  not jitter as they increment.

Scale ratio 1.25 minimum between steps.

## Layout

Mobile-first, single column, `max-w-[480px]` centered on larger screens. Screens
are flex columns with the primary action pushed down by `mt-auto`, so the thumb
always finds it in the same place regardless of how much content sits above.

Minimum 48px tap targets, 56px on steppers, 64px on the log screen's Done and on
primary pills.

No card grids. The day list is a list. Cards appear only where a raised surface
is genuinely the affordance: the active set, the streak block, a progress track.
Never nested.

## Components

- **Pill** — the only button shape in the app. Fully rounded, light ground, ink
  text, `active:scale-[0.985]`. `lg` is full-width 64px; `sm` is a 40px inline
  chip. `onDark` inverts it for the maroon celebration screen. Buttons are never
  dark slabs — the guide's "Hooray!" pill sets this rule.
- **Set row** — three states in one component. Inactive is a faded plain line.
  Active raises to a `teal-soft` card with two steppers and a paper Done button.
  Completed collapses to a `teal-soft` pill with a checkmark. The next row
  promotes itself.
- **Stepper** — paper well, 56px ± buttons, value in tabular Montserrat 700.
- **Streak** — a running weekly count, stated plainly. Never a flame, never a
  guilt meter, never "don't lose your streak." Weekly rather than daily, after
  the sobriety-app model: a missed day is not a failure state.
- **Goal triangle** — the guide's SVG polygon, filled from the base up with a
  maroon→teal gradient clipped to percent. Measured from where you started, not
  from zero, so a slow week never subtracts.
- **Bull reaction** — mascot plus one short line, on completion and on a PR.
  This is the retention mechanism; the data is not.

## Motion

- Ease-out-quart, 150–260ms. No bounce, no elastic.
- Transform and opacity only.
- `rise` on newly promoted content, `nod` on the bull. The bull's reaction is the
  one place motion is allowed to be expressive.
- Respect `prefers-reduced-motion`: the bull swaps pose instead of animating.

## Copy

Plain, on the user's side, never scolding. Empty states teach what the screen
will become rather than apologizing for being empty — "First one logged. Come
back and this becomes a line." Form mistakes are written as observations, not
corrections, because someone reading them mid-set is already unsure.

Numbers are never claimed that cannot be backed: no "you beat it by 70 lb" on a
first session, when there was nothing to beat.

---

**Superseded 2026-08-31.** This is the light-teal direction as it was written,
and as the app was actually built on 2026-08-30. It was replaced by the charcoal
system in `DESIGN.md` after the palette was measured: `#8eb4bd` on `#c1d4d9`
is 1.45:1 and on white 2.23:1, and the system had no colour that could say
"yes" in an app whose whole loop is did-you-do-it-or-not.

Kept because the argument is worth keeping. The reasoning about registers,
about the three-step light ladder, and about refusing the category's dark-mode
reflex is all still sound; it lost to a contrast measurement, not to taste.
