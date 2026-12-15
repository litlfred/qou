---
# qou-2rpm
$schema: bean/1.0.0
title: 'Fix agreement (vacuous): cohomological-embedding (Bring''s surface)'
status: completed
type: task
priority: normal
created_at: 2026-12-07T23:43:56Z
updated_at: 2026-12-14T23:45:13Z
parent: qou-lfe3
---

Independent proof-narrative-lean-equiv review, 2026-12-07 (epic qou-lfe3), recorded in folio/quantum-observable-universe/brings-surface/cohomological-embedding.qa.json.

Finding: vacuous: cohomological-embedding.lean:109-124 concludes exists ce, ce.genus = 4 witnessed by 'genus := 4 / genus_eq := rfl'; the genus is not deduced from the knot hypotheses of (iv).

Fix per result-completeness: narrow the statement or restate/strengthen the Lean until they say the same thing (never weaken the Lean to pass); or restate unproved parts as a conjecture with a bean, or cite with provedIn. Math change: ask the owner on a card before the PR. Agreement verdict afterwards from a reviewer who did not write the fix.

Reconciled 2026-12-14 (milestone drain qou-sfms, batch C): done on main. The block's latest FRESH proof-narrative-lean-equiv verdict in folio/quantum-observable-universe/brings-surface/cohomological-embedding.qa.json is: pass agent:agreement-rereview-14397 2026-12-14; scripts/result-completeness-ratchet.py on main @ba19585 reports no agreement or vacuity finding for it.
