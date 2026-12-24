---
# qou-fst6
$schema: bean/1.0.0
title: 'Transfer step: braid relation on S_n, and tie to the concrete H3 engine'
status: completed
type: task
priority: medium
tags:
    - filtration
    - hecke
created_at: 2026-12-17T13:37:44Z
updated_at: 2026-12-22T15:47:44Z
parent: qou-fst0
---

HeckeWordTransferAllLengths proves the quadratic relation for the abstract step. Prove the braid relation for the symmetric-group descent weights and identify the step with QOU.Confinement.HeckeEngine / MarkovPeelH3 on H3.


## 2026-12-22 claimed
Claimed by thread "Prove the Wulff stiffness limit" (lane B2 research, https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA). Plan: abstract braid relation for the transfer step from five descent-weight identities, then the symmetric-group instance on Perm (Fin n), branch claude/fst6-step-braid-2026-12-22.


## 2026-12-22 proved on branch
Branch claude/fst6-step-braid-2026-12-22 (head f227e69): HeckeWordTransferBraid.lean (step_braid from five exchange identities; perm_step_quadratic, perm_step_braid on Perm (Fin n), any distinct i j k) and HeckeWordTransferEngine.lean (mul_right_s0_eq_step, mul_right_s1_eq_step, engine_braid, engine_quadratic_s0 at h = HA). Axioms propext, Classical.choice, Quot.sound only; strangler diff clean. PR waits on the owner card in thread "Prove the Wulff stiffness limit".


## 2026-12-22 — completed
PR #17301 merged to main 2026-12-22 (owner card "Merge it"): HeckeWordTransferBraid.lean (step_braid, perm_step_quadratic, perm_step_braid, perm_step_comm) and HeckeWordTransferEngine.lean (mul_right_s0_eq_step, mul_right_s1_eq_step, engine_braid, engine_quadratic_s0/s1, toCoeff_unit, toCoeff_mul_right_s1_inv).
