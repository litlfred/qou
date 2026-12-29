import QOU.Transcendental.MathlibExt.KhesinClosed.ChartSign.ContinuousChartDensity

/-!
# The sign of a chart, and small charts: `exists_chart_sign`

One step towards `exists_smoothChart`; see `ChartSign.lean`.

Archimedean step: T2 a continuous function without zeros on a connected space has one sign
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

section

variable [IsManifold I ∞ M]

/-- **The sign of a chart.** -/
theorem exists_chart_sign {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    {μ : ThreeForm I M} (hμ : IsVolumeForm μ) :
    ∃ σ : SignType, σ ≠ 0 ∧ ∀ z, SignType.sign (chartDensity μ k z) = σ := by
  have h0 := chartDensity_ne_zero hk hμ.ne_zero
  have hc : Continuous fun z => SignType.sign (chartDensity μ k z) :=
    continuous_iff_continuousAt.2 fun z =>
      (continuousAt_sign_of_ne_zero (h0 z)).comp (continuous_chartDensity hk hμ).continuousAt
  exact ⟨_, sign_ne_zero.2 (h0 0), fun z =>
    isPreconnected_univ.constant hc.continuousOn (mem_univ z) (mem_univ 0)⟩

end

end MathlibExt.KhesinClosed
