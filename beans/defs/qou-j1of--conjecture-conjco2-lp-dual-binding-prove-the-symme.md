---
# qou-j1of
$schema: bean/1.0.0
title: 'Conjecture conj:co2-lp-dual-binding: prove the symmetric linear O=C=O arrangement minimises Phi_1'
status: in-progress
type: task
priority: normal
tags:
    - conjecture
    - molecular
    - result-completeness
created_at: 2026-12-07T23:44:05Z
updated_at: 2026-12-27T12:55:19Z
parent: b9cj
---

Tracking bean for conj:co2-lp-dual-binding (molecular-construction/co2-lp-dual-binding). Proved part: bond orders (2,2) from the orthogonal-channel program. Open: the selection over electron assignments and the 66-strand orderings (Lean hypothesis class Co2SymmetricSelection has no instance). Conditional on conj:q-integer-mass-formula. Filed by qou-jaqj.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: mass, binding and molecule conjectures (card G2).



## 2026-12-27 06:02Z claimed
Claimed by 'Derive shell closures and magic numbers': prove or refute the selection in Lean, with conj:q-integer-mass-formula as an explicit hypothesis.



## 2026-12-27 06:10Z partly settled
O C O and C O O tie, so the ordering does not select the straight shape. Still open: the selection over electron assignments, because the statement does not say which letters a double bond puts into the chain. The paper also uses two different letters for the same bond. An owner card is pending; keep this bean open.



## 2026-12-27 10:46Z
Batch 1 is approved and open as litlfred/qou#20527, with the merge manager.



## 2026-12-27 12:55Z
The bond orders and the O C O / C O O tie are merged (litlfred/qou#20527, #20599). Still open: the selection over electron assignments, which needs a rule for which letters a double bond puts into the chain.
