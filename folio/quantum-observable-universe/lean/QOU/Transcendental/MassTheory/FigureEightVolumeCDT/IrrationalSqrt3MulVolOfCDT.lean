import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.LinearIndependentSqrt3VolOfCDT

/-!
# `FigureEightVolumeCDT`, step 12 of 15: `irrational_sqrt3_mul_vol_of_CDT`

Split from `QOU.Transcendental.MassTheory.FigureEightVolumeCDT` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Transcendental.Volumes

open Real

/-- **Corollary of CDT:** `√3 · Vol(4₁)` is irrational. -/
theorem irrational_sqrt3_mul_vol_of_CDT (h : CDTTheoremA) :
    Irrational (√3 * volFigureEightSeries) := by
  rw [sqrt3_mul_volFigureEight]
  have hL := irrational_L_of_CDT h
  simpa using hL.ratCast_mul (q := (9 / 2 : ℚ)) (by norm_num)

end QOU.Transcendental.Volumes
