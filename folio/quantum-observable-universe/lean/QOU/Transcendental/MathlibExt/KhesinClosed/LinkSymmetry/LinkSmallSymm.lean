import QOU.Transcendental.MathlibExt.KhesinClosed.LinkSymmetry.LinkEqZeroOfFar

/-!
# The linking number is symmetric: `link_small_symm`

One step towards `Link.symm`; see `LinkSymmetry.lean`.

Archimedean step: T2 link_small_symm
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]
variable [CompactSpace M] [IsManifold I ∞ M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  {μ : ThreeForm I M} (hμ : IsVolumeForm μ)
include hI hμ

/-- **Small loops**: the linking number is symmetric. -/
theorem link_small_symm : ∃ ε : ℝ, 0 < ε ∧ (∀ x : M, ∃ k : OpenPartialHomeomorph M R3,
    SmoothChart I k ∧ Metric.ball x ε ⊆ k.source) ∧ ∀ a b : ℝ → M, IsLoop I a → IsLoop I b →
      (∃ x, ∀ t ∈ Icc (0 : ℝ) 1, dist (a t) x < ε) → (∃ x, ∀ t ∈ Icc (0 : ℝ) 1, dist (b t) x < ε) →
        ∀ n n', Link μ a b n → Link μ b a n' → n = n' := by
  obtain ⟨δ, hδ, hch⟩ := exists_chart_radius (I := I) (M := M) hI one_pos
  obtain ⟨δ', hδ', hch'⟩ := exists_chart_radius (I := I) (M := M) hI (show 0 < δ / 4 by linarith)
  let ε := min δ' (δ / 4)
  have h0 : 0 < ε := lt_min hδ' (by linarith)
  have e1 : ε ≤ δ' := min_le_left _ _
  have e2 : ε ≤ δ / 4 := min_le_right _ _
  refine ⟨ε, h0, fun x => ?_, ?_⟩
  · obtain ⟨k, hk, h1, -⟩ := hch' x
    exact ⟨k, hk, (Metric.ball_subset_ball e1).trans h1⟩
  rintro a b ha hb ⟨x, hx⟩ ⟨y, hy⟩ n n' hn hn'
  rcases lt_or_ge (dist y x) (δ / 2) with h1 | h1
  · obtain ⟨k, hk, h2, -⟩ := hch x
    obtain ⟨σ, hσ0, hσ⟩ := exists_chart_sign hk hμ
    refine hn.symm_chart hk hσ0 hσ ha hb (fun t ht => h2 ?_) (fun t ht => h2 ?_) hn'
    · rw [Metric.mem_ball]; linarith [hx t ht]
    · rw [Metric.mem_ball]; linarith [hy t ht, dist_triangle (b t) y x]
  · have key : ∀ (a b : ℝ → M) (x y : M), IsLoop I a → IsLoop I b →
        (∀ t ∈ Icc (0 : ℝ) 1, dist (a t) x < ε) → (∀ t ∈ Icc (0 : ℝ) 1, dist (b t) y < ε) →
          δ / 2 ≤ dist y x → ∀ n, Link μ a b n → n = 0 := fun a b x y ha hb hx hy h1 n hn => by
      obtain ⟨k, hk, h2, -⟩ := hch' y
      obtain ⟨k', hk', h3, h4⟩ := hch' x
      obtain ⟨σ, hσ0, hσ⟩ := exists_chart_sign hk hμ
      refine hn.eq_zero_of_far hk hk' hσ0 hσ ha hb (fun t ht => h2 ((hy t ht).trans_le e1))
        (fun t ht => h3 ((hx t ht).trans_le e1)) fun t ht h => ?_
      have h5 := h4 h
      rw [Metric.mem_ball] at h5
      have h6 := hy t ht
      rw [dist_comm] at h6
      linarith [dist_triangle y (b t) x]
    rw [key a b x y ha hb hx hy h1 n hn, key b a y x hb ha hy hx (by rwa [dist_comm]) n' hn']

end MathlibExt.KhesinClosed
