---
# qou-sprt
$schema: bean/1.0.0
title: 'Exact (sparse) re-test of the T / 3He separation in positive_sector_operator_selection at A=3'
status: todo
type: task
priority: normal
tags:
    - exact-solutions
    - claim-status
created_at: 2026-12-11T21:55:00Z
updated_at: 2026-12-11T21:55:00Z
parent: qou-dglp
---

The qou-dglp audit found that the A=3 T/³He separation reported by computations/probes/positive_sector_operator_selection_probe.py is not settled in exact arithmetic. A dense exact simplex over 216 variables did not finish in 20 min. Float sampling finds a shared support, e.g. {129} = L₊⊗L₊⊗L₊, which is exactly feasible and within 1e-16 of optimal but not certified. Owner ruling 2026-12-11, *"Mark conjectural (Recommended)"*: the citation in k_versus_selected_operator stays, marked unverified, until this re-test.

Do: compute the exact optimal partition (owner ruling 'Optimal partition') at A=3 for T and ³He, using a sparse or Kronecker-structured exact LP (the LP is a tensor product of the A=1 structure), and decide whether their optimal faces are disjoint.

Done when: the separation is proved or refuted with a certificate in ℚ (or ℚ(q) as needed), and the citation status is updated on a card.
