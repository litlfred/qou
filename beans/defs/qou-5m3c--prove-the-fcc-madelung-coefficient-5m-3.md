---
# qou-5m3c
$schema: bean/1.0.0
title: Prove the A^(-2/3) coefficient 5M/3 of prop:fcc-site-sum-ball-limit (full proof, van der Corput)
status: in-progress
type: task
priority: normal
tags:
    - lean
    - observations
    - coulomb
    - number-theory
created_at: 2026-12-15T14:45:00Z
updated_at: 2026-12-22T11:20:47Z
parent: qou-rtxm
targets:
    - 'prop:fcc-site-sum-ball-limit'
---

Owner card 2026-12-15 14:37Z: "Full proof with van der Corput". Goal: in Lean,
S_A = (3/5)A^2/rho_A - (M/a) A + o(A) for the FCC ball site sum, so c_E(A)/c_fcc = 1 + (5M/3)A^(-2/3) + o(A^(-2/3)).
Follows qou-ver3 (merged, PR #14748), which proved the O(A) bound by cube-cross smearing.

Probe (preregistered, project files fcc-5M3-2026-12-15/): E(A) = (S_A - (3/5)A^2/rho)/A + M/a ~ 0.49 A^(-1/3)
with O(1)·A^(-1/3) shell noise, up to A = 1.07e6; random-centre balls agree; the integrated lattice-point error is O(R).

Plan (see plan.md in the project files):
1. Kusmin-Landau first-derivative test and the van der Corput second-derivative test for sum e(f(n)).
2. Euler-Maclaurin with the Bernoulli B2 Fourier series: sum_z g(z) - int g = sum_h c_h int g'' e(ht).
3. Cap-local band equidistribution: sum over FCC a with a/|a| in a cap of size L of beta(R - |a|) = (1/2)int + o(L^2),
   uniformly, for L >= R^(0.9); slicing along the axis closest to the cap normal.
4. Energy bookkeeping with the cube cross: bulk pair sum (A/2)G + O(A^(2/3)); cross term -(pi/4)A + o(A)
   (radial first moment); surface self-energy E(sigma) = o(A) by patches of size L (patch charges o(L^2)).
5. Define the constant intrinsically, -M/a := G/2 - Epair(0)/2 - pi/4, and assemble.
Follow-up (separate): identify this M with the Ewald value 0.895873 of Coldwell-Horsfall and Maradudin.

Progress 2026-12-15:
- Toolkit merged (PR #14848, issue #14840): vdc2_seq, em3, P2_trunc, row_P2, row_em, second_diff.
- Radial part proved in Lean (branch claude/5m3-radial-*, not yet a PR): QOU/Transcendental/Radial/,
  radial_little_o: sum over FCC of (R - |a|)_+ = pi R^4/6 + o(R^2); radial_bound gives
  (18 delta + 66 eta + 33/(H+1)) R^2 + 1960 (H+1) eta^-3 R^(3/2) + O(R). Step C's sum is the ring identity
  QOU/Core/FccRadialFaulhaber.lean. Standard axioms only.
- Assembly proved under one premise (commit 38b5d225483): fccBall_madelung, |S_A - (6/5)A^2/rho + c A| <= eps A,
  c = Epair(iota 0) + sum' (Epair(iota w) - 1/|iota w|) + pi/2, given class FccBallSurfaceEnergySmall
  (surface self-energy o(A)). 13 one-theorem modules under Radial/ and FccMadelung/; standard axioms.
- Next: discharge the premise, tracked in qou-5m3s.

## Done when
The expansion with o(A) is proved in Lean, sorry-free, no measured input, and the block's note states it.
