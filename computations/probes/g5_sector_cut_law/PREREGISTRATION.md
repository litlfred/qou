# Preregistration: does an isospin sector carry the cut law? (gap G5, 2026-12-07)

Committed before any probe is run. Exact arithmetic only (sympy rationals and symbolic `q`); no measured value.

## Question

`chain_tr` (`AtomWordCutTrace.lean`) makes `ln tr` additive over the pieces of a chain word for the Markov
trace. Gap G5 asks whether the isospin energy reads the bond structure, i.e. whether the same additivity holds
once the trace is resolved into isospin sectors `T`. The Markov trace is a weighted sum of sector characters,
`tr = Σ_λ w_λ χ_λ`. On the parabolic subalgebra `H_m ⊗ H_{n−m}` a sector character restricts by the
Littlewood–Richardson (for two rows: Clebsch–Gordan) rule, `χ_λ(a b) = Σ c^λ_{μν} χ_μ(a) χ_ν(b)`, which is a sum,
not a product. Prediction: sector characters break the cut law, and only the first-order (tangent) term is
additive over bonds.

## Tests

- **P1 (cut law in a sector fails).** Build the Jimbo R-matrix action of `H_4(q)` on `(C²)^{⊗4}`, with
  `T² = (q − q⁻¹)T + 1`. On the `T = 0` highest-weight space (dimension 2, the Specht module `S^{(2,2)}`), compute
  `D = 2 χ(T_1 T_3) − χ(T_1) χ(T_3)` symbolically. Pass if `D ≠ 0` as a function of `q`. Predicted:
  `D = (q + q⁻¹)²`.
- **P2 (explicit model).** The 2×2 matrices `T_1 = T_3 = [[−q⁻¹, q], [0, q]]`, `T_2 = [[q, 0], [q⁻¹, −q⁻¹]]`
  satisfy the `H_4` relations and have the same character as P1's `T = 0` block on `T_1, T_3, T_1T_3, T_1T_2`.
  Pass if all relations hold and the four character values agree.
- **P3 (Markov trace keeps the cut).** For the Ocneanu-type weighted sum over all sectors of `(C²)^{⊗4}` with the
  quantum-trace weights `[2T+1]_q`, `tr(T_1T_3) · tr(1) = tr(T_1) tr(T_3)` holds. Pass if exact.
- **P4 (first order is additive).** For `X_e` conjugates of `T_1` (bond letters `T_1, T_2, T_3`, a tree on 4
  strands), the `ε¹` coefficient of `χ_λ(∏_e (1 + ε X_e))` equals `|E| χ_λ(T_1)` in every sector `λ`. Pass if exact.
  Also report the `ε²` connected term `χ_λ(X_e X_{e'}) f − χ_λ(X_e) χ_λ(X_{e'})` for adjacent bonds; prediction:
  nonzero in the `T = 0` and `T = 1` sectors, so additivity stops at first order.
- **P5 (q-content identity).** For every shape with at most 4 rows and at most 8 boxes, check
  `(q − 1)(q − q⁻¹) Σ_b [c(b)]_q = Σ_{i<4} (q^{ℓ_i} + q^{1−ℓ_i}) − Σ_{i<4} (q^{−i} + q^{1+i})`, `ℓ_i = λ_i − i`,
  symbolically. Pass if exact for all shapes.

## Failure handling

A failed test is reported as failed. No test is changed after its run.
