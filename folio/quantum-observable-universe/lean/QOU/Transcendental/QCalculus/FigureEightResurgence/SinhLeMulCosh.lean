import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-!
# `sinh r ≤ r cosh r`

One step of the chain in `FigureEightResurgence.lean`.

The derivative of the difference is `r sinh r`.

Archimedean step: T3 sinh_le_mul_cosh
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- `sinh r ≤ r cosh r` for `r ≥ 0`. -/
theorem sinh_le_mul_cosh {r : ℝ} (hr : 0 ≤ r) : Real.sinh r ≤ r * Real.cosh r := by
  have hm : MonotoneOn (fun x : ℝ => x * Real.cosh x - Real.sinh x) (Ici 0) := by
    refine monotoneOn_of_deriv_nonneg (convex_Ici 0) (by fun_prop) (by fun_prop) fun x hx => ?_
    rw [interior_Ici] at hx
    have h := ((hasDerivAt_id x).mul (Real.hasDerivAt_cosh x)).sub (Real.hasDerivAt_sinh x)
    rw [show (fun x : ℝ => x * Real.cosh x - Real.sinh x) = id * Real.cosh - Real.sinh from rfl, h.deriv]
    have := mul_nonneg (le_of_lt (mem_Ioi.1 hx)) (Real.sinh_nonneg_iff.2 (le_of_lt (mem_Ioi.1 hx)))
    simp only [id]; linarith
  have := hm (mem_Ici.2 (le_refl (0 : ℝ))) hr hr
  simp at this; linarith

end QOU.QCalculus.FigureEightResurgence
