---
# qou-1v9j
$schema: bean/1.0.0
title: 'Fix agreement (disagree): photon-augmentation-jet (Bring''s surface)'
status: todo
type: task
created_at: 2026-12-07T23:44:00Z
updated_at: 2026-12-07T23:44:00Z
parent: qou-lfe3
---

Independent proof-narrative-lean-equiv review, 2026-12-07 (epic qou-lfe3), recorded in folio/quantum-observable-universe/brings-surface/photon-augmentation-jet.qa.json.

Finding: disagree: hecke_sub_mul_self (PhotonJet.lean:53) proves the generator identity only; I = I^2 for the ideal is not in Lean (.ts admits it) and the sign-augmentation case is not stated.

Fix per result-completeness: narrow the statement or restate/strengthen the Lean until they say the same thing (never weaken the Lean to pass); or restate unproved parts as a conjecture with a bean, or cite with provedIn. Math change: ask the owner on a card before the PR. Agreement verdict afterwards from a reviewer who did not write the fix.
