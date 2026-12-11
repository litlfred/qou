---
# qou-ojo2
$schema: bean/1.0.0
title: 'Fix agreement (disagree): descartes-elliptic-curve (Bring''s surface)'
status: todo
type: task
created_at: 2026-12-07T23:43:58Z
updated_at: 2026-12-07T23:43:58Z
parent: qou-lfe3
---

Independent proof-narrative-lean-equiv review, 2026-12-07 (epic qou-lfe3), recorded in folio/quantum-observable-universe/brings-surface/descartes-elliptic-curve.qa.json.

Finding: disagree: descartes-elliptic-curve.lean:77-82 introduces p_z, r_z as free lets and proves only their s-substitution; nothing connects them to the colour cubic via X = x-(z+1)/3, and the s-form with (s^2+s-1) is not proved.

Fix per result-completeness: narrow the statement or restate/strengthen the Lean until they say the same thing (never weaken the Lean to pass); or restate unproved parts as a conjecture with a bean, or cite with provedIn. Math change: ask the owner on a card before the PR. Agreement verdict afterwards from a reviewer who did not write the fix.
