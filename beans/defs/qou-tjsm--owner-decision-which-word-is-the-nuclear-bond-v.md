---
# qou-tjsm
$schema: bean/1.0.0
title: 'Owner decision: which word is the nuclear bond (V³, non-trivial-at-q=1 rule, σ−h/2, or TL e)'
status: completed
type: task
priority: high
created_at: 2026-11-29T23:15:00Z
updated_at: 2026-12-14T23:53:10Z
parent: qou-qdpz
---

Formalize-first pass done in PR #10476 (BondWordOptions.lean). Proved: L(1)>0 iff the bond permutation is non-trivial. A: V(1)V(2)²V(1)V(2)² is a 3-cycle (drop 2 ln 2), passes reading 3 only for q>1.107135 (q₀ 0.0028 above), two tied words with different r₂. B: V³ admissible, classically vacuum. C: σ−h/2 fails reading 3 for all q>1 with h²≤1/4. D: e=q−σ, L₂=ln[2]_q exactly, passes reading 3 on (1,1.3), outside the γγ grammar. Owner said 'Explore all the options. See what we can derive formalize first' (22:46Z); the choice itself is still the owner's.

Source: thread "Map the open problems behind the accuracy gap" (2026-11-29), map https://claude.ai/artifact/KZbKapybNbD2uVwDsFjwgx, notes /mnt/project-files/accuracy-gap-problems-2026-11-29/.

## Done when
The owner has ruled on the bond letter and, for A, on the tie.



## 2026-12-14 — reconciled (completed) in the milestone-backlog drain (qou-sfms, batch A)
Evidence: the owner ruled on 2026-12-03 (docs/coordination/owner-rulings.md rows of that date; audit docs/audits/2026-12-03-bond-letter-comparison.md §7-9; PR #11078): bond words use only the junction vertices V(1), V(2); after searching junction words to 10 vertices (none non-trivial passes reading 3 on all of (1, q0]), the card 'Keep V(2)3, search 9-10 first' keeps the bond letter V(2)³, which also settles the V(1)³/V(2)³ tie and drops option A. The spin reading was recorded as a negative; gap A (the wrong isospin sign at order h³) stays open as its own question.
Thread: Reconcile the compute and accuracy backlog (session https://claude.ai/code/session_01Qmmkt5ZMWZazqDu6gwQaua).
