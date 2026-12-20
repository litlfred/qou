import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.FigureEightVolumeIrrationalIffLNotRatSqrt3

/-!
# `FigureEightVolumeCDT`, step 15 of 15: `figureEightVolumeIrrational_of_LOneIndepOverQSqrt3`

Split from `QOU.Transcendental.MassTheory.FigureEightVolumeCDT` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Transcendental.Volumes

open Real

/-- **The open target would settle `Vol(4₁) ∉ ℚ` (proved implication).** -/
theorem figureEightVolumeIrrational_of_LOneIndepOverQSqrt3 (h : LOneIndepOverQSqrt3) :
    FigureEightVolumeIrrational := by
  rw [figureEightVolumeIrrational_iff_L_not_rat_sqrt3]
  intro r hr
  rw [LOneIndepOverQSqrt3, Fintype.linearIndependent_iff] at h
  have h0 := h ![0, r, -1, 0] (by
    simp [Fin.sum_univ_four, hr, Rat.smul_def])
  simpa using h0 2

end QOU.Transcendental.Volumes
