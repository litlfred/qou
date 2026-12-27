import QOU.Transcendental.MathlibExt.KhesinClosed.EdgePieces.MCrossPiece

/-!
# Pieces of a curve and their crossings: `mSum_pieces`

One step towards `exists_edges`; see `EdgePieces.lean`.

Archimedean step: T2 mSum_pieces
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section pieces

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- **The crossings are distributed over the pieces.** -/
theorem mSum_pieces {μ : ThreeForm I M} {G : ℂ → M} {b : ℝ → M} {X : Finset (ℂ × ℝ)}
    (h : MCross μ G b 1 X) {K : ℕ} {t : ℕ → ℝ} (t0 : t 0 = 0) (tK : t K = 1)
    (hlt : ∀ j < K, t j < t (j + 1)) (hX : ∀ p ∈ X, ∀ j ≤ K, p.2 ≠ t j) :
    mSum μ G b X = ∑ j ∈ Finset.range K,
      ∑ p ∈ X with t j < p.2 ∧ p.2 < t (j + 1), (edgeSign μ G b p.1 p.2 : ℤ) := by
  have key : ∀ n ≤ K, 0 ≤ t n ∧ ∑ j ∈ Finset.range n,
      ∑ p ∈ X with t j < p.2 ∧ p.2 < t (j + 1), (edgeSign μ G b p.1 p.2 : ℤ) =
        ∑ p ∈ X with p.2 < t n, (edgeSign μ G b p.1 p.2 : ℤ) := fun n => by
    induction n with
    | zero =>
      refine fun _ => ⟨t0.ge, ?_⟩
      rw [Finset.range_zero, Finset.sum_empty, eq_comm, t0]
      refine Finset.sum_eq_zero fun p hp => ?_
      have h1 := Finset.mem_filter.1 hp
      exact absurd (h.inner p h1.1).2.1 (not_lt.2 h1.2.le)
    | succ n ih =>
      intro hn
      obtain ⟨h1, h2⟩ := ih (by omega)
      have h3 := hlt n (by omega)
      refine ⟨h1.trans h3.le, ?_⟩
      rw [Finset.sum_range_succ, h2]
      simp only [Finset.sum_filter]
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun p hp => ?_
      rcases lt_or_gt_of_ne (hX p hp n (by omega)) with h4 | h4
      · rw [if_pos h4, if_neg fun h5 => lt_asymm h5.1 h4, if_pos (h4.trans h3), add_zero]
      · rw [if_neg (not_lt.2 h4.le), zero_add]
        by_cases h5 : p.2 < t (n + 1)
        · rw [if_pos ⟨h4, h5⟩, if_pos h5]
        · rw [if_neg fun h6 => h5 h6.2, if_neg h5]
  rw [(key K le_rfl).2, tK, Finset.sum_filter, mSum]
  exact Finset.sum_congr rfl fun p hp => by rw [if_pos (h.inner p hp).2.2]

end pieces

end MathlibExt.KhesinClosed
