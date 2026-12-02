# CampusConnect — Design Brief

> Hand this to a design assistant to renovate the app. It describes **what the product does** and the **exact current design system** (colors, type, spacing, motion) so any redesign stays coherent with — or deliberately departs from — what's already shipped.

---

## 1. What the app is

**CampusConnect** is a verified-student campus app launching at **Grand Canyon University (GCU)**. Every account is a real, verified `.edu` student — no anonymous strangers. Trust is the whole product.

It launches around **one hero feature: Food Runs.**

### Food Runs (the live feature)
A student already heading to a dining spot **on campus** posts a "run." Other students attach their orders for a small per-order fee. The runner picks everything up and drops it off. Key facts a designer must respect:

- **On-campus only.** Destinations are campus dining spots. There are **no off-campus or "nearby" locations** — ever. Drop-offs are admin-curated campus places (dorm halls, landmarks) picked from a dropdown, never free-typed addresses.
- **The app never touches money.** Payment settles off-app (Venmo). Requesters attach a payment screenshot as proof. UI must make the off-app payment step feel safe and clear.
- **Trust signals everywhere:** verified badges, two-way star ratings, reputation scores with rating counts (e.g. "4.7 ★ (128)").
- **Live tracking:** an Uber/Lyft-style map shows the runner's live position to accepted requesters while a run is en route.
- **Run lifecycle:** `open → locked → at store → delivering → done`. Order lifecycle: `requested → accepted → delivered → received`.

### Pipeline features (same verified identity + reputation, currently hidden behind flags)
Marketplace (buy/sell textbooks, furniture, electronics), peer tutoring, local-business recommendations, and move-in/move-out services. The design system should scale to these without a rewrite.

### The three core journeys (must stay frictionless)
- **Post a run / join a run** in a few taps.
- **See ranked, trustworthy people** (reputation-first).
- **Coordinate + confirm** (message, pay off-app, rate).

---

## 2. Current design language: "Fifty Free"

A **Robinhood-inspired fintech aesthetic in a campus-brand blue.** The feel is: **flat, white, airy, confident.** Pure white surfaces, hairline borders, one strong accent color, near-black ink for emphasis moments. Minimal shadows, generous space, big tight-tracked headings.

