import MathlibExt.PairPatternWeight
import MathlibExt.QPairWord
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt.IntegrableEdgeFactor
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt.IntegralEdgeFactor
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt.MapCoefficients
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt.TendstoMomentOfPairs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.Defs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.InjSumTendsto

/-!
# Speicher's non-commutative central limit theorem

Theorem 1 of the source, after Speicher: the elements commute or anticommute, with independent
random signs of mean `q`.

The signs are `s i j` for `i < j`, and the commutation relation (2) uses the sign of the unordered
pair, since interchanging `i` and `j` in (2) forces `s(j,i) = s(i,j)`. As in Theorem 2, `b` may
depend on the draw `ω`, because the relation (2) does. That `q ∈ [-1, 1]` follows from the other
hypotheses and is not assumed.

-- Ref: [blitvic2012-clt] §1, Condition 1 and Theorem 1, eqs. (1)–(4) (arXiv:1205.4003v1, p. 2)
-/

open MeasureTheory ProbabilityTheory Filter Topology
open InjectionPairs PairPartitionWeight PairPatternWords InjectionStrongLaw

namespace QOU.Transcendental.Analysis.BlitvicTwoParameterClt

/-- **Blitvić, Theorem 1 (Speicher): the non-commutative central limit theorem.** Let `s(i,j)`,
`i < j`, be i.i.d. signs with `E s = q`, and let `b` satisfy Condition 1 and
`b_i^ε b_j^ε' = s(j,i) b_j^ε' b_i^ε` for `i ≠ j`. Then almost surely every mixed moment of `S_N` of
odd length tends to `0`, and every mixed moment of length `2n` tends to
`∑_V q^{cross V} ∏ φ(b^{ε(w)} b^{ε(z)})`, summed over the pair partitions `V` of `[2n]`.

