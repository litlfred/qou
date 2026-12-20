import QOU.Transcendental.BraidKnotOctonion.WhiteheadPhaseAlgebra.TendstoCenterLinearPhase
import QOU.Transcendental.BraidKnotOctonion.WhiteheadPhaseAlgebra

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.WhiteheadPhaseAlgebra`: `whiteheadLinkPhase_arg_at_half_even`. Statement and proof unchanged. -/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **Exact vanishing of the Fresnel quadratic at the even central row `N = 2m, n = m` (`qou-t2sc`):**
At `N = 2m` and `n = m` (`m > 0`), the total Whitehead phase argument simplifies to `(m - 1)π/4`. -/
theorem whiteheadLinkPhase_arg_at_half_even (m : ℕ) (hm : 0 < m) :
    -((m : ℝ) * ((m : ℝ) + 1 - 2 * (m : ℝ)) * π / (2 * (2 * (m : ℝ)))) =
      (m : ℝ) * π / 4 - π / 4 := by
  have hm' : (m : ℝ) ≠ 0 := by
    have : (0 : ℝ) < m := by exact_mod_cast hm
    exact ne_of_gt this
  field_simp
  ring

end QOU.Knot.FigureEightVolume
