import MathlibExt.InjectionPairs
import MathlibExt.PairPatternWords
import MathlibExt.QCommutationWord
import MathlibExt.TruncatedEdgeProduct
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt.MomentEq
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt.TendstoUnpairedWords
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt.WordMomentPair
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt.Words

/-!
# Blitvić's two-parameter central limit theorem

Archimedean step: T3 `tendsto_moment`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open Filter Topology
open InjectionPairs PairPartitionWeight PairPatternWords

namespace QOU.Transcendental.Analysis.BlitvicTwoParameterClt

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A]

/-- **The deterministic step**: if the averages of the edge factors converge for every pair
partition, the mixed moments converge to the weighted sum over pair partitions. -/
theorem tendsto_moment [StarModule ℂ A] {φ : A →ₗ[ℂ] ℂ} {b : ℕ → A} {q t : ℝ} (ht : 0 < t)
    {μ : ℕ → ℕ → ℝ} (hμ : ∀ i j, i < j → μ i j ≠ 0) (h1 : φ 1 = 1) (hb : Condition2 φ b)
    (hc : Commutation (fill t μ) b) {m : ℕ} (ε : Fin m → Bool)
    (hlim : ∀ V : Equiv.Perm (Fin m), Tendsto (fun N : ℕ =>
      (∑ g ∈ injections (Opener V) N, edgeProd (edgeFactor V t) g fun e =>
        μ (min (g e.1.1) (g e.1.2)) (max (g e.1.1) (g e.1.2))) / (N : ℝ) ^ Fintype.card (Opener V))
          atTop (𝓝 (∏ e : Edge (Opener V), edgeMean V q t e.1.1.1 e.1.2.1))) :
    Tendsto (fun N => moment φ b N ε) atTop
      (𝓝 (∑ V ∈ (Finset.univ : Finset (Equiv.Perm (Fin m))).filter IsPairPartition,
        ((q ^ cross V * t ^ nest V : ℝ) : ℂ) * ∏ w ∈ (Finset.univ : Finset (Fin m)).filter (fun w => w < V w),
            φ (pw (b 0) (ε w) * pw (b 0) (ε (V w))))) := by
  obtain ⟨α, hα⟩ := hb.bounded
  have hrest := tendsto_unpairedWords (wordMoment φ b ε) (a := α m) (fun i => hα m i ε) fun i k hk =>
    QCommutationWord.map_ofFn_singleton (x := letter b)
      (c := fun p a => ((fill t μ p.2 a.2 p.1 a.1 : ℝ) : ℂ)) (fun a p h => hc _ _ _ _ h.ne') h1
      (fun blocks hs hne => hb.factors blocks hs.isChain hne) (fun a => ?_)
      (fun k => (i k, ε k)) k hk
  swap
  · show φ (pw (b a.1) a.2) = 0
    cases a.2
    · exact (hb.centred a.1).1
    · exact (hb.centred a.1).2.1
  have hmain : Tendsto (fun N : ℕ => ∑ V ∈ (Finset.univ : Finset (Equiv.Perm (Fin m))).filter
      IsPairPartition, ((Real.sqrt N : ℂ) ^ m)⁻¹ * ∑ i ∈ pairedWords V N, wordMoment φ b ε i) atTop
      (𝓝 (∑ V ∈ (Finset.univ : Finset (Equiv.Perm (Fin m))).filter IsPairPartition,
        ((q ^ cross V * t ^ nest V : ℝ) : ℂ) * ∏ w ∈ (Finset.univ : Finset (Fin m)).filter (fun w => w < V w),
            φ (pw (b 0) (ε w) * pw (b 0) (ε (V w))))) := by
    refine tendsto_finset_sum _ fun V hV => ?_
    have hV := (Finset.mem_filter.1 hV).2
    have h2 := ((Complex.continuous_ofReal.tendsto _).comp (hlim V)).mul_const
      (∏ w ∈ (Finset.univ : Finset (Fin m)).filter (fun w => w < V w),
        φ (pw (b 0) (ε w) * pw (b 0) (ε (V w))))
    rw [prod_edgeMean hV] at h2
    refine h2.congr fun N => ?_
    rw [sum_pairedWords hV, Finset.sum_congr rfl fun g _ => wordMoment_pair ht hμ h1 hb hc ε hV g,
      ← Finset.sum_mul, ← mul_assoc]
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
