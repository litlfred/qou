/-
Copyright (c) 2026 Quantum Observable Universe. All rights reserved.
Licensed under CC BY 4.0.
-/
import QOU.StandardModel.AlphaEmFormBMonotonicityAndTwoLoop

set_option autoImplicit false

/-!
# Sibling Lean Witness for `prop:alpha-em-specht-exclusion-and-two-loop-monotone`

Re-exports the bundled `[CommRing R]` / `ℚ` theorem statement for
[`prop:alpha-em-specht-exclusion-and-two-loop-monotone`](alpha-em-specht-exclusion-and-two-loop-monotone.md)
from [`QOU.StandardModel.AlphaEmFormBMonotonicityAndTwoLoop`](../../quantum-observable-universe/lean/QOU/StandardModel/AlphaEmFormBMonotonicityAndTwoLoop.lean)
with zero transcendental imports.

-- Ref: [leitner2026] prop:alpha-em-specht-exclusion-and-two-loop-monotone — content block
-/

namespace QOU.StandardModel.AlphaEmSpechtAndTwoLoopBlock

open QOU.StandardModel.AlphaEmSpechtHookExclusion90
open QOU.StandardModel.AlphaEmFormBMonotonicityAndTwoLoop

/-- Bundled witness for `prop:alpha-em-specht-exclusion-and-two-loop-monotone`. -/
theorem prop_alpha_em_specht_exclusion_and_two_loop_monotone
    {R : Type*} [CommRing R] (q : Rˣ) (T0 q2 h μ₁ δ A : R) :
    ((∀ lam : List ℕ, IsPartition 9 lam → spechtDim 9 lam ≠ 90) ∧
      (∀ lam : List ℕ, IsPartition 10 lam →
        (spechtDim 10 lam = 90 ↔ (lam = [6, 4] ∨ lam = [2, 2, 2, 2, 1, 1]))) ∧
      qFactBalU q 10 = qFactBalU q 8 * (qIntBalU q 9 * qIntBalU q 10) ∧
      qIntBalU q 2 * qBigonTenU q = qIntBalU q 9 * qIntBalU q 10) ∧
    (qIntBalU q 9 * qIntBalU q 10 =
        9 * symmChordPow q 1 + 8 * symmChordPow q 3 + 7 * symmChordPow q 5 +
        6 * symmChordPow q 7 + 5 * symmChordPow q 9 + 4 * symmChordPow q 11 +
        3 * symmChordPow q 13 + 2 * symmChordPow q 15 + symmChordPow q 17 ∧
      748 < emTreeLaurentDeriv qBandLo) ∧
    (∀ (q₁ q₂ : ℚˣ) (z0 μ₁q A₁ A₂ : ℚ),
      (110 : ℚ) / 100 ≤ (q₁ : ℚ) → (q₁ : ℚ) < (q₂ : ℚ) → (q₂ : ℚ) ≤ 112 / 100 →
      z0 ≤ 1 → 0 ≤ μ₁q → 3 * μ₁q ≤ 1 → 125 ≤ A₁ → 125 ≤ A₂ →
      formBCleared q₁ z0 μ₁q A₁ = 0 → formBCleared q₂ z0 μ₁q A₂ = 0 → A₁ < A₂) ∧
    (IsAlgebraicTwoLoopBringRoot T0 q2 h μ₁ δ A ↔
      q2 * μ₁ ^ 2 * δ = emClearedCubic T0 (q2 * μ₁) (q2 * μ₁ * h ^ 2) A) :=
  alpha_em_specht_and_two_loop_monotone_package q T0 q2 h μ₁ δ A

open QOU.MassTheory.EmVertexPairScalarChain (HeckeGen vertexPair vertexPair_eq_neg_hsq)
open QOU.MassTheory.EmTwoLoopMeasureConnected
  (LoopMeasure connected factorizes_iff_connected_eq_zero not_factorizes_of_excess)

universe u v

