---
# qou-5m3s
$schema: bean/1.0.0
title: 'Discharge FccBallSurfaceEnergySmall: surface-layer self-energy E(h,h) = o(A) for FCC ball fillings'
status: in-progress
type: task
priority: normal
tags:
    - lean
    - coulomb
    - number-theory
created_at: 2026-12-15T20:30:00Z
updated_at: 2026-12-22T11:20:47Z
parent: qou-rtxm
---

Tracks the one premise of fccBall_madelung (QOU/Transcendental/FccMadelung/MadelungAssembly.lean,
branch claude/5m3-radial-1797351098). Owner card 2026-12-15 18:11Z "Premise first, then discharge";
owner 19:47Z: "The only assumption is that the surface layer's self-energy is o(A). can we prove explicitly?"

Premise: h = fP - gB rho (cube-cross smeared filling minus uniform ball), |E(h,h)| <= eps * A for N large.
Note E(h,h) = E(fP,fP) - E(u,u) - 2E(h,u), so it carries the whole surface term; no shortcut.

Plan (real space, no cusp forms):
1. Weighted cap lemma: for fixed smooth psi on S^2, sum_{a in P} psi(a/|a|) = (rho^3/6) int psi + o(R^2),
   generalising radial_little_o / count_little_o (rows, EM2, van der Corput) with smooth angular weights.
2. Near/far split of the kernel at D = eps R: near part <= C D ||h||_2^2; far kernel smooth.
3. Smooth angular partition at scale theta; patch multipoles: charges o(R^2) from step 1, dipoles O(R^2 L log R).
Expected true size O(R^2 log R) (Jarnik-type); the explicit rate follows the rate of step 1.

Progress 2026-12-15 (PR #15066, owner card 21:09Z "PR now, discharge as follow-up"):
- Proved and in the PR: near_energy (SurfaceNearField), far_field (SurfaceFarField).
- Remaining: patch charges Q_j = o(R^2), i.e. a weighted FCC ball count. Scratch (compiles, not in the PR):
  row_P2_bv, full_row_w, stepA_w in project files fcc-5M3-2026-12-15/lean/discharge/ (SAw.lean, built by mkSA.py).
  Design notes and the obstacle (weighted Steps B/C) in fcc-5M3-2026-12-15/plan.md.

## Done when
FccBallSurfaceEnergySmall is an instance proved in Lean, sorry-free, standard axioms, so fccBall_madelung is unconditional.



Filing note 2026-12-22: its old parent qou-5m3c was a task, which beans does not accept as a parent, so it is now filed under milestone qou-rtxm. It still belongs with qou-5m3c (Madelung coefficient 5M/3).
