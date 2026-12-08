---
# qou-2rpm
$schema: bean/1.0.0
title: 'Fix agreement (vacuous): cohomological-embedding (Bring''s surface)'
status: todo
type: task
created_at: 2026-12-07T23:43:56Z
updated_at: 2026-12-07T23:43:56Z
parent: qou-lfe3
---

Independent proof-narrative-lean-equiv review, 2026-12-07 (epic qou-lfe3), recorded in folio/quantum-observable-universe/brings-surface/cohomological-embedding.qa.json.

Finding: vacuous: cohomological-embedding.lean:109-124 concludes exists ce, ce.genus = 4 witnessed by 'genus := 4 / genus_eq := rfl'; the genus is not deduced from the knot hypotheses of (iv).

Fix per result-completeness: narrow the statement or restate/strengthen the Lean until they say the same thing (never weaken the Lean to pass); or restate unproved parts as a conjecture with a bean, or cite with provedIn. Math change: ask the owner on a card before the PR. Agreement verdict afterwards from a reviewer who did not write the fix.
