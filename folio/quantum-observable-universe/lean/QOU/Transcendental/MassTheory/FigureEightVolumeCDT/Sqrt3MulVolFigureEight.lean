import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.VolFigureEightSeriesEqL

/-!
# `FigureEightVolumeCDT`, step 9 of 15: `sqrt3_mul_volFigureEight`

Split from `QOU.Transcendental.MassTheory.FigureEightVolumeCDT` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Transcendental.Volumes

open Real

/-- `√3 · Vol(4₁) = (9/2) · L(2, χ₋₃)`. -/
theorem sqrt3_mul_volFigureEight :
    √3 * volFigureEightSeries = 9 / 2 * dirichletLChiMinus3Two := by
  rw [volFigureEightSeries_eq_L]
  have h3 : √3 * √3 = 3 := Real.mul_self_sqrt (by norm_num)
  linear_combination (3 / 2 * dirichletLChiMinus3Two) * h3

/-! ## Calegari–Dimitrov–Tang Theorem A as a cited hypothesis -/

/-- **Calegari–Dimitrov–Tang, Theorem A** (arXiv:2408.15403, proved 2024):
    `1, π², L(2, χ₋₃)` are linearly independent over `ℚ`.  A published
    mathematical theorem, used here as a named hypothesis because its proof
    (arithmetic holonomy bounds) is not formalised. -/
def CDTTheoremA : Prop :=
  LinearIndependent ℚ ![(1 : ℝ), π ^ 2, dirichletLChiMinus3Two]

end QOU.Transcendental.Volumes
