import QOU.Transcendental.MathlibExt.QEulerSeries.TendstoCPoch

/-!
# `QEulerSeries`, step 11 of 21: `tsum_recTerm_shift`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 tsum_recTerm_shift
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {A : Type*} [NormedCommRing A]
variable [CompleteSpace A]

/-- `(1 − z) Σ zⁿ/(q;q)_n = Σ (zq)ⁿ/(q;q)_n`. -/
theorem tsum_recTerm_shift {q z : A} (hq : ‖q‖ < 1) (hz : ‖z‖ < 1) :
    (1 - z) * ∑' n, recTerm q z n = ∑' n, recTerm q (z * q) n := by
  have hsc : ∀ (c : A) (n : ℕ), recTerm q (z * c) n = c ^ n * recTerm q z n := fun c n => by
    rw [recTerm, recTerm, mul_pow]; ring
  have hs := (summable_recTerm hq hz).of_norm
  have hzq : ‖z * q‖ < 1 := by
    exact (norm_mul_le _ _).trans_lt (mul_lt_one_of_nonneg_of_lt_one_left (norm_nonneg z) hz hq.le)
  have hs' := (summable_recTerm hq hzq).of_norm
  have h1 : ∑' n, (recTerm q z n - recTerm q (z * q) n) = z * ∑' n, recTerm q z n := by
    rw [(hs.sub hs').tsum_eq_zero_add, ← hs.tsum_mul_left]
    simp only [hsc, pow_zero, one_mul, sub_self, zero_add]
    refine tsum_congr fun n => ?_
    rw [← recTerm_step hq z n]; ring
  rw [hs.tsum_sub hs'] at h1
  linear_combination h1

end MathlibExt.QEulerSeries
