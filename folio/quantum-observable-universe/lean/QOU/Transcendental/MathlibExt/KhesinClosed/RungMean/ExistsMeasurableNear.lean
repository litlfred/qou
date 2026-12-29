import QOU.Transcendental.MathlibExt.KhesinClosed.RungMean.LintegralNear

/-!
# The mean of the absolute Gauss integral of a curve and a random segment: `exists_measurable_near`

One step towards `rung_left`; see `RungMean.lean`.

Archimedean step: T2 exists_measurable_near
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]

omit [ChartedSpace H M] [T2Space M] in
/-- The curve in the chart, replaced by a measurable function of all times. -/
lemma exists_measurable_near {k : OpenPartialHomeomorph M R3} (r : ℝ)
    {a : ℝ → M} (ha : ContinuousOn a (Icc 0 1)) : ∃ E : ℝ → R3, Measurable E ∧
      ∀ s ∈ Icc (0 : ℝ) 1 ∩ a ⁻¹' chartCBall k r, E s = k (a s) := by
  letI : MeasurableSpace M := borel M
  haveI : BorelSpace M := ⟨rfl⟩
  have hc : Continuous fun s => a (cut s) := ha.comp_continuous
    (by unfold cut; fun_prop) cut_mem
  refine ⟨fun s => (chartCBall k r).indicator k (a (cut s)),
    (measurable_indicator_chart k r).comp hc.measurable, fun s hs => ?_⟩
  beta_reduce
  rw [cut_eq hs.1]
  exact indicator_of_mem (s := chartCBall k r) hs.2 _

end

end MathlibExt.KhesinClosed
