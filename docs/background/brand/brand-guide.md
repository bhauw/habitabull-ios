# HabitaBull Lifting — Brand Guide

Built from the shipping app on 2026-09-03, not from a blank page. Everything
here is either already in the product or is a decision made to close a gap the
audit found. Values are real and measured.

This guide is a merge of two passes over the same app. Sections 6–9 are carried
forward unchanged from the earlier pass (preserved in `_prior-session/`). The
mark, the colour system and the type scale are revised — see §2.

---

## 1. The thesis

**Habit infrastructure is the product.** Most people quit by week three, and
conventional gym apps let them. Every brand decision below is downstream of one
question: does this help somebody come back on the day they would rather not?

That is why nothing is red, why the celebration is the whole screen inverting
rather than a badge, and why a missed day is drawn as absence and never marked.

---

## 2. What the audit found

Kept, because it was already right:

- The **ground ladder** — depth by climbing four surfaces, zero shadows.
- **Action discipline** — one action per screen, never two, text on it always dark.
- **No red for anything a person did.** The strongest identity decision in the product.
- **The voice.** The most distinctive asset, and the one that was undocumented.
- `line-strong` at `#6A788F`, which measures **3.00:1 on `raise`** — the tightest
  surface it ever sits on. That value was engineered, not picked.

Fixed in this pass:

- **The two loudest colours were framework defaults.** `#F97316` and `#22C55E`
  are Tailwind v3's stock `orange-500` / `green-500`. In OKLCH they sit at
  chroma 0.187 and 0.192 against the brand cyan's 0.043 — about 4.5x. All three
  are already matched in lightness (74.5 / 70.5 / 72.3%), which is why the
  palette works at all; the chroma gap is why the orange read as imported. The
  replacements sit at 0.100–0.118, roughly 2.5x the cyan.
- **The mark did not survive reduction.** The previous horns-only mark curled
  both tips inward and let the bases meet at centre. Rendered below 48px the
  pair fused into a single bowl and read as a grin. It was shipping as the
  favicon, the app icon and the maskable icon. See §3.
- **Nineteen type sizes** in use where nine do the work.
- There was **no fault colour at all**, which left a failed save with nothing
  to say. Distinct from a missed workout — see §4.

Carried forward from the earlier pass: ten radii consolidated to four, a motion
scale, layout and mascot-size tokens, the OG image and `openGraph` metadata.

---

## 3. The mark

A bull's head, front-on. The skull is one mass on the vertical axis; each horn
leaves it at the widest point and sweeps outward, then turns up to a point.
One horn is drawn and mirrored about `x=50` in a `0 0 100 80` viewBox.
`mark.svg` uses `fill="currentColor"` so it inherits.

**Why the tips point up and out.** The superseded mark
(`mark-v1-superseded.svg`) pointed them inward and closed the gap at the
bottom. That construction was tested at 112 / 48 / 32 / 24 / 16px and failed
everywhere below 48: the two horns merge into one continuous curve and the form
reads as a smile. The negative space it relied on to imply the head is the
first thing rasterisation destroys. Outward, upward tips keep two separate
silhouettes at every size, and a drawn skull holds the centre so the gap can
never close.

It is symmetric although the mascot's three-quarter view is not: a stamp has to
be square-on or the asymmetry reads as an error once it is small.

**Two cuts, and they are not the same drawing.**

| File | Use | Why |
|---|---|---|
| `mark.svg` | 25px and above | Full sweep, tapered tips |
| `mark-reduced.svg` | 24px and below | ~40% more horn mass, shorter sweep, larger skull |

Below about 24px the primary's horn taper drops under one device pixel and the
tips grey out. The reduced cut is drawn for that size rather than scaled into
it. Above 24px it reads as blunt. **Clear space** — half the mark's height on
every side. **Minimum size** — 16px, using the reduced cut, verified by
rasterising to a 16×16 grid and magnifying.

**Never**: outline it, add a gradient, rotate it, put the cream `horn` colour
on `action` (1.49:1), or use it where the full mascot belongs. The mark is for
small and cold surfaces; the mascot is for warm ones.

### Small-scale assets

| Asset | Size | Field | Mark |
|---|---|---|---|
| `icon-512.png` / `icon-192.png` | 512, 192 | `action` | `ground`, 62% width |
| `icon-maskable-512.png` | 512 | `action` | `ground`, 44% — inside Android's safe circle |
| `apple-touch-icon.png` | 180 | `action` | `ground` |
| `favicon-32.png` / `favicon-16.png` | 32, 16 | `action` | `ground`, **reduced cut** |
| `og.png` | 1200×630 | `ground` | `horn` + wordmark, all inside a 120px safe zone |