private lemma unit_inv_pos_and_le_one'
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (q : Sˣ) (hq1 : (1 : S) ≤ (q : S)) :
    (0 : S) < (↑q⁻¹ : S) ∧ (↑q⁻¹ : S) ≤ 1 := by
  have hq0 : (0 : S) < (q : S) := lt_of_lt_of_le zero_lt_one hq1
  have hmul : (q : S) * (↑q⁻¹ : S) = 1 := Units.mul_inv q
  have hpos : (0 : S) < (↑q⁻¹ : S) := by
    by_contra hle
    push_neg at hle
    have : (q : S) * (↑q⁻¹ : S) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le hle
    rw [hmul] at this
    exact absurd this (not_le.mpr zero_lt_one)
  refine ⟨hpos, ?_⟩
  by_contra hgt
  push_neg at hgt
  have : (1 : S) * 1 < (q : S) * (↑q⁻¹ : S) := by
    calc (1 : S) * 1 < 1 * (↑q⁻¹ : S) := by rw [one_mul, one_mul]; exact hgt
      _ ≤ (q : S) * (↑q⁻¹ : S) := mul_le_mul_of_nonneg_right hq1 hpos.le
  rw [hmul, one_mul] at this
  exact lt_irrefl _ this

/-- **Full statement of `prop:alpha-em-specht-exclusion-and-two-loop-monotone`.**

Each conjunct is one clause of the narrative statement, in its order:

* Part 1: `partitions n` lists exactly the partitions of `n` (`n = 9, 10`), `p(9) = 30`,
  `p(10) = 42`, the Plancherel sums `∑ (f^λ)² = 9!` and `10!`; no `λ ⊢ 9` has `f^λ = 90`;
  `λ ⊢ 10` has `f^λ = 90` iff `λ ∈ {(6,4), (2⁴,1²)}`, whose quantum hook products agree and equal
  `[7][6][5][4]²[3][2]²`; the cleared defect identity over `R`, its strict positivity over every
  strict ordered commutative ring at a unit `p > 1`; no partition of `9` or `10` realises the
  quantum hook identity over all commutative rings; the parabolic coset and bigon identities,
  with `B̃₁₀` the stated product.
* Part 2: the nine-chord expansion over `R`; `D_q ≥ 90 > 0` for `q ≥ 1` over every strict
  ordered commutative ring; `D_q > 748` at `110/100` and `843 < D_q < 844` at `111/100`; the
  strict secant bound for `1 ≤ q₁ < q₂`.
* Part 3: the loop chord identity over `R`; on `ℚ`, for `q ∈ [110/100, 112/100]`:
  `128 < q[9][10] < 146`, and for `z₀ ≤ 1`, `0 ≤ μ₁ ≤ 1/3`: `∂_A F ≥ 10124 > 0` for `A ≥ 125`
  and at most one root `A ≥ 125` for any constant term; strict implicit monotonicity.
* Part 4: the division-free two-loop reduction over `R`; the rational envelope dichotomy;
  every two-vertex Hecke skein insertion is `-h²`, the `δ = 0` cubic is the Form-B cubic, and
  a two-loop coefficient outside a subring containing `θ` and `μ₁` forces `κ₂ = μ₂ - μ₁² ≠ 0`. -/
