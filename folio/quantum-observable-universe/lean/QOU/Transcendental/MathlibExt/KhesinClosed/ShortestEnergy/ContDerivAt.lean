import QOU.Transcendental.MathlibExt.KhesinClosed.ShortestEnergy.ShortestEnergyLe

/-!
# Shortest geodesics have the smallest energy in a chart: `cont_deriv_at`

One step towards `geodesic_chart`; see `ShortestEnergy.lean`.

Archimedean step: T3 cont_deriv_at
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable {G : Metric2 I M} {c : ℝ → M} {x y : M}
variable [IsManifold I ∞ M] [T2Space M]

lemma cont_deriv_at {f : ℝ → R3} {t : ℝ} (h : ContDiffAt ℝ 1 f t) : ContinuousAt (deriv f) t := by
  have h1 : ContinuousAt (fderiv ℝ f) t := (h.fderiv_right (m := 0) le_rfl).continuousAt
  exact h1.clm_apply continuousAt_const

end

end MathlibExt.KhesinClosed
