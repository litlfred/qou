import QOU.Transcendental.MathlibExt.KhesinClosed.Gauge.ContDiffAtChange

/-!
# Gauges: ways to measure the speed of a curve: `eventually_fderiv_le`

One step towards `isGauge_len`; see `Gauge.lean`.

Archimedean step: T1 eventually_fderiv_le
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma eventually_fderiv_le {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    [NormedAddCommGroup W] [NormedSpace ℝ W] {f : V → W} {z₀ : V} (h : ContDiffAt ℝ 1 f z₀) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ᶠ z in 𝓝 z₀, ‖fderiv ℝ f z‖ ≤ C := by
  have h1 : ContinuousAt (fun z => ‖fderiv ℝ f z‖) z₀ :=
    ((h.fderiv_right (m := 0) (by norm_num)).continuousAt).norm
  refine ⟨‖fderiv ℝ f z₀‖ + 1, by positivity, ?_⟩
  filter_upwards [h1.eventually (gt_mem_nhds (lt_add_one _))] with z hz using hz.le

end

end MathlibExt.KhesinClosed
