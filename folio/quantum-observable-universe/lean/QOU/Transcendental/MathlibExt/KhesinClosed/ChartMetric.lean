import QOU.Transcendental.MathlibExt.KhesinClosed.ChartMetric.ContDiffChartMetric

/-!
# A Riemannian metric in a chart onto `ℝ³`

In a chart `k` onto `ℝ³` that lies inside a chart of the atlas, a metric is a function of class
`C²` with values in the bilinear forms on `ℝ³` (`contDiff_chartMetric`). It is symmetric and
positive definite, and it gives the length of the velocity of a curve (`chartMetric_vel`).

Archimedean step: T2 chartMetric_vel
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.ArnoldSphere

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable {G : Metric2 I M} {k : OpenPartialHomeomorph M R3}
variable [IsManifold I ∞ M]

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
omit [IsManifold I ∞ M] in
/-- The square of the speed of a curve, in the chart. -/
lemma chartMetric_vel (hk : SmoothChart I k) {b : ℝ → M} {t : ℝ}
    (hb : MDifferentiableAt 𝓘(ℝ, ℝ) I b t)
    (hs : b t ∈ k.source) : G (b t) (vel b t) (vel b t) =
      chartMetric G k (k (b t)) (deriv (fun t => k (b t)) t) (deriv (fun t => k (b t)) t) := by
  have h1 := deriv_chart hk hb hs
  have h2 := hk.symm_comp hs (vel b t)
  rw [← h1] at h2
  rw [chartMetric_apply]
  have h3 := metric_congr G (k.left_inv hs)
    (mfderiv 𝓘(ℝ, R3) I k.symm (k (b t)) (deriv (fun t => k (b t)) t))
    (mfderiv 𝓘(ℝ, R3) I k.symm (k (b t)) (deriv (fun t => k (b t)) t))
  rw [h3]
  exact congrArg (fun v : KhesinCorrected.E3 => G (b t) (v : TangentSpace I (b t))
    (v : TangentSpace I (b t))) h2.symm

end

end MathlibExt.KhesinClosed
