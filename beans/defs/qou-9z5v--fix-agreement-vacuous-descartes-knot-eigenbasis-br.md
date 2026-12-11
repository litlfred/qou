---
# qou-9z5v
$schema: bean/1.0.0
title: 'Fix agreement (vacuous): descartes-knot-eigenbasis (Bring''s surface)'
status: todo
type: task
created_at: 2026-12-07T23:43:58Z
updated_at: 2026-12-07T23:43:58Z
parent: qou-lfe3
---

Independent proof-narrative-lean-equiv review, 2026-12-07 (epic qou-lfe3), recorded in folio/quantum-observable-universe/brings-surface/descartes-knot-eigenbasis.qa.json.

Finding: vacuous: descartes-knot-eigenbasis.lean:577-584 witnesses with 'tr := fun n x => (n / 2 + 1 : N) * x', 'trSummand := fun _ _ x => x', independent of the Hecke algebra.

Fix per result-completeness: narrow the statement or restate/strengthen the Lean until they say the same thing (never weaken the Lean to pass); or restate unproved parts as a conjecture with a bean, or cite with provedIn. Math change: ask the owner on a card before the PR. Agreement verdict afterwards from a reviewer who did not write the fix.
