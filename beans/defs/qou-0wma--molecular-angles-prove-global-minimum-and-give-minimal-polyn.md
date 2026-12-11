---
# qou-0wma
$schema: bean/1.0.0
title: 'Molecular angles: prove the symmetric critical points are global minima (CH₄, NH₃, H₂O, C₂H₄) and give each angle''s minimal polynomial over ℚ(q)'
status: todo
type: task
priority: normal
tags:
    - exact-solutions
    - compute-accuracy
created_at: 2026-12-11T05:08:17Z
updated_at: 2026-12-11T12:28:27Z
parent: qou-n72n
---

Producer: `computations/molecular_angle_master_table.py` (PR #13420). Energy E = Σ_{i<j} w_i w_j/|p_i − p_j| on (S²)^N, weights q (bond), q² (double), q³ (lone pair).

State as of #13420: an analytic Riemannian Hessian at 100 dps shows each symmetric point is a strict local minimum modulo rotations (proved). Global minimality is only SUPPORTED by an exploratory deterministic coarse search (96/96 Halton starts per molecule end at E*). That is not a proof.

## To do

1. **Global minimum (proof).** Either eliminate the full critical-point system (Gröbner basis / resultants after fixing the rotation gauge, polynomial in the coordinates and the inverse distances), enumerate ALL real critical points and compare energies; or use interval arithmetic (branch-and-bound over a fundamental domain of (S²)^N / SO(3) with rigorous enclosures of E). Literature first: the weighted Thomson problem, Schwartz's proof for N = 5, and the N = 4 case.
2. **Exact algebraic form.** Give the minimal polynomial over ℚ(q) of cos θ for H₂O (the two-variable system in a, b; eliminate b) and for C₂H₄ (one variable in ψ), alongside NH₃'s cubic 3q⁴(1+c)³ = 8c² (c = cos of the bond-to-lone-pair-axis angle, −1 < c < 0). Name which real root is the angle, and have the producer evaluate that root with mpmath.

## Done when

The witness states global minimality as proved, with the method named, and carries the three minimal polynomials and the root selection.

## 2026-12-11 — exact algebraic forms DONE (PR #13420, head 3dd56c8e); global-minimum proof still OPEN

With Q = q⁴, each angle is the unique real root of an explicit cubic over ℚ(q), written with the real Cardano formula (sqrt and cbrt only). There is no root-finding in `molecular_angle_master_table.py` or `master_atlas_jacobian_80dps.py`, and the non-exact ratchet is green.

- NH₃: 3Q(1+c)³ − 8c² = 0, −1 < c < 0, and cos∠HNH = (3c²−1)/2.
- C₂H₄: s = sin(∠HCH/4), 4q s³ + 2s² − 1 = 0.
- H₂O: X = cos²(∠HOH/2), 48Q²X³ + (−136Q²+40Q−1)X² + (123Q²+12Q)X − 36Q² = 0, and cos∠HOH = 2X − 1. Y = cos² b (lone pair) is the same cubic with Q → 1/Q.

At the pin, the one-real-root property (Cardano D > 0) and the gradient conditions (≤ 2.9e-101) are asserted in the witness.

Still open, and the reason this bean stays todo: item 1, a PROOF that these symmetric critical points are the global minima of the full problem. The Hessian shows strict local minima (proved); the 96/96 coarse search is exploratory.
