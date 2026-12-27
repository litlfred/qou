import QOU.Transcendental.MathlibExt.KhesinClosed.ChartField
import QOU.Transcendental.MathlibExt.KhesinClosed.DiscCrossings
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.LinearAlgebra.Determinant
import Mathlib.Geometry.Manifold.ContMDiff.NormedSpace

/-!
# Charts onto `ℝ³`, and their orientation: `det3_eq_det`

One step towards `chartDensity_ne_zero`; see `SmoothChart.lean`.

Archimedean step: T2 det3_eq_det
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

/-- `ℝ³` with the maximum norm. -/
abbrev R3 := Fin 3 → ℝ

lemma det3_eq_det (v : Fin 3 → R3) : det3 (v 0) (v 1) (v 2) = (Pi.basisFun ℝ (Fin 3)).det v := by
  rw [Pi.basisFun_det_apply, det3_expand, Matrix.det_fin_three]
  simp only [Matrix.of_apply]
  ring

end MathlibExt.KhesinClosed
