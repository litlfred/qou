---
# qou-vyij
$schema: bean/1.0.0
title: 'Lean build coverage: 582 block lean.refs resolve only to .lean files no CI Lake target compiles'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - orphan-census
    - needs-owner
created_at: 2026-10-04T15:31:23Z
updated_at: 2026-12-15T12:44:45Z
parent: qou-6qbv
---

833 chapter-dir .lean files declare names absent from every lake target; only 654 of 1,309 lean.refs (50%) resolve into the compiled library. The uncompiled siblings are built only by the dispatch-only lean-content-siblings.yml. Decide build coverage before trusting 'sorry-free' as evidence (12 closures tagged verify-build).

Found by the orphaned-content census 2026-10-04 (inventory: 3,383 rows). Report only: no math or physics content is to be changed; this item links, builds or places existing content.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-14 23:59Z — note from batch B drain (no claim kept)
On main bef0c2941 the lakefile has a generated `QOUBlocks` lean_lib (srcDir blocks-shadow, 975 chapter-dir modules, from `scripts/gen-lean-blocks-shadow.py --write`), so most chapter-dir siblings now have a Lake target. Left to thread 'Validate the Lean build and slim its site HTML', which owns build coverage.


## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
`scripts/lean-build-coverage.py`: 10,667 .lean files in 17 Lake libraries, **0 uncovered** (251 outside folio/ and docs/audits/, not required). The generated QOUBlocks lib covers the chapter-dir siblings. Done.

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.
