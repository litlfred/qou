import Mathlib.Analysis.SpecialFunctions.Trigonometric.Series
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Arsinh
import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs

/-!
# The factor `r/sinh r`

One step of the chain in `FigureEightResurgence.lean`.

`r ≤ sinh r ≤ r cosh r ≤ r e^{r²/2}`.

Archimedean step: T2 one_sub_div_sinh
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- `0 ≤ 1 − r/sinh r ≤ r²/2`. -/
theorem one_sub_div_sinh {r : ℝ} (hr : 0 < r) :
    0 ≤ 1 - r / Real.sinh r ∧ 1 - r / Real.sinh r ≤ r ^ 2 / 2 := by
  have hs := Real.sinh_pos_iff.2 hr
  have h1 : r ≤ Real.sinh r := Real.self_le_sinh_iff.2 hr.le
  have h2 : Real.sinh r ≤ r * Real.cosh r := by
    have hm : MonotoneOn (fun x : ℝ => x * Real.cosh x - Real.sinh x) (Ici 0) := by
      refine monotoneOn_of_deriv_nonneg (convex_Ici 0) (by fun_prop) (by fun_prop) fun x hx => ?_
      rw [interior_Ici] at hx
      have d : HasDerivAt (fun x : ℝ => x * Real.cosh x - Real.sinh x)
          (1 * Real.cosh x + x * Real.sinh x - Real.cosh x) x :=
        ((hasDerivAt_id x).mul (Real.hasDerivAt_cosh x)).sub (Real.hasDerivAt_sinh x)
      rw [d.deriv]
      have := mul_pos (show (0 : ℝ) < x from hx) (Real.sinh_pos_iff.2 hx)
      linarith
    have := hm (mem_Ici.2 (le_refl (0 : ℝ))) (show r ∈ Ici 0 from hr.le) hr.le
    simp only [zero_mul, Real.sinh_zero, sub_zero] at this
    linarith
  constructor
  · rw [sub_nonneg, div_le_one hs]; exact h1
  · have h3 := Real.cosh_le_exp_half_sq r
    have h4 := Real.add_one_le_exp (-(r ^ 2 / 2))
    have h5 : Real.exp (-(r ^ 2 / 2)) * Real.exp (r ^ 2 / 2) = 1 := by rw [← Real.exp_add]; simp
    have h6 : Real.exp (-(r ^ 2 / 2)) ≤ r / Real.sinh r := by
      rw [le_div_iff₀ hs]
      calc _ ≤ Real.exp (-(r ^ 2 / 2)) * (r * Real.exp (r ^ 2 / 2)) := by gcongr; exact h2.trans (by gcongr)
        _ = r * (Real.exp (-(r ^ 2 / 2)) * Real.exp (r ^ 2 / 2)) := by ring
        _ = r := by rw [h5, mul_one]
    linarith

end QOU.QCalculus.FigureEightResurgence