`action`, not cyan, for the icon: it is the most ownable colour in the system
and unmistakable at 60px on a home screen full of blue apps. Dark-on-action is
5.89:1. The cyan stays as the Welcome field and the threshold state — see §4.

---

## 4. Colour

Strategy: **restrained**. Tinted neutrals carry the surface; one accent works.
Two screens invert the whole field, and the inversion *is* the event.

| Role | Token | Value |
|---|---|---|
| Deepest well | `deep` | `#0E1013` |
| App field | `ground` | `#16181D` |
| Raised once | `card` | `#1F232B` |
| Raised twice | `raise` | `#2A2F39` |
| Hairline | `line` | `#333A45` |
| Control boundary | `line-strong` | `#6A788F` |
| Primary text | `fg` | `#F4F6F7` |
| Secondary text | `dim` | `#9AA3AE` |
| The one action | `action` | `#D57E5C` |
| Action, pressed | `action-press` | `#C27151` |
| Brand memory, secondary action, threshold | `cyan` | `#8EB4BD` |
| Done, and only done | `done` | `#6BB88D` |
| System fault | `fault` | `#D9746D` |
| The mark | `horn` | `#B8B898` |

**Nothing is red for anything a person did or didn't do.** There is no error
colour for a missed workout. The users this is for have already quit apps that
treated a gap as failure.

`fault` is the narrow exception and it is not that. It marks a fault in the
*software* — a save that failed, a sync that dropped, an import that would not
parse. It is kept in the oxide family so it belongs to the set rather than
arriving as a browser-default red, and it must never appear on the calendar,
the consistency grid, or any surface describing training behaviour.

**Cyan is a threshold, not an accent.** It marks arrival and completion —
Welcome, a personal record, a finished session — and comebacks in the grid.
Making it the whole field is the strongest gesture in the system precisely
because the rest of the product never does it.

`action` is a **fill, not a text colour**. On `raise` it measures 4.45:1, under
body AA. If it must be text it goes on `ground` or `card` only.

### Contrast, measured

| Pair | Values | Ratio | Verdict |
|---|---|---|---|
| `fg` on `ground` | #F4F6F7 on #16181D | **16.38:1** | AA text |
| `fg` on `card` | #F4F6F7 on #1F232B | **14.53:1** | AA text |
| `dim` on `ground` | #9AA3AE on #16181D | **6.95:1** | AA text |
| `dim` on `card` | #9AA3AE on #1F232B | **6.17:1** | AA text |
| `cyan` on `ground` | #8EB4BD on #16181D | **7.96:1** | AA text |
| `cyan` on `card` | #8EB4BD on #1F232B | **7.06:1** | AA text |
| `done` on `ground` | #6BB88D on #16181D | **7.50:1** | AA text |
| `done` on `card` | #6BB88D on #1F232B | **6.65:1** | AA text |
| `ground` on `action` | #16181D on #D57E5C | **5.89:1** | AA text |
| `ground` on `action-press` | #16181D on #C27151 | **4.88:1** | AA text |
| `ground` on `cyan` | #16181D on #8EB4BD | **7.96:1** | AA text |
| `fault` on `ground` | #D9746D on #16181D | **5.64:1** | AA text |
| `fault` on `card` | #D9746D on #1F232B | **5.00:1** | AA text |
| `line-strong` on `card` | #6A788F on #1F232B | **3.52:1** | AA non-text |
| `line-strong` on `raise` | #6A788F on #2A2F39 | **3.00:1** | AA non-text |
| `horn` on `ground` | #B8B898 on #16181D | **8.75:1** | AA text |
| `action` on `raise` | #D57E5C on #2A2F39 | **4.45:1** | non-text only |
| `horn` on `action` | #B8B898 on #D57E5C | **1.49:1** | decorative only |

`line-strong` is stated per surface because a boundary token that only clears
3:1 on the darkest ground is failing everywhere else.

Regenerate this table with:

```bash
node ~/.claude/skills/brand-identity/scripts/contrast.mjs --grid "#16181d,#1f232b,#2a2f39" "#f4f6f7,#9aa3ae,#8eb4bd,#6bb88d,#d9746d"
```

---

## 5. Typography

Two widths of one superfamily — same skeleton, same terminals, which is what
stops the condensed headline looking borrowed. Both from Google Fonts.

