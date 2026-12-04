# Review of Claude's return-journey design

Reviewed September 30, 2026 against spec commit `b853be6` in `~/Desktop/habitabull`. Implementation observations refer to the working tree inspected during this review, which contains ongoing changes. These are review notes, not edits to Claude's spec or app. No runtime tests were run.

The return question, session-only changes, preview, and preservation of logged work are the right foundation. I recommend the following changes before implementation planning.

## Answers to the three questions

**Rest: do not make the cut more aggressive.** I would remove automatic rest halving as the preferred first option. Present work-based shortening alongside an optional rest edit, retaining the user's existing rest by default. Rest affects the training experience; preserving the number of sets does not make the session equivalent. A small randomized study of 21 trained men found different strength outcomes with one versus three minutes of rest over eight weeks. It does not establish the right rest duration for every user or a single shortened session, but it contradicts treating rest as free time to remove. [Primary study](https://pubmed.ncbi.nlm.nih.gov/26605807/).

Suggested copy: **“What would you like to shorten?”** Options show estimated time for **Main lifts**, **Fewer sets**, and **Edit rest**. The last option is a user choice, not a claim that halving is appropriate for everyone. Do not describe a 30-second floor as a validated minimum.

**Resume after three weeks: make it an explicit choice, with no automatic selection.** Keep progression policy out of this change. Rename the action **“Use planned workout”**, with the planned exercises, sets and targets visible before starting. Offer Shorter and Adjust at the same decision point. An inactivity gap alone should not invent new loads, and a shorter workout should not be labeled a validated return-to-training prescription. Separately validate a future return-load policy with the progression owner.

**Undo: keep it available for the unfinished session.** A user can regret a change after logging several sets. Use **“Undo last adjustment”** and define that it reverses only the latest adaptation, preserves subsequent actual logs, and does not erase unrelated manual edits. Persist the reversible state through reload/resume; component state alone does not meet that lifetime. End the affordance on Finish, not when navigating away or crossing midnight. Multiple adjustments and subsequent routine edits need explicit behavior.

## Implementation contracts to tighten

### 1. Existing mergeRebuild is not sufficient for undo after logging

Spec section 3 cites `lib/engine.ts:753`. The inspected helper preserves the entire current exercise if any of its sets are logged, then excludes the corresponding exercise from the restored plan.

Reproduction to add to the planned tests:

1. Original squat has three unlogged sets.
2. Shorten it to one set.
3. Log that set.
4. Undo the shortening.

Calling the current helper with the adapted session and the original plan retains the one-set squat and excludes the three-set original. The two remaining planned sets do not return. It also moves logged exercises ahead of all untouched ones, so it does not establish the spec's promised order restoration.

Specify reconciliation at the set level, with stable identity or an explicit matching policy. Preserve logged values, add back the appropriate unlogged work, and define the order. If work was logged on a replacement exercise, retain it as actual work and make any restored original exercise visible rather than silently implying it was completed.

### 2. Mark work-based trims as temporary adaptations

The inspected `rememberLineup` at `lib/engine.ts:474` skips routine writes when `session.adapted` or `session.freestyle` is true. Otherwise Finish can carry the shortened lineup and set counts into routines, the day library, and saved workouts.

Require the trim to carry the temporary-adaptation marker through Finish. Undo should restore prior adaptation metadata only where appropriate; it must not clear an equipment constraint that existed before the trim. Tests should compare routines, day library, saved workouts and profile before and after a trimmed workout is finished.

This guard prevents plan persistence changes. It does not prove progression is unchanged: actual logged history still feeds `nextTarget`. Keep that separate dependency explicit and coordinate with the audit-fix owner.

### 3. Shorter must actually shorten

`REST_MIN` is 15 seconds in the inspected engine. The proposed floor would turn an existing 15-second rest into 30 seconds. A 30-second rest produces no saving. Do not offer either result as shorter.

Also resolve these cases:

- A one-exercise workout with several unlogged sets can be shortened. The current test wording “one-lift session that cannot be cut at all” needs a one-set qualification.
- An all-accessory workout must not produce an empty “main lifts” plan. Hide that option or give a concrete fallback.
- A partially logged exercise with two completed sets cannot become “one set.” Keep both completed sets and specify what remaining work is removed.
- Mid-session estimates should show remaining time, retain elapsed work, and define whether an active rest timer is preserved. Prefer leaving the current countdown intact and applying a rest change to future intervals.
- Hide duplicate/no-change options. If none meet the requested time, state the available estimate honestly.

### 4. Make recovery tests cover undo's promised lifetime

Add cases for reload, navigation away and back, two sequential adaptations, a manual set correction after adaptation, a started timer, an old unfinished session resumed the next day, and Finish. Preview must have no mutation. Undo must preserve actual logged data and use the latest state rather than overwriting it with an old snapshot.

## Coordination

Claude retains ownership of the return screen, shortening, previews, undo, training logic, session persistence and their app integration. This review changes none of those files. The complementary proposal is [editable coach memory and evidence-based suggestions](2026-09-30-coach-memory-proposal.md); its integration follows completion of this work.
