# HabitaBull native iOS readiness

Assessed October 13, 2026; scope updated October 14. This is a readiness assessment and proposed direction, not an approved implementation specification. No Swift project was scaffolded or app behavior changed during this assessment.

## Recommendation

Build a native SwiftUI app with its workout rules implemented in Swift. The user selected core-first on October 14: workouts, timer, progress, photos, and backups. Reuse the current visual design, mascot assets, exercise content, and behavioral requirements. Crew and remote AI are deferred from the first native release; the web services remain available for the existing web app and future native expansion.

The rewrite should proceed in working milestones, starting with logging and durable storage, and then expanding toward the agreed release scope. Milestones do not automatically exclude existing features from the eventual release. The user confirmed iPhone first on October 13, 2026; an iPad-specific experience and Apple Watch companion are outside the first release. HealthKit remains a separate scope decision.

## Verified starting point

| Item | Finding |
| --- | --- |
| Working app | `~/Desktop/habitabull`, a Next.js/React/TypeScript app |
| Design and research | This `habitabull redesign` folder; current app source takes precedence over dated feature counts in handoff documents |
| Current revision | `444097c`, opening-screen brand composition |
| Existing iOS folder | Capacitor configuration loads `https://habitabull.vercel.app`; it is a wrapper, not a native UI implementation |
| Existing bundle identifier | `xyz.lucyliu.habitabull`; registration and any existing App Store Connect record have not been checked |
| Local toolchain | Xcode 26.6, Swift 6.3.3, iOS and Simulator SDK 26.5 |
| Existing behavior checks | `npm test`: 824 tests passed across 42 files |
| Existing uncommitted work | Untracked `docs/handoffs/` and `fit1.png` in the app repository |

The installed toolchain meets Apple's published requirement for Xcode 26 or later and an iOS 26 or later SDK for uploads. This confirms the development tools, not signing or release readiness. [Apple SDK requirements](https://developer.apple.com/news/upcoming-requirements/?id=04282026a)

## What carries over

| Current source | Native treatment |
| --- | --- |
| `lib/types.ts` | Swift domain models; retain stable exercise/session IDs, legacy optional fields, local workout dates, and explicit completed-set flags |
| `lib/engine.ts`, `lib/templates.ts`, `lib/exercises.ts` | Port deterministic generation, progression, substitutions, and exercise data; use existing tests as the behavior reference |
| `lib/session-memory.ts`, `lib/attendance.ts` | Port resume checkpoints, elapsed-time rules, partial-workout attendance, and completion handling |
| `lib/plates.ts`, `lib/workouts.ts`, `lib/plan.ts`, `lib/day-fit.ts` | Port plate calculation, named workouts, editing, and relationships between saved workouts and days |
| `lib/calendar.ts`, `lib/progress.ts`, `lib/schedule.ts`, `lib/voice.ts` | Preserve calendar/progress calculations, habit cues, and the bull's voice |
| `lib/backup.ts`, `lib/photos.ts` | Native import/export compatible with the existing version-1 JSON envelope, including photo data URLs |
| `components/`, `app/page.tsx` | Rebuild views and navigation in SwiftUI; keep the workflows and content as the reference |
| `app/globals.css`, `public/`, brand files | Carry over current colors, type choices, icons, and mascot states into native assets and style definitions |
| `app/api/generate`, `app/api/crew/[action]` | Keep existing web services; native integration is deferred from core v1 |

TypeScript behavior and test cases are reusable specifications. The client code itself must be translated and verified in Swift.

## Proposed native boundaries

