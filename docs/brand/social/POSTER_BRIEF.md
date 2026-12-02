# Design brief — Trot launch poster ("Zero fees")

**For:** a design agent building a launch announcement poster for the app **Trot**.
**Format:** portrait poster, **1080 × 1350 px** (4:5 ratio), for Facebook + Reddit.
This brief is self-contained. Match it exactly: same colors, same logo, same copy, same vibe.

---

## 1. What Trot is (context, do not put all of this on the poster)
Trot is a campus food-runs app for **Grand Canyon University (GCU)**; students are called
**"Lopes."** Someone already heading to a spot (Chick-fil-A, Canyon Pizza, etc.) posts their
run; other students grab a spot, add an order, and pay the runner at hand-off. **The platform
takes zero fees:** no service fee, no commission, no markup. The runner just gets a small peer
tip. That "zero fees" idea is the hero message of this poster.

## 2. Brand — exact tokens (use these, nothing else)

**Colors**
| Token | Hex | Use |
|---|---|---|
| Cream (background) | `#FAF6F0` | poster background, everywhere |
| Ink (near-black) | `#1C1B19` | headlines, body text, badges |
| Coral (accent) | `#F0532E` | eyebrow, the words "zero fees.", logo dot, highlights |
| Muted text | `#6A645B` | body paragraph |
| Hairline / border | `#E3DACB` | subtle dividers if needed |

Keep **one** accent (coral). No other colors except inside the app screenshot and the
official store badges.

**Typography**
- Headlines + wordmark feel: a heavy, slightly tight grotesque. We used **Inter 800/900**
  (fallback Helvetica Neue). You may substitute a premium grotesque (e.g. Geist, Söhne, Neue
  Haas Grotesk) but keep it **bold, tight tracking (about -0.025em), line-height about 0.98**.
- Body: same family, weight 500, muted color, line-height about 1.35.
- Eyebrow: uppercase, weight 800, letter-spacing 0.2em, coral.

## 3. Logo (the "trot." wordmark)
Lowercase **`trot`** followed by a **coral dot**, in a rounded, friendly, heavy stroke style
(rounded line caps). It is a custom vector, NOT a font. Use the provided SVG as-is.

- Vector files in repo: `docs/brand/logo/trot-wordmark.svg` (ink) plus mark/variants in
  `docs/brand/logo/`.
- Inline SVG of the wordmark (ink `#1C1B19`, coral dot `#F0532E`):

```svg
<svg viewBox="-12 3 282 118" xmlns="http://www.w3.org/2000/svg" aria-label="trot">
  <g fill="none" stroke="#1C1B19" stroke-width="14" stroke-linecap="round" stroke-linejoin="round">
    <path d="M22 22V82A18 18 0 0 0 40 100H46M8 50H48"/>
    <path d="M70 100V50M70 76A26 26 0 0 1 96 50H100"/>
    <circle cx="146" cy="75" r="25"/>
    <path d="M200 22V82A18 18 0 0 0 226 100H226M186 50H226"/>
  </g>
  <circle cx="248" cy="100" r="9" fill="#F0532E"/>
</svg>
```
Place the wordmark top-left, about 46 to 50 px tall on the 1080-wide canvas.

## 4. Copy (use verbatim — NO dashes of any kind in the visible poster text)
- **Eyebrow:** `NOW LIVE AT GCU`
- **Headline (3 lines, big):**
  - `Campus`
  - `food runs,`
  - `zero fees.`  → color the words **"zero fees."** in coral `#F0532E`
- **Body paragraph** (muted, about 450 px wide):
  `Trot is live for GCU Lopes. We take no cut. You pay the store's exact price and tip your runner. That's it.`
  (Make **"no cut"** bold / ink for emphasis.)
- **CTA line** (bold ink; "App Store" and "Google Play" in coral):
  `Free on the App Store & Google Play`
- Below it: the two official store badges (Apple **"Download on the App Store"**, Google
  **"Get it on Google Play"**). Use official badge art for a store-compliant result.

No em dashes, en dashes, or stray hyphens anywhere in the visible copy.