| Role | Family | Weight | Leading |
|---|---|---|---|
| `.display` | Barlow Condensed | 700 | 0.88, uppercase |
| `.statement` | Barlow Condensed | 700 | 0.95 |
| `.aside` | Barlow Condensed | 500 | 1.15 |
| `.head` | Barlow | 600 | 1.4 |
| Body | Barlow | 400 | 1.5, max 65–75ch |
| `.label` | Barlow | 600 | 0.1em tracking, uppercase |
| `.tabular` | Barlow | — | `tabular-nums` on every logged figure |

### The scale

Nine steps, down from nineteen ad-hoc pixel values. Built around what was
already load-bearing rather than imposed on top — 15px and 17px carried 206 of
roughly 290 call sites and are untouched. The rest collapse neighbours that
were doing one job with three values.

| Token | px | Replaces | Role |
|---|---|---|---|
| `micro` | 11 | 11 | `.label` eyebrows |
| `caption` | 13 | 12, 13, 14 | meta, small buttons, legends |
| `body` | 15 | 15 | the default |
| `emphasis` | 17 | 16, 17 | primary button, list emphasis |
| `head` | 20 | 19, 20, 22 | section heads |
| `title` | 26 | 24, 26 | card titles |
| `display` | 32 | 30, 34 | screen headlines |
| `figure` | 44 | 40, 42, 44 | the counted thing |
| `hero` | 56 | 52, 54, 56 | timer, PR, welcome wordmark |

**The wordmark is `.statement`, not `.display`.** The display face uppercases,
and "HABITABULL" throws away the capital B in the middle of the name, which is
the identity and not a styling accident. **Lifting** sits under it in `.head`
at 15px tracked to 0.34em, so the two read as one lockup.

---

## 6. Motion

One curve — `cubic-bezier(0.25, 1, 0.5, 1)` — and four durations: instant 90,
quick 150, standard 220, deliberate 300.

**Transform and opacity only, and that includes progress bars**, which scale
from `origin-left` rather than animating width. Nothing animates on its own;
motion answers a tap. Under `prefers-reduced-motion` every duration is 0 and
the bull swaps pose instead of nodding.

---

## 7. Voice

**Encouraging, not a cheerleader. Plain, not clinical. On your side, not in
your face.**

- We are **direct**, not blunt. "Rest is part of progress." not "No workout logged."
- We are **warm**, not cute. "Nobody else is in this." not "You've got this! 💪"
- We are **honest**, not brutal. "Comebacks are counted on purpose." not "You missed 4 days."

Rules:

- **Never claim a number you cannot back.** No "you beat it by 70 lb" on a first session.
- **Never scold.** Mistakes are written as observations: "Hips sagging toward the floor," not "Don't let your hips sag."
- **Banned:** streak-shaming, guilt, exclamation-stacking, "crush it", "beast mode", "no excuses", any hustle framing.
- **Empty states teach what the screen will become** rather than apologising for being empty.
- **Her own words are never rewritten.** The model may not improve on how somebody phrased their own reason.

Real strings, before and after:

| Before | After | Why |
|---|---|---|
| "Nothing scheduled today. Rest is part of it." | "Nothing here. Rest is part of progress." | Rest is not a consolation prize |
| "1 this week / not yet this week" | a week of dots | A column of counts is a leaderboard |
| "Set your training days and time in setup" | "Pick your training days in setup" | It never needed the time |
| "Something went wrong." | "No crew backend configured." | Say which thing |

---

## 8. Components

| | Rule |
|---|---|
| Buttons | One shape: the pill. 56px full-width or a 40px chip. Four skins. `active:scale-[0.985]` |
| Cards | `card` on `ground`, 16px radius, 18px padding. **Never nested** |
| Inputs | `raise` well, 12px radius, `focus:ring-2 ring-cyan` — never `outline-none` alone |
| Steppers | 56px circular controls at the outer edges. The value is tappable and typable; the keyboard is opt-in |
| Tap targets | 44px floor on both axes, enforced by `.tap`; 56px for primary |
| Elevation | None. Depth is the ground ladder |

---

## 9. Imagery

The mascot is not decoration and cutting him costs the product its retention
mechanism. He appears where there is something to react to — a finished
session, a new best, a comeback, a rest day — and never on an ordinary
mid-week home screen with a plan already on it.

Sizes are a scale: `inline` 72, `speak` 96, `companion` 120, `hero` 152.
Artwork ratio 531/634 = 0.8375, held in one constant.

Progress photos are the user's own and are never filtered, cropped to a
template, or shown beside anybody else's for comparison.

**Never**: stock gym photography, barbell-and-chalk texture, anatomical
diagrams, flexing silhouettes, before/after pairs.
