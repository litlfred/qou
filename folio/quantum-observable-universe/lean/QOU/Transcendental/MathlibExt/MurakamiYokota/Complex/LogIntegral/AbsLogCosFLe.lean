import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.LogIntegral.AbsCosFLe

/-!
# The integral of the logarithm of the factors: `abs_log_cosF_le`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `abs_log_cosF_le`
-/

set_option autoImplicit false

open Filter Topology Set MeasureTheory ClausenFunctionMathlibFiller
open BlochWignerLobachevsky (Cl_2_neg)

namespace MathlibExt.MurakamiYokota

/-- The bound `|log |cosF b x|| ≤ C + |log |x - (|b|)||`. -/
theorem abs_log_cosF_le {b y : ℝ} (hb0 : b ≠ 0) (hb : |b| ≤ 1 / 10) (hy : y ≤ 11 / 2) :
    ∃ C : ℝ, 0 < C ∧ ∀ x ∈ Icc 0 y, ∀ r : ℝ, 0 < r → r ≤ |x - (|b|)| →
      |Real.log (|cosF b x|)| ≤ C + |Real.log r| := by
  obtain ⟨c, hc, h⟩ := cosF_lower hb0 hb hy
  refine ⟨|Real.log c| + Real.log 4 + 1, by positivity, fun x hx r hr hxr => ?_⟩
  have h1 := h x hx
  have h2 : c * r ≤ |cosF b x| := (mul_le_mul_of_nonneg_left hxr hc.le).trans h1
  have h3 := Real.log_le_log (by positivity) h2
  rw [Real.log_mul hc.ne' hr.ne'] at h3
  have h4 := Real.log_le_log ((by positivity : 0 < c * r).trans_le h2) (abs_cosF_le b x)
  have := neg_abs_le (Real.log c)
  have := neg_abs_le (Real.log r)
  have : 0 ≤ Real.log 4 := Real.log_nonneg (by norm_num)
  rw [abs_le]
  constructor <;> linarith [abs_nonneg (Real.log c), abs_nonneg (Real.log r)]

end MathlibExt.MurakamiYokota
