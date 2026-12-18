---
# qou-sprt
$schema: bean/1.0.0
title: 'Exact (sparse) re-test of the T / 3He separation in positive_sector_operator_selection at A=3'
status: completed
type: task
priority: normal
tags:
    - exact-solutions
    - claim-status
created_at: 2026-12-11T21:55:00Z
updated_at: 2026-12-15T00:39:32Z
parent: qou-dglp
---

The qou-dglp audit found that the A=3 T/³He separation reported by computations/probes/positive_sector_operator_selection_probe.py is not settled in exact arithmetic. A dense exact simplex over 216 variables did not finish in 20 min. Float sampling finds a shared support, e.g. {129} = L₊⊗L₊⊗L₊, which is exactly feasible and within 1e-16 of optimal but not certified. Owner ruling 2026-12-11, *"Mark conjectural (Recommended)"*: the citation in k_versus_selected_operator stays, marked unverified, until this re-test.

Do: compute the exact optimal partition (owner ruling 'Optimal partition') at A=3 for T and ³He, using a sparse or Kronecker-structured exact LP (the LP is a tensor product of the A=1 structure), and decide whether their optimal faces are disjoint.

Done when: the separation is proved or refuted with a certificate in ℚ (or ℚ(q) as needed), and the citation status is updated on a card.

## 2026-12-15 — exact re-test done (thread "Work the strangler and mass-formula beans", session https://claude.ai/code/session_01Qmmkt5DCoqzswwWafzPcYV)
Branch claude/sprt-exact-optimal-partition-2026-12-15 @ 1d2edf6ac5f, preregistered at 967aa8fb790. computations/probes/sprt_exact_optimal_partition/ (PREREG.md, RESULTS.md). Certified exactly in ℚ at q = 11099/10000 and 111/100, and in ℚ(q) on [11099/10000, 111/100] ∋ q₀: T and ³He have the SAME optimal partition, B = {σ₁, L₊, L₋}^⊗3, binding row σ₁⊗σ₁⊗σ₁; the values differ only by a_p/a_n ≈ 1.12056. The earlier 6 vs 9 supports were vertices of one 27-word face. Waiting on the owner's card for the PR and the citation status.

2026-12-15: owner card 00:17Z "PR: certificate + fix probe notes". PR #14508 (issue #14502) at bcb015c96, handed to the merge steward. Close this bean when it merges.

2026-12-15: done. PR #14508 merged (issue #14502). T and ³He share the optimal partition {σ₁, L₊, L₋}^⊗3 at A = 3 (exact, ℚ and ℚ(q) on an interval containing q₀); the separation citation is marked refuted in the three probes; owner-rulings row 2026-12-15.
