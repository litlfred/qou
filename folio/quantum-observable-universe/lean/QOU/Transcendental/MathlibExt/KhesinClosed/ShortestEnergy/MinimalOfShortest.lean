import QOU.Transcendental.MathlibExt.KhesinClosed.ShortestEnergy.SpeedEverywhere

/-!
# Shortest geodesics have the smallest energy in a chart: `minimal_of_shortest`

One step towards `geodesic_chart`; see `ShortestEnergy.lean`.

Archimedean step: T3 minimal_of_shortest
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

/-- **A shortest curve has the smallest energy in a chart.** -/
theorem minimal_of_shortest (hG : IsMetric G) (h : Shortest G c x y)
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {x₀ : M} (hx : InChart I k x₀)
    {a b : ℝ} (h0 : 0 ≤ a) (hab : a < b) (h1 : b ≤ 1) (hs : ∀ t ∈ Icc a b, c t ∈ k.source) :
    ∃ S : Set ℝ, Minimal (chartMetric G k) a b S (fun t => k (c t))
      (deriv fun t => k (c t)) := by
  obtain ⟨hw, S, hSc, hS⟩ := chart_regular hk h.path.2.2 h0 h1 hs
  exact ⟨S, hw, hSc, fun t ht => ((hS t ht).differentiableAt one_ne_zero).hasDerivAt,
    fun t ht => cont_deriv_at (hS t ht), (measurable_deriv _).aestronglyMeasurable,
    h.bound hG hk hx h0 h1 hs, fun φ φ' hφ hφ' ha hb =>
      h.energy_le hG hk hx h0 hab h1 hs hφ hφ' ha hb⟩

end

end MathlibExt.KhesinClosed
