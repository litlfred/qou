import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicPieces

/-!
# A shortest geodesic turns around a point by a bounded angle: `lintegral_pieces_le`

One step towards `swing_geodesic`; see `GeodesicSwing.lean`.

Archimedean step: T2 lintegral_pieces_le
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

local infixl:74 " ⨯₃ " => crossProduct

/-- The unit interval, cut into `N` pieces. -/
lemma lintegral_pieces_le {N : ℕ} (hN : 0 < N) (f : ℝ → ℝ≥0∞) :
    ∫⁻ s in Icc (0 : ℝ) 1, f s ≤
      ∑ i : Fin N, ∫⁻ s in Icc ((i : ℝ) / N) (((i : ℝ) + 1) / N), f s := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hsub : Icc (0 : ℝ) 1 ⊆ ⋃ i : Fin N, Icc ((i : ℝ) / N) (((i : ℝ) + 1) / N) := fun s hs => by
    rcases hs.2.eq_or_lt with h1 | h1
    · refine mem_iUnion.2 ⟨⟨N - 1, by omega⟩, ?_, ?_⟩
      · rw [h1, div_le_one hN']; exact_mod_cast Nat.sub_le _ _
      · rw [h1, le_div_iff₀ hN', one_mul]
        have : ((N - 1 : ℕ) : ℝ) + 1 = N := by exact_mod_cast Nat.sub_add_cancel hN
        exact this.ge
    · have h2 : 0 ≤ s * N := mul_nonneg hs.1 hN'.le
      have h3 : ⌊s * N⌋₊ < N := by
        rw [Nat.floor_lt h2]; nlinarith
      refine mem_iUnion.2 ⟨⟨⌊s * N⌋₊, h3⟩, ?_, ?_⟩
      · rw [div_le_iff₀ hN']; exact Nat.floor_le h2
      · rw [le_div_iff₀ hN']; exact (Nat.lt_floor_add_one _).le
  refine (lintegral_mono_set hsub).trans ((lintegral_iUnion_le _ _).trans (le_of_eq ?_))
  exact tsum_fintype _

end

end MathlibExt.KhesinClosed
