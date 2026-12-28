import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.LinearCombination

/-!
# The odd geometric kernel over a commutative ring

Let `u`, `v`, `w` be inverses of `1 - x`, `1 + x`, `1 - x²` in a commutative ring. Then
`x u + x v = 2 x w`, and this is a partial sum of the odd geometric series plus its remainder.
-/

namespace MathlibExt.OddGeometricKernel

variable {R : Type*} [CommRing R] {x u v : R}

/-- `x / (1 - x) + x / (1 + x) = 2 x / (1 - x²)`. -/
theorem kernel_eq {w : R} (hu : (1 - x) * u = 1) (hv : (1 - -x) * v = 1)
    (hw : (1 ^ 2 - x ^ 2) * w = 1) : x ^ 1 * u - (-x) ^ 1 * v = 2 * x * w := by
  linear_combination (x * (1 + x) * w) * hu + (x * (1 - x) * w) * hv - (x * u + x * v) * hw

/-- The partial sums and the remainder of the odd geometric series. -/
theorem sum_add_remainder (hu : (1 - x) * u = 1) (hv : (1 - -x) * v = 1) (N : ℕ) :
    x ^ 1 * u - (-x) ^ 1 * v =
      (∑ n ∈ Finset.range N, (1 - (-1) ^ n) * x ^ n) + (x ^ N * u - (-x) ^ N * v) := by
  induction N with
  | zero => simp only [Finset.range_zero, Finset.sum_empty]; linear_combination hv - hu
  | succ N ih =>
    rw [ih, Finset.sum_range_succ, neg_pow x N, neg_pow x (N + 1)]
    linear_combination x ^ N * hu - (-1) ^ N * x ^ N * hv

end MathlibExt.OddGeometricKernel
