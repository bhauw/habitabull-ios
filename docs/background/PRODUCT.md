# HabitaBull Lifting

**Register:** product

## Product purpose

A gym companion for people who keep losing the lifting habit by week three.

The research conclusion that governs every decision: **habit infrastructure is
the product.** Most people quit, and conventional gym apps let them. Retention is
the unsolved problem here, not workout programming. Anything that competes with
the habit loop for attention is wrong, however impressive it is.

Originated as an NYU IMA UX Studio project (Fall 2023) by Lucy Liu. Designed and
researched in full; this is the first build.

## Users

Weightlifters aged roughly 15–35. Three behavioural archetypes came out of six
in-person interviews across lapsed, active, and new-to-fitness cohorts:

- **The Competitor** — motivated by beating other people
- **The Organizer** — motivated by structure and tracking
- **The Self-Disciplinarian** — motivated by personal standards

All three hit the same friction regardless of experience level.

## Research findings that are settled

Do not relitigate these. They came from an audit of 6 fitness apps, a study of
sobriety apps, and 6 interviews.

1. **Log first, set goals later.** The original prototype opened on goal-setting.
   It tested badly. People want to log a workout before they will set a goal.
   The app opens on logging.
2. **Logging must survive mid-set.** More than a few seconds with one thumb and
   it will not get used. This is the single hardest constraint in the product.
3. **Progress must be visible over time**, not just today's session.
4. **Workouts adapt** to level and available equipment.
5. **Community/accountability layer** matters, but needs accounts. Not in v1.
6. Users rejected: slow logging, generic routines, no beginner guidance on form
   or pacing, ads and paywalls unrelated to lifting.

## The mascot is not decoration

A grinning grey bull carries the voice. Strong, a little stubborn, on your side.
Friendly without going soft, energetic without shouting at you.

He is the reason skipping a workout feels like letting someone down. He earns a
reaction on a PR. He does real UX work, and cutting him would cost the product
its retention mechanism. Use `/public/mascot.png` — the eyes and teeth are filled
in that file. The Figma copy has transparent eyes and smile; never source him
from there.

Tagline: *Unleash Your Inner Bull, Your Habit-Building Fitness Partner.*

## Tone

Encouraging without being a cheerleader. Short. Second person. The bull talks
like a training partner who has seen you skip before and is not going to make a
speech about it.

Never: streak-shaming, guilt, exclamation-stacking, hustle-culture language,
"crush it", "beast mode", "no excuses".

## Anti-references

- **Generic dark-mode fitness SaaS** — neon-on-black, hero metric, gradient
  numbers. The category reflex, and the deck explicitly critiques these apps.
- **Nike Training Club / Strava polish** — high production, low personality.
- **Telehealth light-mode** — the exact failure mode Lucy already hit and fixed
  in Driftwood: light mode reads as productivity software, and a leisure activity
  should not feel like a task you owe.
- **Duolingo-style aggressive gamification** — the bull is a partner, not a
  guilt engine.

## Strategic principles

- The habit loop outranks every feature. If a screen does not serve returning
  tomorrow, it is v2.
- AI is an enhancement layer, never a dependency. The app is fully usable with
  zero AI, offline.
- Deterministic rules own all programming (sets, reps, load, progression,
  deload). A language model never chooses a number.
- Speed is a design value, not an engineering one. Logging is the product.
