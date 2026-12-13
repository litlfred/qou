# Preregistration: graviton idempotent from a symmetric self-duality (2026-12-13)

Beans: qou-l0k8 (graviton idempotent g), qou-6lg3 (S_cell, F14), qou-cm42 (N28). Epic qou-4iop.
Written before any Lean or probe is run. Not blind: the algebra (G1 below) was sketched first.

## Hypotheses

- **G1 (construction).** Let s = P_+(r⊗r) and E = e⊗e in End(X⊗X). Suppose a point/copoint
  pair (eta: 1 -> X⊗X, eps: X⊗X -> 1) with eps∘eta = d·id_1, d invertible, and eta, eps fixed by s
  (eta lies in the symmetric residual square). Then P_0 := d^{-1} eta∘eps and g := s - P_0 satisfy
  every equation of def:graviton (g² = g, gs = sg = g, gE = Eg = 0, gP_0 = P_0 g = 0), and
  tr g = tr s - tr(id_1). Prediction: holds, provable in Lean over any field, no monoidal structure.
- **G2 (rank count, exact).** In the matrix model X = K ⊕ K^n, e the projector on K, the standard
  symmetric form on K^n: rank g = n(n+1)/2 - 1. Prediction: n = 1 gives g = 0 (no graviton);
  n = 3 gives 5; n = 4 (the frame dim of N46) gives 9.
- **G3 (obstruction on A^(H)).** With tr r = [2]_q - 1 (rem:higgs-vacuum-residual-graviton item 2),
  and the classical count tr P_+(r⊗r) = d(d+1)/2 with d = tr r, tr g = (d-1)(d+2)/2 = |Q|(|Q|+3)/2,
  |Q| = [2]_q - 2. Prediction: identity holds exactly; reported as a Reading-level coincidence check
  only (layer straddle: classical count with a q-dimension), never as evidence.

## Pass / fail

- G1 passes if the Lean file compiles lean-direct (-DautoImplicit=false), no sorry, axioms only
  propext / Classical.choice / Quot.sound. Fails otherwise; then reported as open.
- G2 passes if exact Fraction rank equals the prediction for n = 1..5.
- No Conditional row, no number in the paper moves. No measured value in any proof.
- Literature comparison (S_cell vs a cosmological constant in Planck units, Dupuis-Girelli
  q = exp(-hbar G sqrt(Lambda)/c)) is a comparison line only.

## Addendum, post hoc (not preregistered): bidoublet probe

`bidoublet_probe.py` was written and run after the hypotheses above, so it is a post-hoc check, not a preregistered test.
Setup: X = M_2 over Q, vacuum id, copoint tr, s = P_+(r (x) r) on the residual sl(2).
Outcome: rank r = 3, d = 3, all `def:graviton` equations hold, rank g = 5, g commutes with two generic conjugations,
[2]^2 - 1 = [3] and [3]^2 = [5] + [3] + 1 symbolically. Lean counterpart: `bidoublet_graviton_ne_zero`.