- **Domain:** plain Swift models and pure rules. The model never chooses sets, reps, load, or progression.
- **Storage:** proposed SwiftData local records, with photos stored as files rather than base64 database fields. Keep persistence behind a small interface so engine tests do not depend on SwiftData.
- **Workout state:** save every logged-set change and timer deadline. Restore the correct exercise and remaining time after backgrounding or relaunch. Represent dates explicitly so late-evening sessions keep their workout day.
- **UI:** SwiftUI views for onboarding, Today, session logging, timer, workout editing/library, progress, calendar/photos, and profile. Match the current HabitaBull brand and adapt controls for Dynamic Type and VoiceOver.
- **Services:** native haptics, file/photo selection, timer alerts, and external links. Core v1 has no Crew/AI API client. Future services cannot prevent local logging; keep any Supabase service key on the server.
- **Device features:** native haptics, photo/file pickers, sharing, and optional local notifications. Permission refusal must leave the workout usable. Notification delivery depends on system settings; do not promise exact alerts while the app is suspended. [Apple local notifications](https://developer.apple.com/documentation/usernotifications/scheduling-a-notification-locally-from-your-app)

The [native core specification](~/Desktop/habitabull/docs/superpowers/specs/2026-10-14-native-iphone-core-design.md) proposes iOS 18.0 or later, SwiftData storage, and the current visual direction for final review. Device and core-first scope are confirmed; Swift implementation has not started. [Apple persistence documentation](https://developer.apple.com/documentation/swiftdata/preserving-your-apps-model-data-across-launches)

## Migration details that need explicit coverage

1. A native app cannot directly read Safari's localStorage or IndexedDB. Support export from the web app and import through Files in the native app. Validate the entire import before changing the store, and preserve existing data if the import fails.
2. The existing backup carries profile, routines, sessions, goals, challenge, weigh-ins, custom exercises, day library, saved workouts, and photos. Account for every field; older backups legitimately omit newer optional fields.
3. Preserve multiple sessions on a single day. Do not treat a calendar date as a unique session identifier.
4. Preserve mixed-rep sets, partial sessions, temporary constraints, freestyle workouts, and the distinctions between timed holds and cardio minutes.
5. Crew device identity and cached membership live outside the backed-up AppState. Importing training history does not transfer Crew identity. Define a separate rejoin/recovery flow if Crew is in release scope.
6. The AI endpoint currently relies on a university model proxy. Confirm public-release suitability or replace that provider server-side; preserve deterministic local parsing when AI is unavailable.
7. The current app has Spotify playlist links and YouTube exercise demos. Define the native link/player behavior explicitly; the current iframe implementation cannot simply become SwiftUI.

## Proposed implementation sequence

1. Agree on device support, first-release features, and which current design states are authoritative. Then write the native specification and implementation plan.
2. Create a separate native project in the app repository, with its own app target and reusable Swift domain module. Confirm the bundle identifier before any upload.
3. Port the domain and backup contract. Compare Swift outputs against representative cases from the existing TypeScript tests, including progression, dates, partial sessions, and saved-workout edits.
4. Complete a usable local flow: start workout, log sets, rest, resume after interruption, finish, and reopen the saved session. Validate persistence failures as well as success.
5. Add editing/library, progress, photos, profile, and data transfer. Validate the branded screens at small and large text sizes on the supported devices.
6. Add optional online features agreed for release, with offline behavior intact.
7. Configure signing, archive the native app, validate it, and distribute through TestFlight before App Store review. [Apple distribution guide](https://developer.apple.com/documentation/xcode/distributing-your-app-for-beta-testing-and-releases)

## Apple release work

These items follow from the existing app's actual features and the proposed distribution route:

- Confirm Apple Developer Program membership, development team, bundle registration, and whether an app record already exists. Membership is required for TestFlight/App Store distribution, but not to begin local development. [Apple membership overview](https://developer.apple.com/help/account/membership/programs-overview/)
- Prepare the native icon, launch behavior, version/build numbers, support contact/URL, privacy-policy URL, age-rating answers, screenshots, and reviewer instructions.
- Provide a privacy policy in the app and App Store metadata. If AI sends personal data to a third party, explain where it goes and obtain explicit permission before transmission. [App Review Guidelines, sections 5.1.1 and 5.1.2](https://developer.apple.com/app-store/review/guidelines/#privacy)
- If Crew ships with shared photos and replies, implement content filtering, reporting with timely handling, user blocking, and a published contact channel. The inspected Crew action router and post UI have no report/block actions. [App Review Guidelines, section 1.2](https://developer.apple.com/app-store/review/guidelines/#user-generated-content)
- Fill in App Privacy disclosures from the shipped data flows and providers. Local storage and optional cloud/AI sharing must be assessed separately; opt-in alone does not exempt collected data from disclosure. [Apple App Privacy Details](https://developer.apple.com/app-store/app-privacy-details/)
- Review native permissions, required-reason APIs, and any SDK privacy manifests based on the actual implementation. Test on a physical iPhone, including airplane mode, screen locking, interruption, relaunch, denied permissions, and backup import/export.

## Confirmed decisions

- Native rewrite; do not build a web wrapper.
- First-release device: iPhone.
- First release: core workouts, timer, progress, photos, and backups; Crew and remote AI follow later.

## Decisions still open

The native core specification is ready for final review before implementation. The proposed minimum is iOS 18.0, with the existing design and compatible web/native backups.

Apple Developer team/app-record status, support contact, privacy-policy URL, and final store metadata are inputs needed before distribution. They do not block local development once the native design is approved.
