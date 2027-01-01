---
# qou-aabg
$schema: bean/1.0.0
title: PROVE(lean) queue (P3)
status: completed
type: feature
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-10-04T15:22:23Z
updated_at: 2026-12-27T07:33:04Z
parent: qou-rtxm
---

Groups the machine-generated 'PROVE(lean) queue' beans for P3 (owner decision 4, 2026-10-04: group, do not close). Each child is one queue item.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
Children open: qou-0w3s, qou-kr8a, qou-o3so (mass descent and pair skein). Not re-measured here.

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.



## 2026-12-27 07:34Z closed
All children are completed (reconcile on main 636d864766).
