import QOU.Transcendental.MassTheory.DilogLimitError.OneStep
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit.PartialProductLogEq

/-!
# The finite quantum dilogarithm, with a two-sided error

Part of the error bound for the `q → 1` limit of the quantum dilogarithm. The overview is in
`QOU/Transcendental/MassTheory/DilogLimitError.lean`.

Archimedean step: T1 `log_partialProduct_bounds`
-/

set_option autoImplicit false

namespace QOU.Archimedean
open _root_.QPochhammer

/-- **The limit with its error, for every `n`.** Let `0 ≤ x < 1`, `0 < q < 1`, `ℓ = -log q`,
    `y = x qⁿ`. Then `ℓ log Φ_n(x; q)` exceeds
    `Li₂(x) - Li₂(y) + (ℓ / 2) (log (1 / (1 - x)) - log (1 / (1 - y)))`
    by at least `0` and at most `(ℓ² / 12) (x / (1 - x) - y / (1 - y))`. -/
theorem log_partialProduct_bounds {q x : ℝ} (hq0 : 0 < q) (hq1 : q < 1) (hx0 : 0 ≤ x)
    (hx1 : x < 1) (n : ℕ) :
    0 ≤ -Real.log q * Real.log (partialProductLocal q x n)
        - (LiTwo x - LiTwo (x * q ^ n))
        - -Real.log q / 2 * (-Real.log (1 - x) - -Real.log (1 - x * q ^ n)) ∧
      -Real.log q * Real.log (partialProductLocal q x n)
        - (LiTwo x - LiTwo (x * q ^ n))
        - -Real.log q / 2 * (-Real.log (1 - x) - -Real.log (1 - x * q ^ n)) ≤
        Real.log q ^ 2 / 12 * (x / (1 - x) - x * q ^ n / (1 - x * q ^ n)) := by
  have hlt : ∀ k : ℕ, x * q ^ k < 1 := fun k =>
    (mul_le_of_le_one_right hx0 (pow_le_one₀ hq0.le hq1.le)).trans_lt hx1
  rw [partialProduct_log_eq q x n fun k _ => sub_pos.2 (hlt k)]
  induction n with
  | zero => simp
  | succ n ih =>
    have hs := liTwo_step_bounds hq0 hq1 (mul_nonneg hx0 (pow_nonneg hq0.le n)) (hlt n)
    rw [Finset.sum_range_succ, pow_succ, ← mul_assoc x]
    constructor
    · linarith [ih.1, hs.1]
    · linarith [ih.2, hs.2]

end QOU.Archimedean
