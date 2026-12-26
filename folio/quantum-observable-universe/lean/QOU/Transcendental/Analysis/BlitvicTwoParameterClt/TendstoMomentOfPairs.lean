import MathlibExt.InjectionPairs
import MathlibExt.PairPatternWords
import MathlibExt.QCommutationWord
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt.Condition1
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt.MomentEq
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt.TendstoUnpairedWords
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt.Words

/-!
# The limit of a mixed moment is a sum over pair partitions

The step shared by Theorems 1 and 3. A word in which some label occurs once has moment `0`, the
other words that are not of pair type are too few to matter, and on the words of pair type `V` the
moment is `β V i * K V`. If the averages of `β V` converge to `Λ V`, the mixed moment converges to
`∑_V Λ V * K V`.

-- Ref: [blitvic2012-clt] §3, proof of Theorem 3 (arXiv:1205.4003v1, pp. 9–11)
-/

open Filter Topology
open InjectionPairs PairPartitionWeight PairPatternWords

namespace QOU.Transcendental.Analysis.BlitvicTwoParameterClt

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A]

/-- If the moment of a word of pair type `V` is `β V i * K V` and the averages of `β V` tend to `Λ V`,
the mixed moment tends to `∑_V Λ V * K V`. -/
theorem tendsto_moment_of_pairs [StarModule ℂ A] {φ : A →ₗ[ℂ] ℂ} {b : ℕ → A}
    {c : Bool → Bool → ℕ → ℕ → ℝ} (h1 : φ 1 = 1) (hb : Condition1 φ b) (hc : Commutation c b)
    {m : ℕ} (ε : Fin m → Bool) {β : Equiv.Perm (Fin m) → (Fin m → ℕ) → ℝ}
    {K : Equiv.Perm (Fin m) → ℂ} {Λ : Equiv.Perm (Fin m) → ℝ}
    (hw : ∀ V, IsPairPartition V → ∀ i, HasPattern V i → wordMoment φ b ε i = (β V i : ℂ) * K V)
    (hlim : ∀ V, IsPairPartition V → Tendsto (fun N : ℕ =>
      (∑ i ∈ pairedWords V N, β V i) / (N : ℝ) ^ Fintype.card (Opener V)) atTop (𝓝 (Λ V))) :
    Tendsto (fun N => moment φ b N ε) atTop
      (𝓝 (∑ V ∈ (Finset.univ : Finset (Equiv.Perm (Fin m))).filter IsPairPartition,
        (Λ V : ℂ) * K V)) := by
  obtain ⟨α, hα⟩ := hb.bounded
  have hrest := tendsto_unpairedWords (wordMoment φ b ε) (a := α m) (fun i => hα m i ε) fun i k hk =>
    QCommutationWord.map_ofFn_singleton (x := letter b)
      (c := fun p a => ((c p.2 a.2 p.1 a.1 : ℝ) : ℂ)) (fun a p h => hc _ _ _ _ h.ne') h1
      (fun blocks hs hne => hb.factors blocks hs.isChain hne) (fun a => ?_)
      (fun k => (i k, ε k)) k hk
  swap
  · show φ (pw (b a.1) a.2) = 0
    cases a.2
    · exact (hb.centred a.1).1
    · exact (hb.centred a.1).2
  have hmain : Tendsto (fun N : ℕ => ∑ V ∈ (Finset.univ : Finset (Equiv.Perm (Fin m))).filter
      IsPairPartition, ((Real.sqrt N : ℂ) ^ m)⁻¹ * ∑ i ∈ pairedWords V N, wordMoment φ b ε i) atTop
      (𝓝 (∑ V ∈ (Finset.univ : Finset (Equiv.Perm (Fin m))).filter IsPairPartition,
        (Λ V : ℂ) * K V)) := by
    refine tendsto_finset_sum _ fun V hV => ?_
    have hV := (Finset.mem_filter.1 hV).2
    refine (((Complex.continuous_ofReal.tendsto _).comp (hlim V hV)).mul_const (K V)).congr
      fun N => ?_
    have h5 : ∑ i ∈ pairedWords V N, wordMoment φ b ε i
        = ∑ i ∈ pairedWords V N, (β V i : ℂ) * K V :=
      Finset.sum_congr rfl fun i hi => hw V hV i (Finset.mem_filter.1 hi).2
    rw [h5, ← Finset.sum_mul, ← mul_assoc]
    congr 1
    have h3 : (Real.sqrt N : ℂ) ^ m = (((N : ℝ) ^ Fintype.card (Opener V) : ℝ) : ℂ) := by
      conv_lhs => rw [two_mul_card_opener hV, pow_mul, ← Complex.ofReal_pow,
        Real.sq_sqrt (Nat.cast_nonneg N)]
      rw [Complex.ofReal_pow]
    rw [h3, Function.comp_apply, Complex.ofReal_div, Complex.ofReal_sum, div_eq_inv_mul]
  have h4 := hmain.add hrest
  rw [add_zero] at h4
  refine h4.congr fun N => ?_
  rw [moment_eq, sum_words_eq, mul_add, ← Finset.mul_sum]

end QOU.Transcendental.Analysis.BlitvicTwoParameterClt
