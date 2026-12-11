import QOU.Transcendental.MassTheory.A4InterfaceMagnitude.UStarRoot

/-!
# `A4InterfaceMagnitude`, step 5 of 9: `uStar_mem_Ioo`

Split from `QOU.Transcendental.MassTheory.A4InterfaceMagnitude` so that each module carries one archimedean step
(issue #12834). The file's overview is in `A4InterfaceMagnitude.lean`.

Archimedean step: T3 uStar_mem_Ioo
-/

namespace QOU.MassTheory.A4InterfaceMagnitude

open Real

/-- For `D ∈ (0,1)`, the root `u*(D)` lies strictly in `(0, 1/5)`. -/
theorem uStar_mem_Ioo (D : ℝ) (hD0 : 0 < D) (hD1 : D < 1) :
    0 < uStar D ∧ uStar D < 1 / 5 := by
  have h16 : (0:ℝ) ≤ 16 + 20 * D := by linarith
  -- s := √(16+20D) ∈ (4, 6)
  have hs_gt4 : (4:ℝ) < Real.sqrt (16 + 20 * D) := by
    have : (4:ℝ) = Real.sqrt 16 := by
      rw [show (16:ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
    rw [this]
    apply Real.sqrt_lt_sqrt (by norm_num); linarith
  have hs_lt6 : Real.sqrt (16 + 20 * D) < 6 := by
    have h6 : (6:ℝ) = Real.sqrt 36 := by
      rw [show (36:ℝ) = 6 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
    rw [h6]
    apply Real.sqrt_lt_sqrt h16; linarith
  unfold uStar
  constructor
  · linarith
  · linarith

end QOU.MassTheory.A4InterfaceMagnitude
