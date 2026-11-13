# Laws of UX — application map (lawsofux.com)

Audited 2026-11-13 against all 30 laws, every screen. Each entry: where the
law lives in the app (pre-existing ✓ or added in this pass ➕). Deferred items
at the bottom. House rules constrain everything: terse copy except money copy
(loud by design), named palette tokens only, photo-led cards, thumb-zone nav.

## Decision & attention
- **Hick's Law** ✓ searchable spot/drop-off pickers instead of 50-item
  dropdowns; tap-a-pill pricing. ➕ bottom-nav 5-tab tripwire warning
  (app_router `_tabs`) before the all-flags combo ships 6.
- **Choice Overload / Occam** ➕ hero card's fake chat icon removed (one
  action, one target — runs_feed_screen). ➕ dead "Save changes" hidden when
  the profile name is locked; "Mark all read" disabled when nothing is unread.
- **Miller / Chunking** ✓ run detail groups NEW REQUESTS / DELIVERIES /
  WRAPPED UP; create-run groups WHERE/WHEN/DEAL/PAID BY.
- **Selective Attention** ✓ payment breakdown sits directly above "Send
  request". ➕ request-sheet validation moved inline onto the fields —
  snackbars rendered *under* the modal and were invisible (D-4).
- **Von Restorff / Serial Position** ➕ slide-to-confirm-received moved
  directly under the order card when delivered (D-3); ➕ "Rate" accented on
  finished run rows; ➕ Active "My Runs" sorts runs-you-run first (M-2).

## Action & motor
- **Fitts's Law** ✓ 48dp targets, bottom nav, slide-to-confirm. ➕ visitor
  "Request a spot" pinned to a bottom bar so it can't sink below the fold
  (D-1, matches sell/listing CTAs).
- **Doherty Threshold** ✓ optimistic send/rollback, skeletons, haptics.
  ➕ verify-code auto-submits on the 6th digit (A-3); ➕ resend-code 30s
  client cooldown instead of a raw 429 (A-2); ➕ receipt-price dialog shows
  inline errors instead of a silently dead Save (D-5).
- **Goal-Gradient / Flow** ✓ lifecycle rail, dasher-setup progress, password
  checklist, sell-step indicator. ➕ quick departure chips now light up when
  selected like every other pill (C-1).

## Memory & models
- **Jakob's Law / Mental Model** ✓ DoorDash-style run lifecycle, Uber-style
  arrival window. ➕ "LOCKED" jargon replaced with CLOSED / "Not taking
  orders" (D-2); ➕ notifications empty-state copy matches the runs app, not
  a chat app (N-2); ➕ sell screen stops saying "signed URL to S3" (F-3 copy).
- **Zeigarnik / Working Memory** ➕ feed rows show "Requested" / "You're in"
  pills for runs you joined (R-1); ➕ history rows surface "Confirm received"
  and "Rate" nudges (M-1); ➕ "Close requests" gained "Reopen requests"
  (D-9, with the `locked → open` transition added server-side + tested).
- **Tesler's Law** ✓ dasher setup absorbs photo+handle at the moment of
  intent; pay deep-links prefill handle+amount. ➕ the request sheet
  remembers your last drop-off and preselects it (D-6).
- **Postel's Law** ✓ server-authoritative no-show clock. ➕ code field
  digits-only normalization (A-3); ➕ sell price accepts "$1,200.50 " (F-5).
- **Paradox of the Active User** ➕ chat bubbles expose "long press for
  options" to assistive tech (G-3). Login's unknown-email helper now states
  the fix ("create one below", A-4).

## Perception (Gestalt) & aesthetics
- **Similarity / Uniform Connectedness** ➕ one `spotsLabel` vocabulary for
  feed + detail (R-4); ➕ login's success check uses the same success token
  as the register checklist (A-5); ➕ dasher payment pills gained the same
  selected-semantics as every other pill (C-2).
- **Common Region / Proximity** ✓ cards, grouped sections, bordered notices.
- **Prägnanz** ➕ "CLOSING IN — now" broken sentence became "LEAVING / Now"
  (R-3).
- **Aesthetic-Usability + palette discipline** ➕ status banners moved to
  neutral surfaces with color on icon/title only (D-7); ➕ ad-hoc alpha
  mixes removed (register, sell, runner dashboard accent — A-6/D-8).
- **Peak-End** ✓ confetti on confirm-received and run wrap-up; success-check
  draw after posting.

## Fairness & bias
- **Cognitive Bias** ✓ "New member" neutral prior instead of punishing 0★;
  rating-impact preview; plain-language tutor-ranking explainer.
- **Pareto** the run flow (the 20% feature carrying 80% of use) got the
  deepest pass: D-1..D-9 all live there.

## Deferred (documented, not shipped)
- Real photo upload on the sell screen (F-3 full, flag-hidden, L effort).
- Listing gallery rendering real images (F-4, flag-hidden).
- Inbox previews/unread counts need `last_message` on the API (G-2).
- Join-confirmation for request/private chats + "Joined" marker (G-1).
- Rate-sheet star-row drag + slider semantics (D-10).
- One shared `AppPill` component to end pill drift (C-3).
- Bottom-nav restructure before the 6-tab flag combo ships (S-1).
