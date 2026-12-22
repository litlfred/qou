import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.ClausenPiThirdEqL

/-!
# `FigureEightVolumeCDT`, step 8 of 15: `volFigureEightSeries_eq_L`

Split from `QOU.Transcendental.MassTheory.FigureEightVolumeCDT` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Transcendental.Volumes

open Real

/-- **Proved (no hypothesis):** `volFigureEightSeries = (3√3/2) · L(2, χ₋₃)`. -/
theorem volFigureEightSeries_eq_L :
    volFigureEightSeries = 3 * √3 / 2 * dirichletLChiMinus3Two := by
  unfold volFigureEightSeries
  rw [clausenPiThird_eq_L]; ring

end QOU.Transcendental.Volumes
