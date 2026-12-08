---
# qou-lcen
$schema: bean/1.0.0
title: 'Fix agreement (vacuous): sw-period-residue-sum (Bring''s surface)'
status: todo
type: task
created_at: 2026-12-07T23:44:01Z
updated_at: 2026-12-07T23:44:01Z
parent: qou-lfe3
---

Independent proof-narrative-lean-equiv review, 2026-12-07 (epic qou-lfe3), recorded in folio/quantum-observable-universe/brings-surface/sw-period-residue-sum.qa.json.

Finding: vacuous: the headline identity is the structure field period_eq (sw-period-residue-sum.lean:73); period_eq_zero_of_total_residue_vanishes (:110) is rw [S.period_eq, h, mul_zero].

Fix per result-completeness: narrow the statement or restate/strengthen the Lean until they say the same thing (never weaken the Lean to pass); or restate unproved parts as a conjecture with a bean, or cite with provedIn. Math change: ask the owner on a card before the PR. Agreement verdict afterwards from a reviewer who did not write the fix.
