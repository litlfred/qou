---
# qou-ij8q
title: 'Fix agreement (disagree): photon-cartan-split (Bring''s surface)'
status: todo
type: task
created_at: 2026-12-07T23:44:00Z
updated_at: 2026-12-07T23:44:00Z
parent: qou-lfe3
---

Independent proof-narrative-lean-equiv review, 2026-12-07 (epic qou-lfe3), recorded in folio/quantum-observable-universe/brings-surface/photon-cartan-split.qa.json.

Finding: disagree: lean.ref offdiag_eq_neg_tauP_eq_kappa4 (PhotonCartanSplit.lean:207) proves item 4 only; items 1-5 are sorry-free siblings; no narrative proof (no proofs[] entry, no inline Proof).

Fix per result-completeness: narrow the statement or restate/strengthen the Lean until they say the same thing (never weaken the Lean to pass); or restate unproved parts as a conjecture with a bean, or cite with provedIn. Math change: ask the owner on a card before the PR. Agreement verdict afterwards from a reviewer who did not write the fix.
