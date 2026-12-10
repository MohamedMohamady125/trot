# Trot — Apple App Store Launch Guide

Everything needed to publish the iOS app under the **Trot** name. The app code,
name, icons, and store copy are ready; the rest is Apple-account setup, building
a signed `.ipa` on a Mac, and copy-paste forms in App Store Connect that only you
can complete.

> **Launch scope:** Trot ships **runs-first** — the Food Runs feed is the home
> tab and the only live feature set (plus Profile, in-run messaging, ratings).
> Marketplace, Tutoring, and Chats are **flag-gated OFF** for launch. The listing
> in §2 describes **only food runs** on purpose: Apple rejects listings that
> reference features a reviewer can't find in the app.
>
> **§7 holds a four-pillar DRAFT listing** for the whole-campus relaunch (per
> ADR-0002). It is **not submittable** until Marketplace/Tutoring/Chats are
> flag-enabled *and* QA'd in the built `.ipa`. Until then, submit §2.

---

## 0. Status — what's done vs. what you do

**Done (in this repo):**
- App display name is **Trot** (`CFBundleDisplayName` in `ios/Runner/Info.plist`).
- App icons regenerated from `docs/brand/logo/icon-master.svg` for every iOS slot,
  including the 1024×1024 marketing icon (verified **no alpha channel** — App Store requires that).
- Location usage string rebranded to Trot (`NSLocationWhenInUseUsageDescription`).
- **Export compliance pre-declared**: `ITSAppUsesNonExemptEncryption = false`
  (app uses only standard HTTPS/TLS) — skips the encryption prompt on every upload.
- Privacy policy page rebranded to Trot: `apps/mobile/web/privacy.html`
  → hosted at `https://campusconnect-lake.vercel.app/privacy.html` after the next web deploy.

**You must do:**
1. Enrol in the **Apple Developer Program** (**$99/year**; needs an Apple ID + the Apple Developer app or web enrolment; identity verification can take a day or two).
2. On a **Mac with Xcode**, register the bundle id, build a signed `.ipa`, and upload it (§6).
3. Create the app record in **App Store Connect**, paste the metadata (§2), upload screenshots, fill App Privacy (§3) + age rating, add the **demo account + review notes** (§4), and submit.

> You need a Mac for the build/upload step. Everything else is browser-based.
> There is no checked-in iOS artifact — the `.ipa` is built fresh per §6.

---

## 1. App identity

| Field | Value |
|---|---|
| App name | **Trot** |
| Bundle ID | `edu.campus.campusconnect` |
| SKU (your private id, anything) | `trot-ios-001` |
| Version / Build | `1.0.0` / `10` (from `pubspec.yaml` `1.0.0+10`) |
| Primary category | Food & Drink |
| Secondary category (optional) | Navigation |
| Price | Free |

> The **public name** ("Trot") is independent of the Bundle ID. `edu.campus.campusconnect`
> is an internal identifier users never see; it must stay consistent with the
> provisioning profile but is otherwise invisible. The Bundle ID is **permanent**
> once the app is created in App Store Connect.

---

## 2. App Store metadata (copy-paste)

**Name (max 30):**
```
Trot
```

**Subtitle (max 30):**
```
Campus food, trotted over
```

**Promotional text (max 170, editable anytime without review):**
```
Launching at GCU — get food trotted over by a fellow student, or earn by running one yourself.
```

**Keywords (max 100, comma-separated, no spaces):**
```
food,delivery,campus,college,student,dining,runner,errand,coffee,order,GCU,peer,snacks,pickup
```

**Description (max 4000):**
```
Trot is peer-to-peer food delivery for your campus. Someone's already heading
to the dining hall or the coffee spot — Trot lets them bring your order along
for a small tip. No fleet of strangers, no delivery-giant fees. Just students
helping students, between classes.

HOW IT WORKS
- Post a request: tell Trot what you want and where you are.
- Or join a run: heading out anyway? Pick up a few orders on the way and earn.
- Follow along live: watch your runner approach in real time.
- Settle up simply: tips are arranged directly between you and the runner.

WHY STUDENTS USE TROT
- Verified peers only. Every account is a verified student with a campus email.
  You're always dealing with a real classmate, never an anonymous stranger.
- Reputation you can trust. Runners and requesters build a star rating over time,
  so good actors are easy to spot.
- Fast and light. A clean, native app built for life between classes. Post or
  join a run in seconds.
- Built-in messaging. Coordinate the hand-off without sharing your number.

Trot is launching at Grand Canyon University. The core stays free, student-to-
student, and we never sell your data.

Food, trotted over by a fellow student.
```

