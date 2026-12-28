import QOU.Transcendental.QCalculus.FigureEightResurgence.IntegralLeVol

/-!
# The volume as the largest exponent

One step of the chain in `FigureEightResurgence.lean`.

This is the case `x = 1/6` of the general formula.

Archimedean step: T3 integral_two_thirds
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- The largest value of the exponent is the volume over `2π`. -/
theorem integral_two_thirds :
    IntegrableOn (fun s : ℝ => (2 / 3 - Real.sinh (2 / 3 * s) / Real.sinh s) / s ^ 2) (Ioi 0) ∧
    ∫ s in Ioi (0 : ℝ), (2 / 3 - Real.sinh (2 / 3 * s) / Real.sinh s) / s ^ 2 = volR := by
  refine ⟨(integral_le_vol (x := 2 / 3) (by norm_num) (by norm_num)).1, ?_⟩
  have := integral_sinh_ratio (x := 1 / 6) (by norm_num) (by norm_num)
  rw [show 2 * Real.pi * (1 / 6) = Real.pi / 3 by ring] at this
  rw [volR, ← this]
  refine setIntegral_congr_fun measurableSet_Ioi fun s _ => ?_
  rw [show s * (1 - 2 * (1 / 6)) = 2 / 3 * s by ring]; norm_num

end QOU.QCalculus.FigureEightResurgence
