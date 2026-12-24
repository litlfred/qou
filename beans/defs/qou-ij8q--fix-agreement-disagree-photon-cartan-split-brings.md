---
# qou-ij8q
$schema: bean/1.0.0
title: 'Fix agreement (disagree): photon-cartan-split (Bring''s surface)'
status: completed
type: task
priority: normal
created_at: 2026-12-07T23:44:00Z
updated_at: 2026-12-22T16:46:04Z
parent: qou-lfe3
---

Independent proof-narrative-lean-equiv review, 2026-12-07 (epic qou-lfe3), recorded in folio/quantum-observable-universe/brings-surface/photon-cartan-split.qa.json.

Finding: disagree: lean.ref offdiag_eq_neg_tauP_eq_kappa4 (PhotonCartanSplit.lean:207) proves item 4 only; items 1-5 are sorry-free siblings; no narrative proof (no proofs[] entry, no inline Proof).

Fix per result-completeness: narrow the statement or restate/strengthen the Lean until they say the same thing (never weaken the Lean to pass); or restate unproved parts as a conjecture with a bean, or cite with provedIn. Math change: ask the owner on a card before the PR. Agreement verdict afterwards from a reviewer who did not write the fix.

2026-12-08: fixed on claude/bring-surface-math-2026-12-08 (head 834386a), independent agreement pass recorded; closes on merge.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), round-5 lane R5-F6a. Re-measuring on main.

## 2026-12-22 closed: re-checked on main 63191e01e9
lean.ref names photon_cartan_split_flag_free (restated 2026-12-22 on an owner card) and the block now has prf:photon-cartan-split. PhotonCartanSplitPeirce.lean and PhotonCartanSplit.lean both compile, no sorry. The statement was restated after the 2026-12-08 agreement pass; a new pass is agent QA, not part of this bean's finding.
(thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE)
