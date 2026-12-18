---
# qou-f36z
$schema: bean/1.0.0
title: 'qou_obstruction_reduction: unclosable context gap'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-11T10:15:21Z
updated_at: 2026-12-15T12:44:49Z
parent: qou-6qbv
---


## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-11 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

- **Round 54 update (in-progress):** De-vacuified in PR `litlfred/qou#8243` (HEAD `1495a97d0656036c5fc7c664284a44d77939041e`), verified with Lean 4.24.0 (`0` `sorry`, `0` vacuity hits) and 80-dps `mpmath` witness.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
`lean/QOU/BringsSurface/qou_obstruction_reduction.lean`: the gap is carried as named class hypotheses (Hattori-Stallings, trace pairing), not a sorry; `obstruction_trace_gap` is derived from them and Nonempty is proved. No detector flags it. Honest conditional on main; nothing left to close here.

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.
