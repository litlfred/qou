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
updated_at: 2026-12-11T05:08:17Z
parent: qou-n72n
---

Producer: `computations/molecular_angle_master_table.py` (PR #13420). Energy E = Σ_{i<j} w_i w_j/|p_i − p_j| on (S²)^N, weights q (bond), q² (double), q³ (lone pair).

State as of #13420: an analytic Riemannian Hessian at 100 dps shows each symmetric point is a strict local minimum modulo rotations (proved). Global minimality is only SUPPORTED by an exploratory deterministic coarse search (96/96 Halton starts per molecule end at E*). That is not a proof.

## To do

1. **Global minimum (proof).** Either eliminate the full critical-point system (Gröbner basis / resultants after fixing the rotation gauge, polynomial in the coordinates and the inverse distances), enumerate ALL real critical points and compare energies; or use interval arithmetic (branch-and-bound over a fundamental domain of (S²)^N / SO(3) with rigorous enclosures of E). Literature first: the weighted Thomson problem, Schwartz's proof for N = 5, and the N = 4 case.
2. **Exact algebraic form.** Give the minimal polynomial over ℚ(q) of cos θ for H₂O (the two-variable system in a, b; eliminate b) and for C₂H₄ (one variable in ψ), alongside NH₃'s cubic 3q⁴(1+c)³ = 8c² (c = cos of the bond-to-lone-pair-axis angle, −1 < c < 0). Name which real root is the angle, and have the producer evaluate that root with mpmath.

## Done when

The witness states global minimality as proved, with the method named, and carries the three minimal polynomials and the root selection.