- **Light mode only.** A dark scheme exists in code but the app forces light. (A renovation could introduce dark mode, but it's currently off by design.)
- **One accent color.** Brand blue is used deliberately; secondary colors are for category/role coding only, never general UI decoration.
- **Restraint over decoration.** Borders do the work that shadows do in other apps. Shadows are reserved for genuinely floating things (sheets, draggable thumbs, hero CTAs).

---

## 3. Color palette (exact values)

### Brand blue (primary accent)
| Token | Hex | Use |
|---|---|---|
| primary | `#144F86` | brand blue — primary actions, key accents |
| primaryDark | `#0F3D68` | pressed states, link text |
| primaryLight | `#2268A8` | lighter accent |
| primaryBg | `#EAF1F8` | tinted chip / selected fills |
| primaryBorder | `#D3E2EF` | borders on tinted elements |
| primaryDisabled | `#9EBCD8` | disabled CTA fill |

### Ink (near-black, for emphasis)
| Token | Hex | Use |
|---|---|---|
| ink | `#0B0D0E` | hero CTAs, snackbars, high-emphasis |
| inkSoft | `#1C2124` | softer ink |

### Surfaces / backgrounds
| Token | Hex | Use |
|---|---|---|
| background / surface | `#FFFFFF` | everything is white |
| surfaceLight | `#F7F8F9` | input fills, subtle panels |
| surfaceAlt | `#F2F4F5` | skeletons, avatar circles |

### Text (a full ink ramp)
| Token | Hex | Use |
|---|---|---|
| textPrimary | `#0F1112` | body text |
| textHeading | `#14181B` | headings |
| textSecondary | `#6F787D` | secondary/labels |
| textTertiary | `#9AA3A8` | tertiary |
| textMuted | `#C6CDD1` | muted |
| textHint | `#D3D8DB` | input hints |

### Borders (hairline, barely-there)
| Token | Hex | Use |
|---|---|---|
| border | `#EEF1F2` | default card border |
| borderMedium | `#E3E6E8` | outlined buttons |

### Status
| Token | Hex | Use |
|---|---|---|
| error | `#FF5000` | destructive / "down" orange-red |
| errorBg | `#FFF1EA` | error surface |
| success | `#10B981` (dark `#059669`) | success |
| warning | `#FFB700` (dark `#F59E0B`) | warning |
| ratingStar | `#F5A623` | star ratings |
| online | `#10B981` | online / live dot |
| verified | `#144F86` | verified badge (brand blue) |

### Category/role accents (color-coding only — never general UI)
purple `#8B5CF6` · cyan `#06B6D4` · teal `#0EA5E9` · amber `#F5A623` · whatsapp/green `#25D366`

> **Note the unusual error color:** it's a Robinhood-style orange-red (`#FF5000`), not a typical red. Keep it if you want the fintech feel; change deliberately.

---

## 4. Typography

Two Google Fonts, sharply role-split:

- **Manrope, weight 800 (extra-bold), tight negative letter-spacing** → all display, headings, titles, and buttons. This is the app's signature — big, confident, tightly tracked.
- **Inter, weights 400–500** → all body copy. Inter **tabular figures** for numbers/stats.

### Scale
| Style | Font / weight | Size | Tracking |
|---|---|---|---|
| displayLarge | Manrope 800 | 34 | -1.2, line-height 1.05 |
| displayMedium | Manrope 800 | 28 | -0.8 |
| heading | Manrope 800 | 24 | -0.6 |
| subheading | Manrope 800 | 20 | -0.4 |
| titleLarge | Manrope 700 | 18 | -0.3 |
| titleMedium | Manrope 700 | 16 | -0.2 |
| body | Inter 500 | 14 | line-height 1.5 |
| bodySmall | Inter 500 | 12 | |
| label (eyebrow) | Inter 700 | 11 | UPPERCASE, +1.0 tracking |
| button | Manrope 800 | 15 | +0.2, white |
| stat (numbers) | Inter 700 tabular | 28 | -0.5 |
| profileName | Manrope 800 | 26 | -0.8 |

Micro-labels are **uppercase eyebrows** (Inter 700, wide tracking) — a recurring motif.

---

## 5. Spacing, radius, shadows

**Spacing** — 4px base grid: `4, 8, 12, 16, 20, 24, 32, 48`.

**Radius** — generously rounded:
`xs 8 · sm 12 · md 16 · lg 24 · xl 28 · full 100` (pill).
Cards/sheets lean on `md`–`lg`; chips/pills use `full`.

**Shadows** — used sparingly, very soft, for floating elements only:
| Token | Value |
|---|---|
| sm | black 4%, blur 6, y+2 |
| md | black 5%, blur 14, y+4 |
| lg | black 6%, blur 24, y+8 |
| xl | black 12%, blur 30, y+12 |
| primaryGlow | brand-blue @ 28%, blur 24, y+8 — **only under hero blue CTAs** |

The default elevation strategy is **hairline borders, not shadows.**

---

## 6. Motion (feedback, not decoration)

Grounded in interaction research (Nielsen response limits, Doherty threshold, Material 3 tokens). All motion collapses to instant when OS "reduce motion" is on (WCAG 2.3.3).

| Token | Duration | Use |
|---|---|---|
| feedback | 100ms | press/release — feels like direct manipulation |
| micro | 200ms | chips, counters, icon swaps, selection ticks |
| enter | 300ms | element enter/exit, list-item entrance |
| screen | 500ms | full-screen transitions (ceiling) |
| stagger | 40ms/item | staggered list entrances (clamped) |

Curves: Material 3 standard/emphasized easing. Swipe-to-accept on runner cards is a signature interaction.

---

## 7. Component vocabulary (already built)

Verified avatars, reputation chips ("4.7 ★ (128)"), course-code chips, listing cards, tutor cards, message bubbles + composer, filter-chip rows, empty states (every empty state has a primary action — never a dead end), skeleton/shimmer loaders, safety cards, report sheets, pressable (press feedback), fade/slide-in, swipe actions.

---

## 8. Renovation guidance (what to preserve vs. push)

**Preserve (this is the identity):**
- White, airy, flat, hairline-bordered fintech feel.
- Brand blue `#144F86` as the single accent; ink for emphasis.
- Manrope-800 tight headings + Inter body; uppercase eyebrow labels.
- Trust-first UI: verified badges, reputation, ratings always visible.
- Motion as feedback; reduce-motion honored.

**Fair game to push (where a redesign can add value):**
- Richer hero moment for the Food Runs feed / live-tracking map.
- Stronger visual storytelling of the run lifecycle (open → delivering → done).
- Making the off-app payment step feel more trustworthy and premium.
- A cohesive visual system that scales to the pipeline features (marketplace, tutoring, business recs, move-in/out) without new color chaos.
- Optional: a real dark mode (currently disabled).

**Hard constraints (do not break):**
- **On-campus only** — no maps/UI implying off-campus or "nearby" delivery.
- **App never handles money** — payment is off-app; never imply in-app checkout.
- Every list must feel fast: skeletons on load, optimistic updates, no dead-end empty states.
- WCAG AA contrast; 48×48 minimum tap targets; semantics labels.

**Audience:** college students. Premium, fast, trustworthy, and effortless — never cluttered or childish.
