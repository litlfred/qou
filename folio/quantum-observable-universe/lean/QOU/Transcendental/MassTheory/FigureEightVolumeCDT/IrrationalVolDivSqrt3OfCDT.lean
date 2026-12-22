import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.IrrationalSqrt3MulVolOfCDT

/-!
# `FigureEightVolumeCDT`, step 13 of 15: `irrational_vol_div_sqrt3_of_CDT`

Split from `QOU.Transcendental.MassTheory.FigureEightVolumeCDT` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Transcendental.Volumes

open Real

/-- **Corollary of CDT:** `Vol(4₁)/√3 = L(2, χ₋₃)/2` is irrational, i.e.
    `Vol(4₁) ∉ ℚ · √3`. -/
theorem irrational_vol_div_sqrt3_of_CDT (h : CDTTheoremA) :
    Irrational (volFigureEightSeries / √3) := by
  have hs : (√3 : ℝ) ≠ 0 := by positivity
  have hq : volFigureEightSeries / √3 = 1 / 3 * (√3 * volFigureEightSeries) := by
    field_simp
    rw [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 3)]
  rw [hq]
  simpa using (irrational_sqrt3_mul_vol_of_CDT h).ratCast_mul (q := (1 / 3 : ℚ)) (by norm_num)

/-! ## The open part: `Vol(4₁) ∉ ℚ`, reduced to a `ℚ(√3)` statement -/

end QOU.Transcendental.Volumes
