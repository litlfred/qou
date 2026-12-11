---
# qou-3tsk
$schema: bean/1.0.0
title: 'Fix agreement (disagree): bring-orbifold-signatures (Bring''s surface)'
status: todo
type: task
created_at: 2026-12-07T23:43:55Z
updated_at: 2026-12-07T23:43:55Z
parent: qou-lfe3
---

Independent proof-narrative-lean-equiv review, 2026-12-07 (epic qou-lfe3), recorded in folio/quantum-observable-universe/brings-surface/bring-orbifold-signatures.qa.json.

Finding: disagree: item (ii) rests on the sigRefl table, which BringOrbifoldSignatures.lean:59 says 'is data checked here for consistency, not derived'.

Fix per result-completeness: narrow the statement or restate/strengthen the Lean until they say the same thing (never weaken the Lean to pass); or restate unproved parts as a conjecture with a bean, or cite with provedIn. Math change: ask the owner on a card before the PR. Agreement verdict afterwards from a reviewer who did not write the fix.