theorem alpha_em_specht_exclusion_and_two_loop_monotone_statement
    {R : Type u} [CommRing R] (q : Rˣ) :
    -- Part 1
    ((∀ lam : List ℕ, lam ∈ partitions 9 ↔ IsPartition 9 lam) ∧
      (∀ lam : List ℕ, lam ∈ partitions 10 ↔ IsPartition 10 lam) ∧
      (partitions 9).length = 30 ∧ (partitions 10).length = 42 ∧
      ((partitions 9).map (fun lam => (spechtDim 9 lam) ^ 2)).sum = Nat.factorial 9 ∧
      Nat.factorial 9 = 362880 ∧
      ((partitions 10).map (fun lam => (spechtDim 10 lam) ^ 2)).sum = Nat.factorial 10 ∧
      Nat.factorial 10 = 3628800 ∧
      (∀ lam : List ℕ, IsPartition 9 lam → spechtDim 9 lam ≠ 90) ∧
      (∀ lam : List ℕ, IsPartition 10 lam →
        (spechtDim 10 lam = 90 ↔ (lam = [6, 4] ∨ lam = [2, 2, 2, 2, 1, 1]))) ∧
      qHookProdU q [6, 4] = qHookProdU q [2, 2, 2, 2, 1, 1] ∧
      qHookProdU q [6, 4] =
        qIntBalU q 7 * qIntBalU q 6 * qIntBalU q 5 * qIntBalU q 4 ^ 2 * qIntBalU q 3 *
          qIntBalU q 2 ^ 2 ∧
      qFactBalU q 10 - (qIntBalU q 9 * qIntBalU q 10) * qHookProdU q [6, 4] =
        (qIntBalU q 9 * qIntBalU q 10 * qIntBalU q 7 * qIntBalU q 6 * qIntBalU q 5 *
          qIntBalU q 4 ^ 2 * qIntBalU q 3 * qIntBalU q 2) *
          (((q : R) ^ 4 + (↑q⁻¹ : R) ^ 4) - ((q : R) + (↑q⁻¹ : R))) ∧
      (∀ (S : Type v) [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] (p : Sˣ),
        (1 : S) < (p : S) →
        (0 : S) < qFactBalU p 10 - (qIntBalU p 9 * qIntBalU p 10) * qHookProdU p [6, 4] ∧
        (0 : S) < qFactBalU p 10 -
          (qIntBalU p 9 * qIntBalU p 10) * qHookProdU p [2, 2, 2, 2, 1, 1]) ∧
      ((∀ lam : List ℕ, IsPartition 9 lam →
          ¬ (∀ (R' : Type) [CommRing R'] (q' : R'ˣ),
              qFactBalU q' 9 = (qIntBalU q' 9 * qIntBalU q' 10) * qHookProdU q' lam)) ∧
        (∀ lam : List ℕ, IsPartition 10 lam →
          ¬ (∀ (R' : Type) [CommRing R'] (q' : R'ˣ),
              qFactBalU q' 10 = (qIntBalU q' 9 * qIntBalU q' 10) * qHookProdU q' lam))) ∧
      qFactBalU q 10 = qFactBalU q 8 * (qIntBalU q 9 * qIntBalU q 10) ∧
      qIntBalU q 2 * qBigonTenU q = qIntBalU q 9 * qIntBalU q 10 ∧
      qBigonTenU q = qIntBalU q 9 *
        ((q : R) ^ 8 + (q : R) ^ 4 + 1 + (↑q⁻¹ : R) ^ 4 + (↑q⁻¹ : R) ^ 8)) ∧
    -- Part 2
    (qIntBalU q 9 * qIntBalU q 10 =
        9 * symmChordPow q 1 + 8 * symmChordPow q 3 + 7 * symmChordPow q 5 +
        6 * symmChordPow q 7 + 5 * symmChordPow q 9 + 4 * symmChordPow q 11 +
        3 * symmChordPow q 13 + 2 * symmChordPow q 15 + symmChordPow q 17 ∧
      (∀ (S : Type v) [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] (p : Sˣ),
        (1 : S) ≤ (p : S) → (90 : S) ≤ emTreeLaurentDeriv p ∧ (0 : S) < emTreeLaurentDeriv p) ∧
      748 < emTreeLaurentDeriv qBandLo ∧
      843 < emTreeLaurentDeriv qBandMid ∧ emTreeLaurentDeriv qBandMid < 844 ∧
      (∀ (S : Type v) [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] (p₁ p₂ : Sˣ),
        (1 : S) ≤ (p₁ : S) → (p₁ : S) < (p₂ : S) →
        90 * ((p₂ : S) - (p₁ : S)) < emTreeU p₂ - emTreeU p₁)) ∧
    -- Part 3
    ((∀ A : R, qIntBalU q 2 * (A - ((q : R) - (↑q⁻¹ : R)) ^ 2) =
        (A + 4) * qIntBalU q 2 - (qIntBalU q 2) ^ 3) ∧
      (∀ p : ℚˣ, (110 : ℚ) / 100 ≤ (p : ℚ) → (p : ℚ) ≤ 112 / 100 →
        128 < emTreeU p ∧ emTreeU p < 146) ∧
      (∀ (p : ℚˣ) (z0 μ₁ : ℚ),
        (110 : ℚ) / 100 ≤ (p : ℚ) → (p : ℚ) ≤ 112 / 100 →
        z0 ≤ 1 → 0 ≤ μ₁ → 3 * μ₁ ≤ 1 →
        (∀ A : ℚ, 125 ≤ A →
          (10124 : ℚ) ≤ emClearedCubicDerivA (emTreeU p + z0) (qIntBalU p 2 * μ₁) A ∧
          (0 : ℚ) < emClearedCubicDerivA (emTreeU p + z0) (qIntBalU p 2 * μ₁) A) ∧
        (∀ K A₁ A₂ : ℚ, 125 ≤ A₁ → 125 ≤ A₂ →
          emClearedCubic (emTreeU p + z0) (qIntBalU p 2 * μ₁) K A₁ = 0 →
          emClearedCubic (emTreeU p + z0) (qIntBalU p 2 * μ₁) K A₂ = 0 → A₁ = A₂)) ∧
      (∀ (q₁ q₂ : ℚˣ) (z0 μ₁ A₁ A₂ : ℚ),
        (110 : ℚ) / 100 ≤ (q₁ : ℚ) → (q₁ : ℚ) < (q₂ : ℚ) → (q₂ : ℚ) ≤ 112 / 100 →
        z0 ≤ 1 → 0 ≤ μ₁ → 3 * μ₁ ≤ 1 → 125 ≤ A₁ → 125 ≤ A₂ →
        formBCleared q₁ z0 μ₁ A₁ = 0 → formBCleared q₂ z0 μ₁ A₂ = 0 → A₁ < A₂)) ∧
    -- Part 4
    ((∀ T0 q2 h μ₁ δ A : R, IsAlgebraicTwoLoopBringRoot T0 q2 h μ₁ δ A ↔
        q2 * μ₁ ^ 2 * δ = emClearedCubic T0 (q2 * μ₁) (q2 * μ₁ * h ^ 2) A) ∧
      (∀ T0 q2 h μ₁ A_B A : ℚ,
        0 < q2 → 0 < μ₁ → T0 ≤ 147 → q2 * μ₁ ≤ 1 → 125 ≤ A_B → 125 ≤ A →
        emClearedCubic T0 (q2 * μ₁) (q2 * μ₁ * h ^ 2) A_B = 0 →
        ((∃ δ : ℚ, 0 ≤ δ ∧ IsAlgebraicTwoLoopBringRoot T0 q2 h μ₁ δ A) ↔ A_B ≤ A) ∧
        (IsAlgebraicTwoLoopBringRoot T0 q2 h μ₁ 0 A ↔ A = A_B)) ∧
      (∀ (Alg : Type v) [Ring Alg] [Algebra R Alg] (h : R) (g g' : HeckeGen (A := Alg) h),
        vertexPair g g' = algebraMap R Alg (-h ^ 2)) ∧
      (∀ T0 q2 h μ₁ A : R, IsAlgebraicTwoLoopBringRoot T0 q2 h μ₁ 0 A ↔
        emClearedCubic T0 (q2 * μ₁) (q2 * μ₁ * h ^ 2) A = 0) ∧
      (∀ (S₀ : Subring R) (μ : LoopMeasure R) (θ : R),
        θ ∈ S₀ → μ.μ₁ ∈ S₀ → θ * μ.μ₂ ∉ S₀ → connected μ ≠ 0)) := by
  have hpl := partitions_nine_ten_plancherel_and_divisibility
  have hhook := qHookProdU_six_four_eq_conj q
  have h1 : qIntBalU q 1 = 1 := by simp [qIntBalU, QStep.qIntSym]
  have hband := formB_band_110_112_uniqueness_and_monotonicity_rat
  refine ⟨⟨mem_partitions_iff_isPartition 9, mem_partitions_iff_isPartition 10,
      hpl.1, hpl.2.1, ?_, hpl.2.2.2.2.2.1, ?_, hpl.2.2.2.2.2.2.2,
      fun _ hlam => (spechtDim_nine_ne_90_of_isPartition hlam).1,
      fun _ hlam => (spechtDim_ten_eq_90_iff_of_isPartition hlam).1,
      hhook.1, ?_, specht_six_four_cleared_qhook_defect q, ?_,
      no_specht_nine_or_ten_matches_tree_identically,
      (parabolic_and_bigon_realize_tree q).1, (parabolic_and_bigon_realize_tree q).2, rfl⟩,
    ⟨em_tree_nine_chord_expansion q,
      fun S _ _ _ p hp => emTreeLaurentDeriv_ge_90_and_pos p hp,
      hband.1.1, hband.1.2.1, hband.1.2.2,
      fun S _ _ _ p₁ p₂ h1 hlt => (emTreeU_strictMono_and_secant_ge_90 h1 hlt).2.1⟩,
    ⟨formB_loop_chord_identity q, hband.2.1, ?_, hband.2.2.2⟩,
    ⟨algebraicTwoLoop_iff_cleared_deltaReq,
      fun T0 q2 h μ₁ A_B A hq2 hμ hT hH hAB hA hroot =>
        unpinned_twoLoop_envelope_iff_ge_formB_rat hq2 hμ hT hH hAB hA hroot,
      fun Alg _ _ h g g' => vertexPair_eq_neg_hsq g g', ?_, ?_⟩⟩
  · rw [hpl.2.2.2.2.1, hpl.2.2.2.2.2.1]
  · rw [hpl.2.2.2.2.2.2.1, hpl.2.2.2.2.2.2.2]
  · rw [hhook.2, h1]; ring
  · intro S _ _ _ p hp
    have hs := specht_six_four_and_conj_strict_excess_ordered p hp
    exact ⟨sub_pos.mpr hs.1, sub_pos.mpr hs.2⟩
  · intro p z0 μ₁ hlo hhi hz0 hμ0 hμ_hi
    have ht := (hband.2.1 p hlo hhi).2
    have hT : emTreeU p + z0 ≤ 147 := by linarith
    have hq1 : (1 : ℚ) ≤ (p : ℚ) := by linarith
    have hinv := unit_inv_pos_and_le_one' p hq1
    have hq2_le3 : qIntBalU p 2 ≤ 3 := by
      unfold qIntBalU; simp only [QStep.qIntSym, Finset.sum_range_succ, Finset.sum_range_zero]
      linarith [hhi, hinv.2]
    have hH : qIntBalU p 2 * μ₁ ≤ 1 := by nlinarith
    have hmain := emClearedCubicDerivA_pos_and_strictMono_above hT hH
    exact ⟨hmain.1, hmain.2.2⟩
  · intro T0 q2 h μ₁ A
    rw [algebraicTwoLoop_iff_cleared_deltaReq, mul_zero, eq_comm]
  · intro S₀ μ θ hθ hμ hout hc
    exact not_factorizes_of_excess S₀ μ θ hθ hμ hout
      ((factorizes_iff_connected_eq_zero μ).mpr hc)

end QOU.StandardModel.AlphaEmSpechtAndTwoLoopBlock
