---
# qou-uiln
$schema: bean/1.0.0
title: 'Lean viewer: every block shows its Lean status, human statement and source link in one glance'
status: completed
type: feature
priority: high
tags:
    - site
    - lean
created_at: 2026-12-11T14:45:00Z
updated_at: 2026-12-11T14:56:00Z
parent: qou-ufju
---

Owner, 2026-12-11 14:25Z (card tap in project thread "Plan the UI milestone"): "The qou site (all of it)" on "Which UI should the UI milestone cover?". Survey of gh-pages and Actions at 14:30-14:45Z the same day.

The Lean viewer lives at `/en/lean/qou/` (viewer.js, kg-render.js, lean-decl.js). Owner rulings it must serve: only Lean with a human semantic equivalent counts (2026-11-28); "not proved here" becomes "pending" plus a link (qou-nnct); per-theorem stranglers mark the one archimedean step.

Done when, for each paper block page and each Lean declaration page: (1) a status chip reads one of proved / pending (sorry) / named hypothesis / conjecture, using the SKOS tier words (qou-5br2); (2) the human statement sits beside the Lean statement; (3) the chip links both ways, block to declaration and back; (4) an archimedean/transcendental step is flagged as such; (5) the chip is computed from the KG, never hand-written. Survey first: list which of these the viewer already does, then file platform PRs for the rest.

## Survey, 2026-12-11 (published viewer on gh-pages `en/lean/qou/`)

Already there:
- Declaration pages (`d/<stem>/`, lean-decl.js) show kind, module, source line, build status (not-built / elaborated), axioms, and flag `sorryAx` as "depends on sorry".
- Declaration and module pages link to the content blocks they formalize (`formalizes` badges), and to the library statements they state (cited claims).
- Document pages have a ∀ panel that draws a block's declarations, so block → Lean exists.

Missing (the work of this bean):
1. One status chip per block and per declaration, in the SKOS tier words (proved, pending, named hypothesis, conjecture), computed from build status + axioms + the block's KG status. Today the reader must read the axiom list.
2. The block's human statement shown on the declaration page next to the Lean signature (today only a badge link).
3. A flag for declarations that use the one archimedean/transcendental step (QOU/Transcendental/), per the strangler rules.
4. A filter on the module tree: show only pending / sorry declarations.
Platform files: cat-harness-tools `lean-kg-pages.ts`, `lean-kg-ingest.ts`; viewer.js / lean-decl.js.

## Progress
- 2026-12-11: items 1 and 2 (status chip; block title beside the Lean) in folio-assistant-sci PR #295. They reach qou after it merges, qou re-pins folio-assistant-sci and the Lean render is rebuilt. Next: item 3 (archimedean flag), item 4 (pending-only filter).
- 2026-12-11 14:55Z: all four items landed. folio-assistant-sci #295 (3471ecf); qou #13457 re-pin (bfad1b5f21), #13448 site-step --boundary-modules QOU.Transcendental (f6ee582509). Live from the next hourly site publish.
