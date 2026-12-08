---
# qou-xq9u
$schema: bean/1.0.0
title: 'Fix agreement (vacuous): jet-sw-tau-decomposition (Bring''s surface)'
status: in-progress
type: task
priority: normal
created_at: 2026-12-07T23:43:59Z
updated_at: 2026-12-08T00:24:03Z
parent: qou-lfe3
---

Independent proof-narrative-lean-equiv review, 2026-12-07 (epic qou-lfe3), recorded in folio/quantum-observable-universe/brings-surface/jet-sw-tau-decomposition.qa.json.

Finding: vacuous: referenced decl (:61-64) rewrites the structure field tau_additive (:54); the narrative describes jet_sw_tau_linear_residue_expansion (:114), which derives additivity from map_sum. Fix: repoint lean.ref.

Fix per result-completeness: narrow the statement or restate/strengthen the Lean until they say the same thing (never weaken the Lean to pass); or restate unproved parts as a conjecture with a bean, or cite with provedIn. Math change: ask the owner on a card before the PR. Agreement verdict afterwards from a reviewer who did not write the fix.

2026-12-08: fixed on claude/bring-surface-math-2026-12-08 (head 834386a), independent agreement pass recorded; closes on merge.
