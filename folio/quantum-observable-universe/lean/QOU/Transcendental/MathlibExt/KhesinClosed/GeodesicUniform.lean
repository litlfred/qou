import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicUniform.ShortestSpeedLe

/-!
# Shortest geodesics of bounded length: uniform speed and uniform continuity

Every gauge is at most a constant times the length of a Riemannian metric (`exists_gauge_le_len`).
So the speed of the shortest curves of bounded length is bounded in every gauge
(`Shortest.speed_le`), and these curves are uniformly continuous with one modulus
(`geodesic_equi`).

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

/-- **Shortest curves of bounded length are uniformly continuous with one modulus.** -/
theorem geodesic_equi (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hG : IsMetric G) (D : ℝ) {ε : ℝ} (hε : 0 < ε) : ∃ η > 0, ∀ (c : ℝ → M) (x y : M),
      Shortest G c x y → (curveLength G c).toReal ≤ D → ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1,
        dist s t < η → dist (c s) (c t) < ε := by
  obtain ⟨δ, hδ, hnet⟩ := exists_net_chart hI (half_pos hε)
  have key := isCompact_univ.induction_on (X := M)
    (p := fun A => ∃ η > 0, ∀ (c : ℝ → M) (x y : M),
      Shortest G c x y → (curveLength G c).toReal ≤ D → ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1,
        dist s t < η → c s ∈ A → dist (c s) (c t) < ε)
    ⟨1, one_pos, by simp⟩ ?_ ?_ ?_
  · obtain ⟨η, hη, h⟩ := key
    exact ⟨η, hη, fun c x y h1 h2 s hs t ht h3 => h c x y h1 h2 s hs t ht h3 (mem_univ _)⟩
  · rintro s t hst ⟨C, hC, h⟩
    exact ⟨C, hC, fun c x y h1 h2 s hs t ht h3 h4 => h c x y h1 h2 s hs t ht h3 (hst h4)⟩
  · rintro s t ⟨C, hC, h⟩ ⟨D, hD, h'⟩
    refine ⟨min C D, lt_min hC hD, fun c x y h1 h2 s hs t ht h3 h4 => ?_⟩
    rcases h4 with h4 | h4
    · exact h c x y h1 h2 s hs t ht (h3.trans_le (min_le_left _ _)) h4
    · exact h' c x y h1 h2 s hs t ht (h3.trans_le (min_le_right _ _)) h4
  · intro x₀ _
    obtain ⟨k, R, hk, ⟨y₀, hy⟩, hb, hs⟩ := hnet x₀
    obtain ⟨η, hη, h1⟩ := exists_stay hG hk hy R D
    refine ⟨_, mem_nhdsWithin_of_mem_nhds (Metric.ball_mem_nhds x₀ hδ), η, hη,
      fun c x y h h2 s hs' t ht h3 h4 => ?_⟩
    have h5 := h1 c x y h h2 s hs' t ht h3.le (hb h4)
    have h6 := Metric.mem_ball.1 (hs h5.1)
    have h7 := Metric.mem_ball.1 (hs (hb h4).1)
    have h8 := dist_triangle_right (c s) (c t) x₀
    linarith

end

end MathlibExt.KhesinClosed
