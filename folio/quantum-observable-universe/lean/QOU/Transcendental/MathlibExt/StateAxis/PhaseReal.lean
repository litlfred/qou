import QOU.Transcendental.MathlibExt.StateAxis.PhaseDefs
import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.CLiTwoConj

/-!
# The phase at the critical point is real

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 phase_real
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

/-- **At `z = −1 + ic` the phase for `A = 2`, `m = −1`** is real, equal to `upper`. -/
theorem phase_real (c : ℝ) : phase 2 (-1) (-1 + c * I) = (upper 2 (-1) (-1 + c * I) : ℝ) := by
  have e : -exp (Real.pi * I * (-1 + c * I)) = ((Real.exp (-(Real.pi * c)) : ℝ) : ℂ) := by
    rw [show (Real.pi * I * (-1 + c * I) : ℂ) = ((-(Real.pi * c) : ℝ) : ℂ) + -(Real.pi * I) by
      push_cast; linear_combination (Real.pi * c : ℂ) * I_sq, exp_add, exp_neg (Real.pi * I), exp_pi_mul_I, ofReal_exp]
    norm_num
  have r : QOU.MathlibExt.cLiTwo ((Real.exp (-(Real.pi * c)) : ℝ) : ℂ) = ((QOU.MathlibExt.cLiTwo ((Real.exp (-(Real.pi * c)) : ℝ) : ℂ)).re : ℂ) := by
    refine (conj_eq_iff_re.1 ?_).symm
    rw [← MathlibExt.FigureEightGrowth.cLiTwo_conj, conj_ofReal]
  rw [phase, upper, e, r]
  have z : ((-1 + c * I) ^ 2 : ℂ) = ((1 - c ^ 2 : ℝ) : ℂ) + ((-(2 * c) : ℝ) : ℂ) * I := by
    push_cast; linear_combination (c : ℂ) ^ 2 * I_sq
  rw [show ((-1 + c * I) ^ 2 : ℂ).re = 1 - c ^ 2 by rw [z, add_re, re_ofReal_mul, I_re, mul_zero, add_zero, ofReal_re], z, show (-1 + c * I).re = -1 by simp, ofReal_re]
  push_cast; ring

end Complex.StateAxis
