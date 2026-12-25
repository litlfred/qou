import MathlibExt.PairPatternWeight
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt.TendstoMomentOfPairs

/-!
# Blitvić's extended non-commutative central limit theorem

Theorem 3 of the source: the commutation coefficients are fixed real numbers, and the limits (28)
are assumed to exist.

* The consistency conditions (A) and (B) are written as products equal to `1`, for `i ≠ j`.
* `pairWeight c V ε i` is the product over crossings and nestings in (28), and `pairedWords V N` is
  the set of words `i ∈ [N]^{2n}` with `i ∼ V`.
* The odd moments tend to `0` without the assumption (28).

-- Ref: [blitvic2012-clt] §3, Theorem 3, eqs. (27)–(30) (arXiv:1205.4003v1, pp. 7–11)
-/

open Filter Topology
open InjectionPairs PairPartitionWeight PairPatternWords

namespace QOU.Transcendental.Analysis.BlitvicTwoParameterClt

/-- **Blitvić, Theorem 3: the extended non-commutative central limit theorem.** Let `b` satisfy
Condition 2 and `b_i^ε b_j^ε' = c_{ε',ε}(j,i) b_j^ε' b_i^ε` for `i ≠ j`, with real coefficients that
satisfy (A) and (B). Every mixed moment of `S_N` of odd length tends to `0`. If for every pair
partition `V` of `[2n]` the average `N^{-n} ∑_{i ∼ V} pairWeight c V ε i` tends to `Λ V`, the mixed
moment of length `2n` tends to `∑_V Λ V ∏ φ(b^{ε(w)} b^{ε(z)})`.

Cited result: arxiv-1205.4003v1#theorem:3 -/
theorem blitvic_theorem_3 {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A] [StarModule ℂ A]
    {φ : A →ₗ[ℂ] ℂ} {b : ℕ → A} {c : Bool → Bool → ℕ → ℕ → ℝ} (h1 : φ 1 = 1) (hb : Condition2 φ b)
    (hA : ∀ ε ε' i j, i ≠ j → c ε ε' i j * c ε' ε j i = 1)
    (hB1 : ∀ i j, i ≠ j → c true true i j * c false false i j = 1)
    (hB2 : ∀ i j, i ≠ j → c true false i j * c false true i j = 1)
    (hc : Commutation c b) (n : ℕ) :
    (∀ ε : Fin (2 * n + 1) → Bool, Tendsto (fun N => moment φ b N ε) atTop (𝓝 0)) ∧
    ∀ (ε : Fin (2 * n) → Bool) (Λ : Equiv.Perm (Fin (2 * n)) → ℝ),
      (∀ V, IsPairPartition V → Tendsto (fun N : ℕ =>
        (∑ i ∈ pairedWords V N, pairWeight c V ε i) / (N : ℝ) ^ n) atTop (𝓝 (Λ V))) →
      Tendsto (fun N => moment φ b N ε) atTop
        (𝓝 (∑ V ∈ (Finset.univ : Finset (Equiv.Perm (Fin (2 * n)))).filter IsPairPartition,
          (Λ V : ℂ) * ∏ w ∈ (Finset.univ : Finset (Fin (2 * n))).filter (fun w => w < V w),
            φ (pw (b 0) (ε w) * pw (b 0) (ε (V w))))) := by
  have hb1 : Condition1 φ b :=
    ⟨fun i => ⟨(hb.centred i).1, (hb.centred i).2.1⟩, hb.covariance_const, hb.bounded, hb.factors⟩
  have hz (ε ε' : Bool) (h : ¬ (ε = false ∧ ε' = true)) :
      φ (letter b (0, ε) * letter b (0, ε')) = 0 := by
    obtain ⟨-, -, c1, c2, c3⟩ := hb.centred 0
    cases ε <;> cases ε'
    · exact c1
    · exact absurd ⟨rfl, rfl⟩ h
    · exact c3
    · exact c2
  have hw {m : ℕ} (ε : Fin m → Bool) (V : Equiv.Perm (Fin m)) (hV : IsPairPartition V)
      (i : Fin m → ℕ) (hi : HasPattern V i) :
      wordMoment φ b ε i = ((pairWeight c V ε i : ℝ) : ℂ) *
        ∏ w ∈ (Finset.univ : Finset (Fin m)).filter (fun w => w < V w),
          φ (pw (b 0) (ε w) * pw (b 0) (ε (V w))) := by
    have h := map_word_pairWeight (x := letter b)
      (c := fun e e' i j => ((c e e' i j : ℝ) : ℂ)) (fun a p h => hc _ _ _ _ h.ne') h1
      (fun blocks hs hne => hb.factors blocks hs.isChain hne) (fun i => hb.covariance_const i 0) hz
      (fun e e' i j hij => by simpa using congrArg Complex.ofReal (hA e e' i j hij))
      (fun i j hij => by simpa using congrArg Complex.ofReal (hB1 i j hij))
      (fun i j hij => by simpa using congrArg Complex.ofReal (hB2 i j hij)) hV hi ε
    refine h.trans (congrArg (· * _) ?_)
    unfold pairWeight
    push_cast
    congr 1 <;> refine Finset.prod_congr rfl fun w _ => Finset.prod_congr rfl fun w' _ => ?_ <;>
      split_ifs <;> simp
  refine ⟨fun ε => ?_, fun ε Λ hΛ => tendsto_moment_of_pairs h1 hb1 hc ε (hw ε) fun V hV => ?_⟩
  · have hodd (V : Equiv.Perm (Fin (2 * n + 1))) (hV : IsPairPartition V) : False := by
      have := two_mul_card_opener hV
      omega
    have h := tendsto_moment_of_pairs h1 hb1 hc ε (Λ := 0) (hw ε) fun V hV => (hodd V hV).elim
    rwa [Finset.sum_eq_zero fun V hV => (hodd V (Finset.mem_filter.1 hV).2).elim] at h
  · have h2 : Fintype.card (Opener V) = n := by
      have := two_mul_card_opener hV
      omega
    rw [h2]
    exact hΛ V hV

end QOU.Transcendental.Analysis.BlitvicTwoParameterClt
