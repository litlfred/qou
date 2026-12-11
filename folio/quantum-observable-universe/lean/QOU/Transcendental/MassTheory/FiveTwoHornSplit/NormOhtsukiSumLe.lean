import QOU.Transcendental.MassTheory.FiveTwoHornSplit.NormOhtsukiTermLe

/-!
# `FiveTwoHornSplit`, step 16 of 20: `norm_ohtsukiSum_le`

Split from `QOU.Transcendental.MassTheory.FiveTwoHornSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoHornSplit.lean`.

Archimedean step: T3 norm_ohtsukiSum_le
-/

namespace QOU.Knot.FiveTwoHorn

open Real QOU.Archimedean QOU.Knot.FigureEightVolume
open _root_.BlochWignerLobachevsky

/-- **`|⟨5₂⟩_N| ≤ N⁴ / s_N³` at every level**, `s_N = ∏_{j ≤ N/6} 2 sin(jπ/N)`. -/
theorem norm_ohtsukiSum_le (N : ℕ) :
    ‖ohtsukiSum N‖ ≤ (N : ℝ) ^ 4 / sinProd N (N / 6) ^ 3 := by
  unfold ohtsukiSum
  set F := (Finset.range N ×ˢ Finset.range N).filter (fun p => p.1 + p.2 < N)
  have hcard : (F.card : ℝ) ≤ (N : ℝ) ^ 2 := by
    have : F.card ≤ N * N := by
      calc F.card ≤ (Finset.range N ×ˢ Finset.range N).card := Finset.card_filter_le _ _
        _ = N * N := by rw [Finset.card_product, Finset.card_range]
    calc (F.card : ℝ) ≤ ((N * N : ℕ) : ℝ) := by exact_mod_cast this
      _ = (N : ℝ) ^ 2 := by push_cast; ring
  calc ‖∑ p ∈ F, ohtsukiTerm N p.1 p.2‖
      ≤ ∑ p ∈ F, ‖ohtsukiTerm N p.1 p.2‖ := norm_sum_le _ _
    _ ≤ ∑ _p ∈ F, (N : ℝ) ^ 2 / sinProd N (N / 6) ^ 3 := by
        refine Finset.sum_le_sum (fun p hp => ?_)
        obtain ⟨hp1, -⟩ := Finset.mem_filter.mp hp
        obtain ⟨hi, hj⟩ := Finset.mem_product.mp hp1
        exact norm_ohtsukiTerm_le (Finset.mem_range.mp hi) (Finset.mem_range.mp hj)
    _ = (F.card : ℝ) * ((N : ℝ) ^ 2 / sinProd N (N / 6) ^ 3) := by
        rw [Finset.sum_const, nsmul_eq_mul]
    _ ≤ (N : ℝ) ^ 2 * ((N : ℝ) ^ 2 / sinProd N (N / 6) ^ 3) := by
        apply mul_le_mul_of_nonneg_right hcard
        rcases Nat.eq_zero_or_pos N with h | h
        · subst h; simp
        · have := sinProd_pos (show N / 6 < N by omega); positivity
    _ = (N : ℝ) ^ 4 / sinProd N (N / 6) ^ 3 := by ring

end QOU.Knot.FiveTwoHorn
