import QOU.Transcendental.MathlibExt.KhesinClosed.ShortestEnergy.MinimalOfShortest

/-!
# Shortest geodesics have the smallest energy in a chart

A shortest curve with constant speed, seen in a chart on an interval of times, has the smallest
energy among the curves `w + φ` (`minimal_of_shortest`). So it is of class `C²` and satisfies the
geodesic equation (`geodesic_chart`).

Archimedean step: T3 geodesic_chart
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

/-- **A shortest curve satisfies the geodesic equation in a chart.** -/
theorem geodesic_chart (hG : IsMetric G) (h : Shortest G c x y)
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {x₀ : M} (hx : InChart I k x₀)
    {a b : ℝ} (h0 : 0 ≤ a) (hab : a < b) (h1 : b ≤ 1) (hs : ∀ t ∈ Icc a b, c t ∈ k.source) :
    ∃ v acc : ℝ → R3, (∀ᵐ t : ℝ, t ∈ Ioo a b → deriv (fun t => k (c t)) t = v t) ∧
      ∀ t ∈ Icc a b, HasDerivWithinAt (fun t => k (c t)) (v t) (Icc a b) t ∧
        HasDerivWithinAt v (acc t) (Icc a b) t ∧
        GeoEq (chartMetric G k) (k (c t)) (v t) (acc t) ∧
        chartMetric G k (k (c t)) (v t) (v t) = (curveLength G c).toReal ^ 2 := by
  obtain ⟨S, hS⟩ := minimal_of_shortest hG h hk hx h0 hab h1 hs
  have hcm := contDiff_chartMetric hG hk hx
  obtain ⟨v, acc, hae, hd⟩ := euler_lagrange hS hab hcm (chartMetric_symm hG)
    (chartMetric_pos hG hk)
  have h2 := speed_everywhere (K := (curveLength G c).toReal ^ 2) hcm.continuous hab hS.cont
    (fun t ht => (hd t ht).2.1.continuousWithinAt) (by
      filter_upwards [hae, h.energy hk h0 h1 hs hG] with t h3 h4 ht
      rw [← h3 ht]; exact h4 (Ioo_subset_Ioc_self ht))
  exact ⟨v, acc, hae, fun t ht => ⟨(hd t ht).1, (hd t ht).2.1, (hd t ht).2.2, h2 t ht⟩⟩

end

end MathlibExt.KhesinClosed
