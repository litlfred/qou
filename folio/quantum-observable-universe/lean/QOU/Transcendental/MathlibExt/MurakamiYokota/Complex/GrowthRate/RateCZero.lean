import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.GrowthRate.ContinuousOnRateC

/-!
# The growth rate for small parameters: `rateC_zero`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `rateC_zero`
-/

set_option autoImplicit false

open Complex Filter Topology Set ClausenFunctionMathlibFiller
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo continuousOn_cLiTwo_closedBall)

namespace MathlibExt.MurakamiYokota

/-- The growth rate at `u = 0`. -/
theorem rateC_zero (y : ℝ) : rateC 0 (y * I) = -Cl_2 y / Real.pi := by
  have hpi := Real.pi_pos.ne'
  have h1 : cLiTwo (exp (-(y * I))) = (starRingEnd ℂ) (cLiTwo (exp (y * I))) := by
    rw [← cLiTwo_conj, ← Complex.exp_conj]; simp
  have h2 : expoC 0 (y * I) = ((-2 * Cl_2 y : ℝ) : ℂ) * I := by
    rw [expoC, zero_mul, zero_add, sub_zero, sub_zero, h1, ← im_cLiTwo_exp]
    apply Complex.ext <;> simp <;> ring
  have hpc : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast hpi
  have h3 : expoC 0 (y * I) / xiC 0 = ((-Cl_2 y / Real.pi : ℝ) : ℂ) := by
    rw [h2, xiC]; push_cast; field_simp; ring
  rw [rateC, h3, Complex.ofReal_re]

end MathlibExt.MurakamiYokota
