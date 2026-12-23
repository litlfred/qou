import MathlibExt.PairPatternWords
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt

/-!
# Blitvić's two-parameter central limit theorem

Archimedean step: T3 `norm_sum_unpairedWords_le`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open Filter Topology
open InjectionPairs PairPartitionWeight PairPatternWords

namespace QOU.Transcendental.Analysis.BlitvicTwoParameterClt

/-- The words without pair pattern contribute at most `N^⌊(m-1)/2⌋` up to a constant. -/
theorem norm_sum_unpairedWords_le {m : ℕ} (N : ℕ) (W : (Fin m → ℕ) → ℂ) {a : ℝ} (ha : ∀ i, ‖W i‖ ≤ a)
    (h0 : ∀ i k, (∀ l, i l = i k → l = k) → W i = 0) :
    ‖∑ i ∈ unpairedWords m N, W i‖ ≤ (N : ℝ) ^ ((m - 1) / 2) * ((((m - 1) / 2 : ℕ) : ℝ) ^ m * a) := by
  have ha0 : 0 ≤ a := (norm_nonneg _).trans (ha fun _ => 0)
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · have : unpairedWords 0 N = ∅ := by
      refine Finset.filter_eq_empty_iff.2 fun i _ h => ?_
      exact h 1 (fun k => k.elim0) fun k => k.elim0
    rw [this, Finset.sum_empty, norm_zero]
    positivity
  set r := (m - 1) / 2
  have h1 : ∑ i ∈ unpairedWords m N, W i = ∑ i ∈ (unpairedWords m N).filter fun i => (Finset.univ.image i).card ≤ r,
      W i := by
    refine (Finset.sum_filter_of_ne fun i hi hW => ?_).symm
    have := card_image_lt i (fun k => ?_) (Finset.mem_filter.1 hi).2
    · omega
    · by_contra hcon
      push_neg at hcon
      exact hW (h0 i k fun l hl => by_contra fun hne => hcon l hne hl)
  rw [h1]
  refine (norm_sum_le _ _).trans ?_
  refine (Finset.sum_le_card_nsmul _ _ a fun i _ => ha i).trans ?_
  rw [nsmul_eq_mul, ← mul_assoc]
  refine mul_le_mul_of_nonneg_right ?_ ha0
  have h2 : ((unpairedWords m N).filter fun i => (Finset.univ.image i).card ≤ r).card ≤ N ^ r * r ^ m :=
    (Finset.card_le_card (Finset.filter_subset_filter _ (Finset.filter_subset _ _))).trans
      (card_few_labels m r N hm)
  exact_mod_cast h2

end QOU.Transcendental.Analysis.BlitvicTwoParameterClt
