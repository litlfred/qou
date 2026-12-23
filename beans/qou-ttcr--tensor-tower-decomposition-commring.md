---
# qou-ttcr
$schema: bean/1.0.0
title: 'Complete decomposition of the tensor tower over a commutative ring instead of a field of characteristic 0'
status: completed
type: task
parent: qou-pddf
priority: normal
created_at: 2026-12-23T14:47:48Z
updated_at: 2026-12-23T14:47:48Z
---

Owner 2026-12-23: If a proof is over a field, reprove COMMRING r.

2026-12-23T14:47:48Z, lane R5-N7. Done in Lean and text on local branch tmp-tower2 (bundle round5/e-restricted/ring-forms-tower.bundle). prop:knot-eigenbasis-complete: q and q^(2k) - 1 units, 1 <= k <= max(n,2). New BraidKnotOctonion/{TwoRowMultiplicity,TensorTowerRing,TemperleyLiebFaithfulRing,TensorTowerComplete}. All gates pass. No PR before the owner approves. Follow-up: prop:knot-eigenbasis-detection still rests on the field version.

2026-12-23: merged in PR 18468 at 18:39Z. Closed.
