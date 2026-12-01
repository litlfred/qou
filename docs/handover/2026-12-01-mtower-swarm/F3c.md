# F3c handover (2026-12-01, ~19:10Z)

Session `session_01EucfRmdPJPaA1LWfsZ3Gyd`. Interactive research child; current front is the platform UI.

## Current task: platform UI (owner items, relayed by the lead)

Owner, verbatim:
1. "done need #s and letters" — drop TOC numbers/letters (`1▼`, `a▶`).
2. "dont need bukllets when have triangles/arrows".
3. "when navbar is closed i only want [>] not the other icons, so only one icon in lowe left (on LTR langagues)".
4. "lHS navbar collasped has invsibible chatpers. need to condense inset".
5. "Shuold have a back up way to see source ifload failes.. each content block has an IRI and should have its own visdualiser/page".
6. "put abstract as full width.. put TOC cards with paper author, language PDF intro jun" — on the paper landing page, abstract full width; header cluster becomes card(s) with author, language, PDF, jump to intro.

Lead's scope: two PRs plus one re-pin, each with Playwright screenshots (collapsed and expanded):
- **Navbar PR (items 3, 4):** source is `cat-harness-tools/scripts/lib/navbar.ts`, regenerated with `bun run cat navbar:assets` into `cat-harness/site-chrome/assets/{css,js}/navbar*`.
- **folio-assistant-core PR (items 1, 2, 5, 6):** `scripts/folio-site-assets/folio-site.js`, function `tocList` (~line 92) prefixes `${it.number} ${it.title}`; `adopt()` puts contents into `nav.fa-nav .fa-nav-graphs`.
- **qou re-pin** of both after merge.

## State

- **Nothing committed, no branches, no PRs** for the UI work. All clones are clean at main.
- Investigation only: built the site locally (`/home/user/qou/_site`, served at 127.0.0.1:8765, paper at `/cat-harness/folio/quantum-observable-universe/`). The local chrome check failed: "content loaded: 0 block(s)" (the "Loading…" fallback case, item 5), "contents not adopted into the navbar", "no scheme toggle". Console errors were ERR_TUNNEL_CONNECTION_FAILED (sandbox blocks external hosts), so part of this may be sandbox-only.
- **Overlap warning:** cat-harness main has `04c352cf08` "Navbar: icon tray lies flat when the rail is open; [>] closes the bar under the pointer", not mine. Check whether it already covers item 3 before writing a navbar change, and who owns it.

## Exact next step

1. Read `04c352cf08` and its cat-harness-tools source PR; decide what of items 3–4 is left.
2. folio-assistant-core: in `tocList` drop `it.number`; remove list bullets where a disclosure triangle is present (items 1–2). Then abstract full width plus the cards (item 6). Then the fallback: when the block fetch fails, link each block's IRI page (item 5).
3. Screenshot at widths 1300 and 700, collapsed and expanded (script: scratchpad `shot.js`, recreate if the scratchpad is gone).
4. Draft PRs, then qou re-pin.

## Done today (all merged)
- τ row: Lean `OpenStrandTraceUniqueness`, `KoideQVersion`, `KoideQVersionReal`, `KoideFibreDimension`; audits `docs/audits/2026-12-01-tau-*.md`; `conj:koide-fibre-generation-weight`; #10682 (named "generation weight taken after τ" premise, BDV dim 2, `bichon-derijdt-vaes2006`). Row stays **Conditional**.
- `MassTheory/MTower/WholeWordRatioBound.lean` (cluster binding bounds, no-go).
- `introduction()` block kind + voice-leak opening exemption; platform defterm forward-ref exemption + re-pin.
- `folio/pipeline/qa-content-audit.ts` Q1–Q5 ratchet (baseline Q1 13, Q2 52, Q3 12, Q4 7, Q5 359). Do not drain without a card.

## Owner's "merge all platfrom that green and ready" (14:1xZ)
Nothing qualified, nothing merged: folio-assistant-sci #257 has merge-guard pending ("not ready: 4 labels, 5 ci"); sci #220 and cat-harness #1442 are drafts; the other platform repos had no open PRs.

## Pending owner cards
None.