## 5. Layout (two-column, balanced, enterprise-grade)
- Background: solid cream `#FAF6F0`. Generous ~80 px margins. Lots of whitespace; let it breathe.
- **Left column (about x=80, width about 500):** wordmark at top-left, then a vertically
  centered block: eyebrow → headline → body paragraph → CTA line → store badges.
- **Right column:** the **iPhone mockup** (see §6), vertically centered, fully visible, with a
  soft diffused shadow. The phone is the hero object.
- Nothing overlapping or cramped. The phone must not sit low; center it vertically.

## 6. The phone — a realistic iPhone 15/16 Pro mockup (nail this part)
Show the Trot app inside a **premium, realistic iPhone**, not a plain rounded rectangle.
- **Body:** thin **titanium rim** with a bright hairline edge that catches light; a true-black
  inner bezel; concentric corner radii (outer ~62 px, bezel ~59 px, screen ~48 px at ~456 px
  phone width).
- **Dynamic Island:** black pill near the top with a small camera-lens dot.
- **iOS status bar:** time `9:41` on the left; signal / Wi-Fi / battery icons on the right.
- **Side buttons:** subtle volume + action buttons on the rim.
- **Screen:** a very subtle glass reflection sheen (top-left); rounded screen corners.
- **Shadow:** soft, diffused, low-opacity ambient contact shadow. No harsh dark drop shadow.
- **Finish variants wanted:** black titanium (primary), natural titanium (silver), white, and a
  version with a slight **3D tilt** (perspective rotateY about -16deg). Deliver all four if you can.

**App screen to show inside the phone — CRITICAL, READ THIS:**
Use a **real screenshot captured from the actual Trot app**. Do **NOT** recreate, redesign,
re-draw, or invent the app interface. The screen inside the phone must be the real screenshot's
exact pixels.

- **USE THIS:** `docs/brand/social/assets/app-screen-real.png` — a real screenshot captured
  from the Trot app running on an **iPhone 17 Pro iOS simulator** (1206 × 2622, includes the
  real iOS status bar at 9:41). Drop it in as the full phone screen (`object-fit: cover`,
  clipped to the screen's rounded corners). Because it already has the real status bar, you do
  **not** need to draw a separate status bar over it (Dynamic Island is fine to keep).
- Older ready-to-use crop (frame removed, no status bar): `docs/brand/social/assets/app-screen-1.png`.
- Full framed store versions to crop if needed: `docs/brand/store/screenshot-1.png`,
  `screenshot-3.png`, `screenshot-5.png`.

Place that image as the screen content (object-fit: cover), clipped to the screen's rounded
corners. You may keep the iPhone frame, Dynamic Island, and iOS status bar that you draw on
top — but everything **below** the status bar must be the real screenshot, not a mock. The real
home feed shows a "Food Runs" header, a hero run card (Chick-fil-A (Lopes Way)), an "Open Now"
pizza card (Canyon Pizza Company), and a bottom tab bar (Runs / My Runs / Profile).

> Only use **on-campus** spots in any visible app content (Chick-fil-A Lopes Way, Canyon Pizza).
> Never show off-campus chains.

## 7. Reference assets in this repo (hand these to the agent)
- Wordmark SVGs: `docs/brand/logo/trot-wordmark.svg`, `docs/brand/logo/trot-mark.svg`, and variants.
- App screenshots (already in the brand style, cream + device): `docs/brand/store/screenshot-1…5.png`.
- App Store feature graphic for style reference: `docs/brand/store/feature-graphic.svg`.
- Our current rendered versions (match the vibe, then beat them): `docs/brand/social/out/08-poster-*.png`.

## 8. Deliverables
- 1080 × 1350 PNG, cream background, crisp text.
- Ideally the four phone-finish variants (black / silver / white / tilt).
- Keep the exact colors from §2, the `trot.` wordmark from §3, and the verbatim copy from §4.
- Vibe target: calm, premium, "Apple-esque / editorial," trustworthy. A clean product-launch
  poster, not a busy ad. Same warm cream + coral + ink system as the Trot App Store listing.