**What's New (version 1.0.0 release notes):**
```
Trot is live at GCU. Get food trotted over by a fellow student, or earn by
running one yourself. Verified students only.
```

**URLs:**
- Support URL: `https://campusconnect-lake.vercel.app/` (or a real support page/email landing)
- Marketing URL (optional): same, or leave blank
- Privacy Policy URL: `https://campusconnect-lake.vercel.app/privacy.html`

**Copyright:**
```
2026 Trot
```

> Set the support contact to a real address you monitor, and replace the
> placeholder `support@campusconnect.app` in `privacy.html` with it before deploy.

### Screenshots (required)
Apple requires at least the **6.7" iPhone** set; it reuses it for smaller phones.
| Device | Pixel size (portrait) | Required? |
|---|---|---|
| 6.7" iPhone (15/16 Pro Max) | 1290 × 2796 | **Yes** (min 1, up to 10) |
| 6.5" iPhone | 1242 × 2688 | Optional |
| iPad 13" | 2064 × 2752 | Only if you keep iPad enabled |

Suggested shots: Runs feed · Run detail with live map · Create run · Rating · Profile.

> The app currently allows iPad orientations. To avoid shipping iPad screenshots
> you can set the app to **iPhone only** in Xcode (target → General → Supported
> Destinations). Tell me if you want that — it's a one-line project change.

---

## 3. App Privacy ("nutrition label")

App Store Connect → your app → **App Privacy**. Declare the same data the Play
Data Safety form covers:

| Data | Linked to user | Used for tracking | Purpose |
|---|---|---|---|
| Email address | Yes | No | App Functionality (account) |
| Name | Yes | No | App Functionality |
| Photos (user content) | Yes | No | App Functionality |
| Messages / other user content | Yes | No | App Functionality |
| Precise location | Yes | No | App Functionality (live run tracking) |
| Coarse location | Yes | No | App Functionality (live run tracking) |
| Crash / diagnostics | No | No | App Functionality / Analytics |