Cited result: arxiv-1205.4003v1#theorem:1 -/
theorem blitvic_theorem_1 {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A] [StarModule ℂ A]
    {Ω : Type*} [MeasurableSpace Ω] {P : MeasureTheory.Measure Ω} [IsProbabilityMeasure P] {q : ℝ}
    {s : ℕ → ℕ → Ω → ℝ} {φ : A →ₗ[ℂ] ℂ} {b : Ω → ℕ → A}
    (hind : iIndepFun (fun p : {p : ℕ × ℕ // p.1 < p.2} => s p.1.1 p.1.2) P)
    (hid : ∀ i j, i < j → IdentDistrib (s i j) (s 0 1) P P)
    (hs : ∀ i j ω, i < j → s i j ω = 1 ∨ s i j ω = -1) (hE : ∫ ω, s 0 1 ω ∂P = q)
    (hφ : φ 1 = 1) (hb : ∀ ω, Condition1 φ (b ω))
    (hc : ∀ ω, Commutation (fun _ _ i j => s (min i j) (max i j) ω) (b ω)) :
    ∀ᵐ ω ∂P, ∀ n : ℕ,
      (∀ ε : Fin (2 * n + 1) → Bool,
        Tendsto (fun N => moment φ (b ω) N ε) atTop (𝓝 0)) ∧
      (∀ ε : Fin (2 * n) → Bool,
        Tendsto (fun N => moment φ (b ω) N ε) atTop
          (𝓝 (∑ V ∈ (Finset.univ : Finset (Equiv.Perm (Fin (2 * n)))).filter IsPairPartition,
            ((q ^ cross V : ℝ) : ℂ) *
              ∏ w ∈ (Finset.univ : Finset (Fin (2 * n))).filter (fun w => w < V w),
                φ (pw (b ω 0) (ε w) * pw (b ω 0) (ε (V w)))))) := by
  have hsq (i j : ℕ) (ω : Ω) (h : i < j) : s i j ω * s i j ω = 1 := by
    rcases hs i j ω h with e | e <;> rw [e] <;> norm_num
  have hm01 : AEMeasurable (s 0 1) P := (hid 0 1 one_pos).aemeasurable_fst
  have hi1 : Integrable (s 0 1) P :=
    Integrable.of_bound hm01.aestronglyMeasurable 1 (Eventually.of_forall fun ω => by
      rcases hs 0 1 ω one_pos with e | e <;> rw [e] <;> simp)
  have hone : (fun ω => s 0 1 ω ^ 2) = fun _ => 1 := by
    funext ω; rw [sq]; exact hsq 0 1 ω one_pos
  let ν := P.map (s 0 1)
  haveI : IsProbabilityMeasure ν := Measure.isProbabilityMeasure_map_iff hm01 |>.mpr inferInstance
  have h1 : Integrable (fun x : ℝ => x) ν :=
    (integrable_map_measure aestronglyMeasurable_id hm01).2 hi1
  have h2 : Integrable (fun x : ℝ => x ^ 2) ν :=
    by
    refine (integrable_map_measure (by fun_prop) hm01).2 ?_
    change Integrable (fun ω => s 0 1 ω ^ 2) P
    rw [hone]
    exact integrable_const _
  have e1 : ∫ x : ℝ, x ∂ν = q * (1 : ℝ)⁻¹ := by
    rw [inv_one, mul_one]; exact (integral_map hm01 (by fun_prop)).trans hE
  have e2 : ∫ x : ℝ, x ^ 2 ∂ν = 1 := by
    refine (integral_map hm01 (by fun_prop)).trans ?_
    rw [hone]; simp
  have hQ : ∀ᵐ y ∂(arrayLaw ν), ∀ (m : ℕ) (V : Equiv.Perm (Fin m)), Tendsto (fun N : ℕ =>
      (∑ g ∈ injections (Opener V) N, edgeProd (edgeFactor V 1) g fun e => y (edgeLabel g e)) /
        (N : ℝ) ^ Fintype.card (Opener V))
        atTop (𝓝 (∏ e : Edge (Opener V), edgeMean V q 1 e.1.1.1 e.1.2.1)) :=
    ae_all_iff.2 fun m => ae_all_iff.2 fun V =>
      injSum_tendsto (measurable_edgeFactor V 1) (integrable_edgeFactor h1 h2 V 1) _
        (integral_edgeFactor one_pos e1 e2 V)
  obtain ⟨hX, hlaw⟩ := map_coefficients hind hid
  replace hlaw : P.map (fun ω (p : OffDiagPair) => s (orderedPair p).1.1 (orderedPair p).1.2 ω) =
    arrayLaw ν := hlaw
  rw [← hlaw] at hQ
  filter_upwards [ae_of_ae_map hX hQ] with ω hω
  let S : ℕ → ℕ → ℝ := fun i j => s (min i j) (max i j) ω
  have hS (i j : ℕ) (h : i < j) : S i j = s i j ω := by
    simp only [S, min_eq_left h.le, max_eq_right h.le]
  have hSS (i j : ℕ) (h : i < j) : S i j * S i j = 1 := by rw [hS i j h, hsq i j ω h]
  have key {m : ℕ} (ε : Fin m → Bool) :
      Tendsto (fun N => moment φ (b ω) N ε) atTop
        (𝓝 (∑ V ∈ (Finset.univ : Finset (Equiv.Perm (Fin m))).filter IsPairPartition,
          ((q ^ cross V : ℝ) : ℂ) * ∏ w ∈ (Finset.univ : Finset (Fin m)).filter (fun w => w < V w),
            φ (pw (b ω 0) (ε w) * pw (b ω 0) (ε (V w))))) := by
    refine tendsto_moment_of_pairs hφ (hb ω) (hc ω) ε
      (β := fun _ i => ∏ k, ∏ l, if k < l ∧ i l < i k then S (i l) (i k) else 1)
      (fun V hV i hi => ?_) fun V hV => ?_
    · refine (map_word_sign (x := letter (b ω)) (s := fun i j => ((S i j : ℝ) : ℂ))
        (fun a p h => hc ω _ _ _ _ h.ne') hφ
        (fun blocks hs hne => (hb ω).factors blocks hs.isChain hne)
        (fun i => (hb ω).covariance_const i 0) hV hi ε).trans (congrArg (· * _) ?_)
      push_cast
      refine Finset.prod_congr rfl fun k _ => Finset.prod_congr rfl fun l _ => ?_
      split_ifs <;> simp
    · have h := hω m V
      rw [prod_edgeMean hV, one_pow, mul_one] at h
      refine h.congr fun N => ?_
      rw [sum_pairedWords hV]
      congr 1
      refine Finset.sum_congr rfl fun g _ => ?_
      have hε (w : Fin m) (hw : w < V w) :
          decide (¬ w < V w) = false ∧ decide (¬ V w < V (V w)) = true := by
        rw [(hV w).2]
        simp [hw, hw.le]
      refine Eq.trans ?_ (inversion_prod_eq_edgeProd (C := fun _ _ => S) (t := (1 : ℝ)) (μ := S)
        (fun _ _ _ => rfl) (fun _ _ _ => (one_mul _).symm)
        hSS hSS
        (fun w => decide (¬ w < V w)) hV g hε).symm
      unfold edgeProd
      refine Finset.prod_congr rfl fun e _ => ?_
      have hne : g e.1.1 ≠ g e.1.2 := fun h => e.2.ne (g.injective h)
      exact congrArg (edgeFactor V 1 e _) (hS _ _ (min_lt_max.2 hne)).symm
  intro n
  refine ⟨fun ε => ?_, fun ε => key ε⟩
  have h := key ε
  rwa [Finset.sum_eq_zero fun V hV => ?_] at h
  have := two_mul_card_opener (Finset.mem_filter.1 hV).2
  omega

end QOU.Transcendental.Analysis.BlitvicTwoParameterClt
