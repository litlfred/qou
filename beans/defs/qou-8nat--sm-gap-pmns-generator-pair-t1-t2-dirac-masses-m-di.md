---
# qou-8nat
$schema: bean/1.0.0
title: 'SM gap: PMNS generator pair (t1, t2), Dirac masses m_D,i and the tri-bimaximal pattern (N-table F10)'
status: todo
type: task
priority: normal
tags:
    - sm-closure
created_at: 2026-12-13T12:23:36Z
updated_at: 2026-12-15T12:30:00Z
parent: qou-4iop
---

## Gap
The PMNS rows use a generator pair, Dirac masses and a tri-bimaximal pattern that are not located by name on main.

## Lean class / file
not located; seesaw block carries the m_D,3 lock

## What would discharge it
Locate each parameter in Lean, then derive or name it. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
[Derive CKM and PMNS texture parameters](https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuCcZ739hBRBozRPVB7VWyad)

## Source
PR 14071 F10. Epic qou-4iop, milestone qou-htfv.


## 2026-12-15 reconcile (milestone drain round 2, SM-closure batch)
Located on main: tri-bimaximal pattern = §2 of QOU/StandardModel/BringA4SeesawPMNS.lean (radical-free A_4 ⊂ Aut(Σ_4) 6×-scaled projector algebra); generator pair = the Gauss pair z and t_2 of §3 (U_PMNS = U_e† U_TBM, J_CP law 3 D_e² J = ± t_2 (1 − |z|²)); Dirac mass m_D = the seesaw block [[0, m_D],[m_D, M_R]] of §1. None is derived or named in the N-table; derive-or-name stays open (math; feeds qou-zazc).
