import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicUniform.ExistsGaugeLeLen

/-!
# Shortest geodesics of bounded length: uniform speed and uniform continuity: `Shortest.speed_le`

One step towards `geodesic_equi`; see `GeodesicUniform.lean`.

Archimedean step: T1 the length of a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u
variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type u} [MetricSpace M] [ChartedSpace H M] [CompactSpace M] [IsManifold I ∞ M]
  {G : Metric2 I M}

/-- **The speed of the shortest curves of bounded length** is bounded in every gauge. -/
theorem Shortest.speed_le (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hG : IsMetric G) {ℓ : Gauge I M} (hℓ : IsGauge ℓ) (D : ℝ) : ∃ C : ℝ, 0 ≤ C ∧
      ∀ (c : ℝ → M) (x y : M), Shortest G c x y → (curveLength G c).toReal ≤ D →
        ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → ℓ (c t) (vel c t) ≤ C := by
  obtain ⟨C, hC, h1⟩ := exists_gauge_le_len hI hG hℓ
  refine ⟨C * max D 0, by positivity, fun c x y h hD => ?_⟩
  filter_upwards [h.speed] with t ht hm
  refine (h1 _ _).trans (mul_le_mul_of_nonneg_left (le_trans ?_ (le_max_left _ _)) hC)
  rw [← ht hm, ENNReal.toReal_ofReal (show 0 ≤ len G (c t) (vel c t) from Real.sqrt_nonneg _)] at hD
  exact hD

end

end MathlibExt.KhesinClosed
