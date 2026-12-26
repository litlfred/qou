import MathlibExt.PairPatternWords
import MathlibExt.QPairWord
import MathlibExt.TruncatedEdgeProduct
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt.Words

/-!
# Blitvić's two-parameter central limit theorem

Archimedean step: T3 `wordMoment_pair`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open Filter Topology
open InjectionPairs PairPartitionWeight PairPatternWords

namespace QOU.Transcendental.Analysis.BlitvicTwoParameterClt

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A]

/-- The value of `φ` on a word of pair pattern. -/
theorem wordMoment_pair {φ : A →ₗ[ℂ] ℂ} {b : ℕ → A} {t : ℝ} (ht : 0 < t) {μ : ℕ → ℕ → ℝ}
    (hμ : ∀ i j, i < j → μ i j ≠ 0) (h1 : φ 1 = 1) (hb : Condition2 φ b)
    (hc : Commutation (fill t μ) b) {m : ℕ} (ε : Fin m → Bool) {V : Equiv.Perm (Fin m)}
    (hV : IsPairPartition V) (g : Opener V ↪ ℕ) :
    wordMoment φ b ε (fun k => g (openerOf hV k))
      = ((edgeProd (edgeFactor V t) g (fun e => μ (min (g e.1.1) (g e.1.2)) (max (g e.1.1) (g e.1.2))) : ℝ) : ℂ)
        * ∏ w ∈ (Finset.univ : Finset (Fin m)).filter (fun w => w < V w),
            φ (pw (b 0) (ε w) * pw (b 0) (ε (V w))) := by
  have hz (ε ε' : Bool) (h : ¬ (ε = false ∧ ε' = true)) : φ (letter b (0, ε) * letter b (0, ε')) = 0 := by
    obtain ⟨-, -, c1, c2, c3⟩ := hb.centred 0
    cases ε <;> cases ε'
    · exact c1
    · exact absurd ⟨rfl, rfl⟩ h
    · exact c3
    · exact c2
  have h := map_word_pair (x := letter b) (C := fun e e' i j => ((fill t μ e e' i j : ℝ) : ℂ))
    (t := (t : ℂ)) (μ := fun i j => (μ i j : ℂ)) (fun a p h => hc _ _ _ _ h.ne') h1
    (fun blocks hs hne => hb.factors blocks hs.isChain hne) (fun i => hb.covariance_const i 0) hz
    (fun i j hij => by simp [fill, hij]) (fun i j hij => by simp [fill, hij])
    (fun i j hij => by simp [fill, hij, hμ i j hij])
    (fun i j hij => by
      rw [← Complex.ofReal_mul]
      simp only [fill, hij, if_true]
      rw [mul_inv_cancel₀ (mul_ne_zero ht.ne' (hμ i j hij)), Complex.ofReal_one]) ε hV g
  refine h.trans (congrArg (· * _) ?_)
  rw [edgeProd, edgeProd, Complex.ofReal_prod]
  refine Finset.prod_congr rfl fun e _ => ?_
  unfold edgeFactor
  split_ifs <;> push_cast <;> rfl

end QOU.Transcendental.Analysis.BlitvicTwoParameterClt