- **Tracking:** No (the app does not track users across other companies' apps/sites).
- Location is **While Using the App** only — the app never requests Always/background.

**Age rating questionnaire** → answer honestly. With user-to-user messaging,
select "Users can communicate" → expect a **12+ / Teen** rating. Not made for kids.

---

## 4. App Review — demo account + notes (critical)

Sign-up is gated to campus `.edu` emails, so the reviewer **cannot register**.
You must give them a working account against the **production** API.

**Sign-In Information (check "Sign-in required"):**
- Email: `<demo account — request privately, do not commit>`
- Password: `<demo password — request privately, do not commit>`

> The demo credentials are intentionally kept out of this public repo. Store the
> real values in a private notes doc / password manager and paste them straight
> into App Store Connect's Sign-In Information fields.

> This account is seeded on the live Railway backend
> (`https://campusconnect-api-production.up.railway.app`) and lands on a run with a
> live map, so the reviewer sees the core feature immediately. **Verify it logs in
> on a real device before submitting** — if the backend was re-seeded or is down,
> the review fails instantly.

**Review Notes (copy-paste):**
```
Trot is peer-to-peer food delivery for verified university students (launching
at Grand Canyon University). Accounts require a campus .edu email, so we've
provided a demo login above.

- After logging in, the home "Runs" tab shows active food runs. Open the
  "delivering" run to see the live runner map (the core feature).
- Location is requested only While Using the App, to show live runner progress
  during an active run. We never use background or Always location.
- Tips between students are arranged and paid directly off-app. There are no
  in-app purchases and no payment processing in the app.
- The app is built with Flutter.
```

---

## 5. App Store Connect walkthrough

1. **Enrol** — https://developer.apple.com/programs/ → $99/year → complete identity verification.
2. **Register the Bundle ID** — https://developer.apple.com/account → Certificates, IDs & Profiles → Identifiers → + → App IDs → `edu.campus.campusconnect`.
3. **Create the app record** — https://appstoreconnect.apple.com → My Apps → + → New App → platform iOS, name **Trot**, primary language English (U.S.), the Bundle ID, SKU `trot-ios-001`.
4. **Build & upload the `.ipa`** (§6) — then it appears under the app's TestFlight/Build section after Apple finishes processing (~10–30 min).
5. **Fill metadata** — paste §2, upload the 6.7" screenshots, set category Food & Drink, price Free.
6. **App Privacy + Age rating** — §3.
7. **App Review info** — attach the demo account + review notes from §4.
8. **(Recommended) TestFlight first** — add yourself + a few students as internal testers, install, confirm login against prod works, then promote.
9. **Submit for Review** — select the processed build → Submit. First review typically takes 1–3 days.

---

## 6. Building & uploading the signed `.ipa` (Mac + Xcode)

```bash
cd apps/mobile
flutter build ipa --release \
  --dart-define=API_BASE_URL=https://campusconnect-api-production.up.railway.app
```

This produces `build/ios/ipa/*.ipa` (Flutter runs `xcodebuild` with your signing).
First time, open `ios/Runner.xcworkspace` in Xcode once → select the Runner target →
Signing & Capabilities → tick **Automatically manage signing** and pick your Team;
Xcode creates the distribution cert + provisioning profile.

Upload the `.ipa` with either:
- **Transporter** (free Mac App Store app): drag the `.ipa` in → Deliver, or
- **Xcode Organizer**: Product → Archive → Distribute App → App Store Connect.

For every future update, bump `version:` in `apps/mobile/pubspec.yaml`
(e.g. `1.0.1+11` — the build number after `+` must increase every upload) and rebuild.

> Requires macOS + Xcode and the paid Apple Developer membership (free accounts
> cannot distribute to the App Store).

---

## 7. Four-pillar listing — DRAFT (do NOT submit until flags on)

> ⚠️ **Gate:** This listing describes Marketplace, Tutoring, Chats **and** Food
> Runs. Apple will reject it unless the submitted `.ipa` actually exposes all
> four — i.e. `tab_marketplace`, `tab_tutoring`, `tab_chats` enabled (DB flag
> rows) **and** each journey QA'd (Sprint 1 T2–T5). Until then submit §2's
> food-only listing. When you flip to this one, also update the demo account's
> review notes (§4) so the reviewer can reach every feature, and revisit the
> category/keywords below.

**Subtitle (max 30):**
```
One app for your campus
```

**Promotional text (max 170):**
```
Marketplace, peer tutors, group chats, and food runs — all with verified GCU classmates. One account, one reputation across everything.
```

**Keywords (max 100, comma-separated, no spaces):**
```
campus,college,student,marketplace,textbooks,tutor,study,chat,groups,food,delivery,GCU,peer,buysell
```

**Primary category:** likely move from **Food & Drink** to **Education** or
**Social Networking** once food runs is one pillar of four — decide at relaunch.
Secondary: Shopping or Food & Drink.

**Description (max 4000):**
```
Trot is the verified-student app for your whole campus. One account, one
reputation, everything your classmates can help with — no strangers, no
anonymous accounts.

FOUR WAYS TO USE TROT
- Marketplace: buy and sell textbooks, furniture, electronics, and tickets
  with real classmates.
- Peer tutors: type a course code, see students who aced it ranked by
  reputation, and message your top match.
- Group chats: join moderated chats for your major, dorm, and clubs.
- Food runs: someone's already heading to an on-campus spot — split the trip
  and pay a small fee ($1-2) at handoff.

WHY STUDENTS USE TROT
- Verified peers only. Every account is a real student with a campus email.
- One reputation everywhere. The stars you earn selling vouch for you as a
  tutor and on food runs — trust that travels with you.
- Fast and native. Post a listing, find a tutor, or join a run in seconds.
- Built-in messaging. Coordinate without sharing your number.

Trot is launching at Grand Canyon University. The core stays free,
student-to-student, and we never sell your data.
```

**What's New (relaunch release notes):**
```
Trot is now your whole campus: marketplace, peer tutors, and group chats join
food runs — all verified-student, all under one reputation.
```
