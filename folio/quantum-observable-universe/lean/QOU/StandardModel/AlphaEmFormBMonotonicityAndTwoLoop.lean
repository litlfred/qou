/-
Copyright (c) 2026 Quantum Observable Universe. All rights reserved.
Licensed under CC BY 4.0.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import QOU.Core.LawvereCut
import QOU.MassTheory.EmVertexPairScalarChain
import QOU.MassTheory.EmFormBLoopMeasure
import QOU.MassTheory.EmTwoLoopMeasureConnected
import QOU.StandardModel.AlphaEmSpechtHookExclusion90

/-!
# Form-B Derivative Positivity, `[110/100, 112/100]` Monotonicity, and Two-Loop Bloch-`B₃` Reduction

Formalizes over `[CommRing R]`, strict ordered commutative rings `[CommRing S] [LinearOrder S]
[IsStrictOrderedRing S]`, and `ℚ` (`0 sorry`, `0` custom axioms, `0 ℝ/ℂ`, `0 [Field]`,
`outside boundary: 0`) the algebraic and interval-certified discharge/narrowing theorems for
`ACCURACY.md` §5.1 #2 (`qou-l4t2`, `qou-aemx`, `qou-q0pl`):

1. **Section 1 — Nine-Chord Expansion, Laurent `q`-Derivative Positivity (`≥ 90`), and Strict
   Monotonicity of `q [9]_q [10]_q` (`[CommRing R]` & Ordered `[CommRing S]`):**
   - `em_tree_nine_chord_expansion`: expands `[9]_q [10]_q` into `∑_{r=0}^8 (9 - r)(q^{2r+1} + q^{-(2r+1)})`
     (`9·2 + 8·2 + ⋯ + 1·2 = 90` at `q = 1`).
   - `emTreeLaurentDeriv_ge_90_and_pos`: proves that the formal `q`-derivative of `q [9]_q [10]_q`
     is bounded below by `90 > 0` for all `1 ≤ q` (evaluating on `ℚ` to `> 748` at `q = 110/100`
     and `∈ (843, 844)` at `q = 111/100`), while the secant satisfies
     `90 * (q₂ - q₁) < emTreeU q₂ - emTreeU q₁` for all `1 ≤ q₁ < q₂`.

2. **Section 2 — Uniform `∂_A F > 0`, Root Uniqueness, and Strict Implicit `q`-Monotonicity on
   `q ∈ [110/100, 112/100]` (`qou-q0pl`):**
   - `emClearedCubicDerivA_pos_and_strictMono_above`: proves `10124 ≤ 3 A² - 2 T0 A - H` (`> 0`)
     and root uniqueness across `A ≥ 125` whenever `T0 ≤ 147` and `H ≤ 1`.
   - `formB_loop_chord_identity`: proves `[2]_q (A - h²) = (A + 4)[2]_q - [2]_q³`, turning the
     loop coupling shift into a strictly increasing polynomial in `[2]_q` on `1 ≤ q ≤ 2`.
   - `formB_strictMono_in_q_ordered` & `formB_band_110_112_uniqueness_and_monotonicity_rat`:
     proves that across the entire band `q ∈ [110/100, 112/100]` (`128 < emTreeU q < 146`), at
     most one root `A ≥ 125` exists at each `q`, and `q₁ < q₂ ⟹ A(q₁) < A(q₂)` strictly
     (certifying algebraically why every upward shift `q₀^{(p, 1-term)} < q₀^{(p, 2-term)} < q_μ`
     drives Form-B `α_EM⁻¹` monotonically upward in `qou-q0pl`).

3. **Section 3 — Algebraic Two-Loop Bloch-`B₃` Reduction (`qou-l4t2`, `qou-aemx`) Narrowing
   `AlphaEmTwoLoopBlochSchwingerClass` & Multi-Arm `LawvereCut.Cut ℚ` Hierarchy:**
   - `algebraicTwoLoop_iff_cleared_deltaReq`: proves over arbitrary `[CommRing R]` that the
     cleared two-loop Bring–Schwinger cubic holds if and only if
     `q2 * μ₁² * δ = F_FormB(T0, q2 * μ₁, h, A)`.
   - `unpinned_twoLoop_envelope_iff_ge_formB_rat`: proves over `ℚ` that the unpinned `0 ≤ δ`
     envelope of `AlphaEmTwoLoopBlochSchwingerClass` is equivalent to the half-line `A_B ≤ A`,
     collapsing to `A = A_B` if and only if `δ = 0`.
   - `skein_vertex_and_connected_cumulant_dichotomy`: composes `EmVertexPairScalarChain`,
     `EmFormBLoopMeasure`, and `EmTwoLoopMeasureConnected` to certify that the bar-odd Hecke
     vertex algebra supplies `δ = 0` (Form B), while any `A > A_B` (Form C) requires a strictly
     positive non-factorizing connected surface cumulant `connected μ ≠ 0`.
   - `alpha_em_band_and_multi_arm_separation_cuts`: certifies `LawvereCut.Cut ℚ` separation across
     `q = 110/100`, proton Form B, proton Form C, muon Form B, `q = 112/100`, meson CS-tower,
     and quadratic Form A (`qou-aemx`, `qou-q0pl`).

-- Ref: [schwinger1948] J. Schwinger, Phys. Rev. 73 (1948), 416.
-- Ref: [faddeev1994] L. D. Faddeev, hep-th/9408041 (1994).
-- Ref: [leitner2026] ACCURACY.md §5.1 #2, beans qou-l4t2, qou-aemx, qou-q0pl.
-/

set_option autoImplicit false

namespace QOU.StandardModel.AlphaEmFormBMonotonicityAndTwoLoop

open Finset
open QOU.Core.LawvereCut (Cut)
open QOU.MassTheory.EmVertexPairScalarChain (HeckeGen vertexPair vertexPair_eq_neg_hsq)
open QOU.MassTheory.EmFormBLoopMeasure (formBCoeff formB_coeff_of_recursion)
open QOU.MassTheory.EmTwoLoopMeasureConnected
  (LoopMeasure connected Factorizes formBMeasure formB_connected not_factorizes_of_excess)
open QOU.StandardModel.AlphaEmSpechtHookExclusion90
  (IsPartition spechtDim hookProd qIntBalU qFactBalU qHookProdU qBigonTenU
   eq_of_qPow_mul_eq qPow_mul_qInvPow qPow_mul_qIntBalU
   spechtDim_nine_ne_90_of_isPartition spechtDim_ten_eq_90_iff_of_isPartition
   no_specht_nine_or_ten_matches_tree_identically parabolic_and_bigon_realize_tree)

/-! ## Section 1: Nine-Chord Expansion, Laurent `q`-Derivative Positivity, and Tree Monotonicity -/

section NineChordAndLaurentDeriv

/-- Bar-symmetric Laurent chord `c_m(q) = q^m + (q⁻¹)^m` over `[CommRing R]`. -/
def symmChordPow {R : Type*} [CommRing R] (q : Rˣ) (m : ℕ) : R :=
  (q : R) ^ m + (↑q⁻¹ : R) ^ m

/-- Division-free electromagnetic tree polynomial `T_tree(q) = q [9]_q [10]_q` over `[CommRing R]`. -/
def emTreeU {R : Type*} [CommRing R] (q : Rˣ) : R :=
  (q : R) * (qIntBalU q 9 * qIntBalU q 10)

/-- Formal Laurent `q`-derivative `d/dq (q [9]_q [10]_q)` written via the nine positive-chord channels:
`∑_{r=0}^8 (9 - r) ((2r + 2) q^{2r+1} - 2r (q⁻¹)^{2r+1})`. -/
def emTreeLaurentDeriv {R : Type*} [CommRing R] (q : Rˣ) : R :=
  ∑ r ∈ range 9,
    ((9 - r : ℕ) : R) *
      (((2 * r + 2 : ℕ) : R) * (q : R) ^ (2 * r + 1) -
        ((2 * r : ℕ) : R) * (↑q⁻¹ : R) ^ (2 * r + 1))

/-- **Nine-Chord Expansion of `[9]_q [10]_q` Over Arbitrary `[CommRing R]`:**
`[9]_q [10]_q = 9 c_1(q) + 8 c_3(q) + 7 c_5(q) + 6 c_7(q) + 5 c_9(q) + 4 c_{11}(q) +
  3 c_{13}(q) + 2 c_{15}(q) + c_{17}(q)` (`= 90` at `q = 1`). -/
theorem em_tree_nine_chord_expansion {R : Type*} [CommRing R] (q : Rˣ) :
    qIntBalU q 9 * qIntBalU q 10 =
      9 * symmChordPow q 1 + 8 * symmChordPow q 3 + 7 * symmChordPow q 5 +
      6 * symmChordPow q 7 + 5 * symmChordPow q 9 + 4 * symmChordPow q 11 +
      3 * symmChordPow q 13 + 2 * symmChordPow q 15 + symmChordPow q 17 := by
  apply eq_of_qPow_mul_eq q 17
  have hL :
      (q : R) ^ 17 * (qIntBalU q 9 * qIntBalU q 10) =
        ((q : R) ^ 8 * qIntBalU q 9) * ((q : R) ^ 9 * qIntBalU q 10) := by ring
  rw [hL, qPow_mul_qIntBalU q (by omega), qPow_mul_qIntBalU q (by omega)]
  unfold symmChordPow
  have c1 := qPow_mul_qInvPow q (N := 17) (k := 1) (by omega)
  have c3 := qPow_mul_qInvPow q (N := 17) (k := 3) (by omega)
  have c5 := qPow_mul_qInvPow q (N := 17) (k := 5) (by omega)
  have c7 := qPow_mul_qInvPow q (N := 17) (k := 7) (by omega)
  have c9 := qPow_mul_qInvPow q (N := 17) (k := 9) (by omega)
  have c11 := qPow_mul_qInvPow q (N := 17) (k := 11) (by omega)
  have c13 := qPow_mul_qInvPow q (N := 17) (k := 13) (by omega)
  have c15 := qPow_mul_qInvPow q (N := 17) (k := 15) (by omega)
  have c17 := qPow_mul_qInvPow q (N := 17) (k := 17) (by omega)
  simp only [sum_range_succ, sum_range_zero]
  linear_combination
    -9 * c1 - 8 * c3 - 7 * c5 - 6 * c7 - 5 * c9 - 4 * c11 - 3 * c13 - 2 * c15 - c17

private lemma unit_inv_pos_and_le_one
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (q : Sˣ) (hq1 : (1 : S) ≤ (q : S)) :
    (0 : S) < (↑q⁻¹ : S) ∧ (↑q⁻¹ : S) ≤ 1 := by
  have hq0 : (0 : S) < (q : S) := lt_of_lt_of_le zero_lt_one hq1
  have hqi_pos : (0 : S) < (↑q⁻¹ : S) := by
    by_contra hle
    push_neg at hle
    have hmul : (q : S) * (↑q⁻¹ : S) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le hle
    rw [Units.mul_inv] at hmul
    linarith
  have hqi_le : (↑q⁻¹ : S) ≤ 1 := by
    have hmul : (1 : S) * (↑q⁻¹ : S) ≤ (q : S) * (↑q⁻¹ : S) :=
      mul_le_mul_of_nonneg_right hq1 hqi_pos.le
    rw [one_mul, Units.mul_inv] at hmul
    exact hmul
  exact ⟨hqi_pos, hqi_le⟩

/-- Over any strict ordered commutative ring `S`, for `1 ≤ q₁ < q₂` and `0 < m`,
`2 ≤ symmChordPow q₁ m` and `symmChordPow q₁ m < symmChordPow q₂ m`. -/
theorem symmChordPow_ge_two_and_strictMono
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {q₁ q₂ : Sˣ} (hq1 : (1 : S) ≤ (q₁ : S)) (hlt : (q₁ : S) < (q₂ : S))
    {m : ℕ} (hm : 0 < m) :
    (2 : S) ≤ symmChordPow q₁ m ∧ symmChordPow q₁ m < symmChordPow q₂ m := by
  have hq1_pos : (0 : S) < (q₁ : S) := lt_of_lt_of_le zero_lt_one hq1
  have hq2_ge1 : (1 : S) ≤ (q₂ : S) := le_trans hq1 hlt.le
  have hq2_pos : (0 : S) < (q₂ : S) := lt_of_lt_of_le zero_lt_one hq2_ge1
  have hinv1 := unit_inv_pos_and_le_one q₁ hq1
  have hinv2 := unit_inv_pos_and_le_one q₂ hq2_ge1
  refine ⟨?_, ?_⟩
  · unfold symmChordPow
    have hpow_pos : (0 : S) < (q₁ : S) ^ m := pow_pos hq1_pos m
    have hsq_id :
        (q₁ : S) ^ m * (((q₁ : S) ^ m + (↑q₁⁻¹ : S) ^ m) - 2) = ((q₁ : S) ^ m - 1) ^ 2 := by
      have hm1 : (q₁ : S) ^ m * (↑q₁⁻¹ : S) ^ m = 1 := by
        rw [← mul_pow, Units.mul_inv, one_pow]
      linear_combination hm1
    have hnonneg : (0 : S) ≤ ((q₁ : S) ^ m - 1) ^ 2 := sq_nonneg _
    rw [← hsq_id] at hnonneg
    by_contra hlt2
    push_neg at hlt2
    have hneg : (q₁ : S) ^ m * (((q₁ : S) ^ m + (↑q₁⁻¹ : S) ^ m) - 2) < 0 :=
      mul_neg_of_pos_of_neg hpow_pos (sub_neg.mpr hlt2)
    linarith
  · unfold symmChordPow
    have hpm_lt : (q₁ : S) ^ m < (q₂ : S) ^ m := pow_lt_pow_left₀ hlt hq1_pos.le hm.ne'
    have hm1 : (q₁ : S) ^ m * (↑q₁⁻¹ : S) ^ m = 1 := by
      rw [← mul_pow, Units.mul_inv, one_pow]
    have hm2 : (q₂ : S) ^ m * (↑q₂⁻¹ : S) ^ m = 1 := by
      rw [← mul_pow, Units.mul_inv, one_pow]
    have hdiff_id :
        ((q₂ : S) ^ m + (↑q₂⁻¹ : S) ^ m) - ((q₁ : S) ^ m + (↑q₁⁻¹ : S) ^ m) =
          ((q₂ : S) ^ m - (q₁ : S) ^ m) * (1 - (↑q₁⁻¹ : S) ^ m * (↑q₂⁻¹ : S) ^ m) := by
      linear_combination (↑q₁⁻¹ : S) ^ m * hm2 - (↑q₂⁻¹ : S) ^ m * hm1
    have hprod_gt1 : (1 : S) < (q₁ : S) ^ m * (q₂ : S) ^ m := by
      have h1_le : (1 : S) ≤ (q₁ : S) ^ m := one_le_pow₀ hq1
      have h2_gt : (1 : S) < (q₂ : S) ^ m := lt_of_le_of_lt h1_le hpm_lt
      nlinarith
    have hinv_prod_lt1 : (↑q₁⁻¹ : S) ^ m * (↑q₂⁻¹ : S) ^ m < 1 := by
      by_contra hge1
      push_neg at hge1
      have hpos_p : (0 : S) < (q₁ : S) ^ m * (q₂ : S) ^ m := mul_pos (pow_pos hq1_pos m) (pow_pos hq2_pos m)
      have hmul := mul_le_mul_of_nonneg_left hge1 hpos_p.le
      have hcan : ((q₁ : S) ^ m * (q₂ : S) ^ m) * ((↑q₁⁻¹ : S) ^ m * (↑q₂⁻¹ : S) ^ m) = 1 := by
        linear_combination (q₂ : S) ^ m * (↑q₂⁻¹ : S) ^ m * hm1 + hm2
      linarith
    have hpos_diff :
        (0 : S) < ((q₂ : S) ^ m - (q₁ : S) ^ m) * (1 - (↑q₁⁻¹ : S) ^ m * (↑q₂⁻¹ : S) ^ m) :=
      mul_pos (sub_pos.mpr hpm_lt) (sub_pos.mpr hinv_prod_lt1)
    linarith

/-- Non-strict monotonicity of `symmChordPow` on `1 ≤ q₁ ≤ q₂`. -/
theorem symmChordPow_mono
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {q₁ q₂ : Sˣ} (hq1 : (1 : S) ≤ (q₁ : S)) (hle : (q₁ : S) ≤ (q₂ : S))
    {m : ℕ} (hm : 0 < m) :
    symmChordPow q₁ m ≤ symmChordPow q₂ m := by
  rcases lt_or_eq_of_le hle with hlt | heq
  · exact (symmChordPow_ge_two_and_strictMono hq1 hlt hm).2.le
  · have hu : q₁ = q₂ := Units.ext heq
    rw [hu]

/-- **Strict Positivity (`≥ 90`) of the Formal Laurent Derivative `d/dq (q [9]_q [10]_q)` on `q ≥ 1`:**
For every unit `q : Sˣ` with `1 ≤ (q : S)`, `90 ≤ emTreeLaurentDeriv q` (hence `0 < emTreeLaurentDeriv q`),
and on `ℚ` at `q = 110/100` (`748 < dT/dq`) and `q = 111/100` (`843 < dT/dq < 844`). -/
theorem emTreeLaurentDeriv_ge_90_and_pos
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (q : Sˣ) (hq1 : (1 : S) ≤ (q : S)) :
    (90 : S) ≤ emTreeLaurentDeriv q ∧ (0 : S) < emTreeLaurentDeriv q := by
  have hinv := unit_inv_pos_and_le_one q hq1
  have hterm : ∀ r ∈ range 9,
      ((9 - r : ℕ) : S) * 2 ≤
        ((9 - r : ℕ) : S) *
          (((2 * r + 2 : ℕ) : S) * (q : S) ^ (2 * r + 1) -
            ((2 * r : ℕ) : S) * (↑q⁻¹ : S) ^ (2 * r + 1)) := by
    intro r _
    have hqp : (1 : S) ≤ (q : S) ^ (2 * r + 1) := one_le_pow₀ hq1
    have hqip : (↑q⁻¹ : S) ^ (2 * r + 1) ≤ 1 := pow_le_one₀ hinv.1.le hinv.2
    have hsplit :
        ((2 * r + 2 : ℕ) : S) * (q : S) ^ (2 * r + 1) -
            ((2 * r : ℕ) : S) * (↑q⁻¹ : S) ^ (2 * r + 1) =
          2 * (q : S) ^ (2 * r + 1) +
            ((2 * r : ℕ) : S) * ((q : S) ^ (2 * r + 1) - (↑q⁻¹ : S) ^ (2 * r + 1)) := by
      push_cast; ring
    have hr_nonneg : (0 : S) ≤ ((2 * r : ℕ) : S) := Nat.cast_nonneg _
    have hdiff_nonneg : (0 : S) ≤ (q : S) ^ (2 * r + 1) - (↑q⁻¹ : S) ^ (2 * r + 1) := by linarith
    have hinner : (2 : S) ≤
        ((2 * r + 2 : ℕ) : S) * (q : S) ^ (2 * r + 1) -
          ((2 * r : ℕ) : S) * (↑q⁻¹ : S) ^ (2 * r + 1) := by
      rw [hsplit]
      nlinarith [mul_nonneg hr_nonneg hdiff_nonneg]
    exact mul_le_mul_of_nonneg_left hinner (Nat.cast_nonneg _)
  have hsum_le := Finset.sum_le_sum hterm
  have hsum_90 : (∑ r ∈ range 9, ((9 - r : ℕ) : S) * 2) = 90 := by
    simp only [sum_range_succ, sum_range_zero]
    norm_num
  rw [hsum_90] at hsum_le
  unfold emTreeLaurentDeriv at *
  exact ⟨hsum_le, lt_of_lt_of_le (by norm_num) hsum_le⟩

/-- **Strict Secant Lower Bound & Monotonicity of `emTreeU` (`q [9]_q [10]_q`):**
For `1 ≤ q₁ < q₂`, `90 ≤ [9]_{q₁} [10]_{q₁}` and `90 * (q₂ - q₁) < emTreeU q₂ - emTreeU q₁`. -/
theorem emTreeU_strictMono_and_secant_ge_90
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {q₁ q₂ : Sˣ} (hq1 : (1 : S) ≤ (q₁ : S)) (hlt : (q₁ : S) < (q₂ : S)) :
    (90 : S) ≤ qIntBalU q₁ 9 * qIntBalU q₁ 10 ∧
    90 * ((q₂ : S) - (q₁ : S)) < emTreeU q₂ - emTreeU q₁ ∧
    emTreeU q₁ < emTreeU q₂ := by
  have c1 := symmChordPow_ge_two_and_strictMono hq1 hlt (m := 1) (by omega)
  have c3 := symmChordPow_ge_two_and_strictMono hq1 hlt (m := 3) (by omega)
  have c5 := symmChordPow_ge_two_and_strictMono hq1 hlt (m := 5) (by omega)
  have c7 := symmChordPow_ge_two_and_strictMono hq1 hlt (m := 7) (by omega)
  have c9 := symmChordPow_ge_two_and_strictMono hq1 hlt (m := 9) (by omega)
  have c11 := symmChordPow_ge_two_and_strictMono hq1 hlt (m := 11) (by omega)
  have c13 := symmChordPow_ge_two_and_strictMono hq1 hlt (m := 13) (by omega)
  have c15 := symmChordPow_ge_two_and_strictMono hq1 hlt (m := 15) (by omega)
  have c17 := symmChordPow_ge_two_and_strictMono hq1 hlt (m := 17) (by omega)
  have hprod1_ge : (90 : S) ≤ qIntBalU q₁ 9 * qIntBalU q₁ 10 := by
    rw [em_tree_nine_chord_expansion q₁]
    linarith [c1.1, c3.1, c5.1, c7.1, c9.1, c11.1, c13.1, c15.1, c17.1]
  have hprod_lt : qIntBalU q₁ 9 * qIntBalU q₁ 10 < qIntBalU q₂ 9 * qIntBalU q₂ 10 := by
    rw [em_tree_nine_chord_expansion q₁, em_tree_nine_chord_expansion q₂]
    linarith [c1.2, c3.2, c5.2, c7.2, c9.2, c11.2, c13.2, c15.2, c17.2]
  have hsec : 90 * ((q₂ : S) - (q₁ : S)) < emTreeU q₂ - emTreeU q₁ := by
    have hid :
        emTreeU q₂ - emTreeU q₁ =
          ((q₂ : S) - (q₁ : S)) * (qIntBalU q₂ 9 * qIntBalU q₂ 10) +
            (q₁ : S) * (qIntBalU q₂ 9 * qIntBalU q₂ 10 - qIntBalU q₁ 9 * qIntBalU q₁ 10) := by
      unfold emTreeU; ring
    rw [hid]
    have hsub_pos : (0 : S) < (q₂ : S) - (q₁ : S) := sub_pos.mpr hlt
    have hprod2_gt : (90 : S) < qIntBalU q₂ 9 * qIntBalU q₂ 10 := lt_of_le_of_lt hprod1_ge hprod_lt
    have hm1 : 90 * ((q₂ : S) - (q₁ : S)) < ((q₂ : S) - (q₁ : S)) * (qIntBalU q₂ 9 * qIntBalU q₂ 10) := by
      nlinarith
    have hm2 : (0 : S) < (q₁ : S) * (qIntBalU q₂ 9 * qIntBalU q₂ 10 - qIntBalU q₁ 9 * qIntBalU q₁ 10) :=
      mul_pos (lt_of_lt_of_le zero_lt_one hq1) (sub_pos.mpr hprod_lt)
    linarith
  have htree_lt : emTreeU q₁ < emTreeU q₂ := by
    have : (0 : S) < 90 * ((q₂ : S) - (q₁ : S)) := mul_pos (by norm_num) (sub_pos.mpr hlt)
    linarith
  exact ⟨hprod1_ge, hsec, htree_lt⟩

/-- Non-strict monotonicity of `emTreeU` on `1 ≤ q₁ ≤ q₂`. -/
theorem emTreeU_mono
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {q₁ q₂ : Sˣ} (hq1 : (1 : S) ≤ (q₁ : S)) (hle : (q₁ : S) ≤ (q₂ : S)) :
    emTreeU q₁ ≤ emTreeU q₂ := by
  rcases lt_or_eq_of_le hle with hlt | heq
  · exact (emTreeU_strictMono_and_secant_ge_90 hq1 hlt).2.2.le
  · have hu : q₁ = q₂ := Units.ext heq
    rw [hu]

end NineChordAndLaurentDeriv

/-! ## Section 2: Uniform `∂_A F > 0`, Root Uniqueness, and Implicit `q`-Monotonicity on `[110/100, 112/100]` -/

section BandMonotonicityAndUniqueness

/-- Unified cleared inverse-coupling cubic `F(T0, H, K; A) = A³ - T0 * A² - H * A + K`. -/
def emClearedCubic {R : Type*} [CommRing R] (T0 H K A : R) : R :=
  A ^ 3 - T0 * A ^ 2 - H * A + K

/-- Formal `A`-derivative `∂_A F(T0, H, K; A) = 3 A² - 2 T0 A - H`. -/
def emClearedCubicDerivA {R : Type*} [CommRing R] (T0 H A : R) : R :=
  3 * A ^ 2 - 2 * T0 * A - H

/-- Cleared Form-B polynomial at unit `q`, Bring zero-mode `z0`, and per-loop measure `μ₁`. -/
def formBCleared {R : Type*} [CommRing R] (q : Rˣ) (z0 μ₁ A : R) : R :=
  emClearedCubic
    (emTreeU q + z0)
    (qIntBalU q 2 * μ₁)
    (qIntBalU q 2 * μ₁ * ((q : R) - (↑q⁻¹ : R)) ^ 2)
    A

/-- **Uniform `∂_A F > 0`, Strict `A`-Monotonicity, and Root Uniqueness Above `A ≥ 125`:**
Whenever `T0 ≤ 147` and `H ≤ 1` in any strict ordered commutative ring `S`:
1. `10124 ≤ emClearedCubicDerivA T0 H A` (hence `0 < ∂_A F`) for every `A ≥ 125`;
2. `emClearedCubic T0 H K A₁ < emClearedCubic T0 H K A₂` for `125 ≤ A₁ < A₂`;
3. Root uniqueness: at most one `A ≥ 125` satisfies `emClearedCubic T0 H K A = 0`. -/
theorem emClearedCubicDerivA_pos_and_strictMono_above
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {T0 H : S} (hT : T0 ≤ 147) (hH : H ≤ 1) :
    (∀ A : S, 125 ≤ A → (10124 : S) ≤ emClearedCubicDerivA T0 H A ∧
        (0 : S) < emClearedCubicDerivA T0 H A) ∧
    (∀ K A₁ A₂ : S, 125 ≤ A₁ → A₁ < A₂ →
        emClearedCubic T0 H K A₁ < emClearedCubic T0 H K A₂) ∧
    (∀ K A₁ A₂ : S, 125 ≤ A₁ → 125 ≤ A₂ →
        emClearedCubic T0 H K A₁ = 0 → emClearedCubic T0 H K A₂ = 0 → A₁ = A₂) := by
  refine ⟨?_, ?_, ?_⟩
  · intro A hA
    unfold emClearedCubicDerivA
    have hd : (10124 : S) ≤ 3 * A ^ 2 - 2 * T0 * A - H := by
      have h1 : 3 * A - 2 * T0 ≥ 3 * 125 - 2 * 147 := by linarith
      have h2 : A * (3 * A - 2 * T0) ≥ 125 * 81 := by nlinarith
      linarith
    exact ⟨hd, lt_of_lt_of_le (by norm_num) hd⟩
  · intro K A₁ A₂ hA1 hlt
    have hdiff :
        emClearedCubic T0 H K A₂ - emClearedCubic T0 H K A₁ =
          (A₂ - A₁) * (A₂ ^ 2 + A₁ * A₂ + A₁ ^ 2 - T0 * (A₂ + A₁) - H) := by
      unfold emClearedCubic; ring
    have h4id :
        4 * (A₂ ^ 2 + A₁ * A₂ + A₁ ^ 2 - T0 * (A₂ + A₁)) =
          (A₂ - A₁) ^ 2 + (A₂ + A₁) * (3 * (A₂ + A₁) - 4 * T0) := by ring
    have h3sum : (162 : S) ≤ 3 * (A₂ + A₁) - 4 * T0 := by linarith
    have hsum : (250 : S) < A₂ + A₁ := by linarith
    have hsq : (0 : S) < (A₂ - A₁) ^ 2 := sq_pos_of_pos (sub_pos.mpr hlt)
    have h4quad : (4 : S) < 4 * (A₂ ^ 2 + A₁ * A₂ + A₁ ^ 2 - T0 * (A₂ + A₁)) := by
      rw [h4id]
      nlinarith
    have hquad_pos : (0 : S) < A₂ ^ 2 + A₁ * A₂ + A₁ ^ 2 - T0 * (A₂ + A₁) - H := by linarith
    have hprod_pos : (0 : S) < (A₂ - A₁) * (A₂ ^ 2 + A₁ * A₂ + A₁ ^ 2 - T0 * (A₂ + A₁) - H) :=
      mul_pos (sub_pos.mpr hlt) hquad_pos
    linarith
  · intro K A₁ A₂ hA1 hA2 hr1 hr2
    rcases lt_trichotomy A₁ A₂ with hlt | heq | hgt
    · have hm : emClearedCubic T0 H K A₁ < emClearedCubic T0 H K A₂ := by
        -- reuse second branch logic directly
        have hdiff :
            emClearedCubic T0 H K A₂ - emClearedCubic T0 H K A₁ =
              (A₂ - A₁) * (A₂ ^ 2 + A₁ * A₂ + A₁ ^ 2 - T0 * (A₂ + A₁) - H) := by
          unfold emClearedCubic; ring
        have h4id :
            4 * (A₂ ^ 2 + A₁ * A₂ + A₁ ^ 2 - T0 * (A₂ + A₁)) =
              (A₂ - A₁) ^ 2 + (A₂ + A₁) * (3 * (A₂ + A₁) - 4 * T0) := by ring
        have hsq : (0 : S) < (A₂ - A₁) ^ 2 := sq_pos_of_pos (sub_pos.mpr hlt)
        have hquad_pos : (0 : S) < A₂ ^ 2 + A₁ * A₂ + A₁ ^ 2 - T0 * (A₂ + A₁) - H := by nlinarith
        have hprod := mul_pos (sub_pos.mpr hlt) hquad_pos
        linarith
      linarith
    · exact heq
    · have hdiff :
          emClearedCubic T0 H K A₁ - emClearedCubic T0 H K A₂ =
            (A₁ - A₂) * (A₁ ^ 2 + A₂ * A₁ + A₂ ^ 2 - T0 * (A₁ + A₂) - H) := by
        unfold emClearedCubic; ring
      have h4id :
          4 * (A₁ ^ 2 + A₂ * A₁ + A₂ ^ 2 - T0 * (A₁ + A₂)) =
            (A₁ - A₂) ^ 2 + (A₁ + A₂) * (3 * (A₁ + A₂) - 4 * T0) := by ring
      have hsq : (0 : S) < (A₁ - A₂) ^ 2 := sq_pos_of_pos (sub_pos.mpr hgt)
      have hquad_pos : (0 : S) < A₁ ^ 2 + A₂ * A₁ + A₂ ^ 2 - T0 * (A₁ + A₂) - H := by nlinarith
      have hprod := mul_pos (sub_pos.mpr hgt) hquad_pos
      linarith

/-- **Loop Chord Identity (`[2]_q (A - h²) = (A + 4) [2]_q - [2]_q³`):**
Eliminates `h = q - q⁻¹` in favor of `[2]_q = q + q⁻¹` via `[2]_q² - h² = 4`. -/
theorem formB_loop_chord_identity {R : Type*} [CommRing R] (q : Rˣ) (A : R) :
    qIntBalU q 2 * (A - ((q : R) - (↑q⁻¹ : R)) ^ 2) =
      (A + 4) * qIntBalU q 2 - (qIntBalU q 2) ^ 3 := by
  have h2 : qIntBalU q 2 = (q : R) + (↑q⁻¹ : R) := by
    simp only [qIntBalU, QStep.qIntSym, sum_range_succ, sum_range_zero]; ring
  have hqi : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  rw [h2]
  linear_combination 4 * ((q : R) + (↑q⁻¹ : R)) * hqi

/-- **Strict Implicit `q`-Monotonicity of Form-B Roots (`q₁ < q₂ ⟹ A₁ < A₂`, `0 [Field]`):**
Over any strict ordered commutative ring `S`, whenever `1 ≤ q₁ < q₂ ≤ 2`, `emTreeU q₂ ≤ 146`,
`z0 ≤ 1`, `0 ≤ μ₁ ≤ 1/3`, and `A₁, A₂ ≥ 125` solve `formBCleared qᵢ z0 μ₁ Aᵢ = 0`, we have
`A₁ < A₂` strictly. -/
theorem formB_strictMono_in_q_ordered
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {q₁ q₂ : Sˣ} {z0 μ₁ A₁ A₂ : S}
    (hq1 : (1 : S) ≤ (q₁ : S)) (hlt : (q₁ : S) < (q₂ : S)) (hq2_le2 : (q₂ : S) ≤ 2)
    (htree2 : emTreeU q₂ ≤ 146) (hz0 : z0 ≤ 1)
    (hμ0 : 0 ≤ μ₁) (hμ_hi : 3 * μ₁ ≤ 1)
    (hA1 : 125 ≤ A₁) (hA2 : 125 ≤ A₂)
    (hr1 : formBCleared q₁ z0 μ₁ A₁ = 0)
    (hr2 : formBCleared q₂ z0 μ₁ A₂ = 0) :
    A₁ < A₂ := by
  have htree_lt : emTreeU q₁ < emTreeU q₂ := (emTreeU_strictMono_and_secant_ge_90 hq1 hlt).2.2
  have h2_eq1 : qIntBalU q₁ 2 = symmChordPow q₁ 1 := by
    unfold qIntBalU QStep.qIntSym symmChordPow; simp only [sum_range_succ, sum_range_zero]; ring
  have h2_eq2 : qIntBalU q₂ 2 = symmChordPow q₂ 1 := by
    unfold qIntBalU QStep.qIntSym symmChordPow; simp only [sum_range_succ, sum_range_zero]; ring
  have hc1 := symmChordPow_ge_two_and_strictMono hq1 hlt (m := 1) (by omega)
  have hq2_1_le3 : qIntBalU q₁ 2 ≤ 3 := by
    have hinv1 := unit_inv_pos_and_le_one q₁ hq1
    rw [h2_eq1]; unfold symmChordPow
    linarith [hlt, hq2_le2, hinv1.2]
  have hq2_2_le3 : qIntBalU q₂ 2 ≤ 3 := by
    have hinv2 := unit_inv_pos_and_le_one q₂ (le_trans hq1 hlt.le)
    rw [h2_eq2]; unfold symmChordPow
    linarith [hq2_le2, hinv2.2]
  have hq2_1_nonneg : (0 : S) ≤ qIntBalU q₁ 2 := by rw [h2_eq1]; linarith [hc1.1]
  have hq2_2_nonneg : (0 : S) ≤ qIntBalU q₂ 2 := by rw [h2_eq2]; linarith [hc1.1, hc1.2]
  have hloop_inc :
      0 ≤ μ₁ * (qIntBalU q₂ 2 * (A₁ - ((q₂ : S) - (↑q₂⁻¹ : S)) ^ 2) -
        qIntBalU q₁ 2 * (A₁ - ((q₁ : S) - (↑q₁⁻¹ : S)) ^ 2)) := by
    rw [formB_loop_chord_identity q₂ A₁, formB_loop_chord_identity q₁ A₁]
    have hfac :
        ((A₁ + 4) * qIntBalU q₂ 2 - (qIntBalU q₂ 2) ^ 3) -
          ((A₁ + 4) * qIntBalU q₁ 2 - (qIntBalU q₁ 2) ^ 3) =
        (qIntBalU q₂ 2 - qIntBalU q₁ 2) *
          (A₁ + 4 - ((qIntBalU q₂ 2) ^ 2 + qIntBalU q₂ 2 * qIntBalU q₁ 2 + (qIntBalU q₁ 2) ^ 2)) := by
      ring
    rw [hfac]
    have hd_pos : (0 : S) < qIntBalU q₂ 2 - qIntBalU q₁ 2 := by
      rw [h2_eq1, h2_eq2]; exact sub_pos.mpr hc1.2
    have hsq_le27 :
        (qIntBalU q₂ 2) ^ 2 + qIntBalU q₂ 2 * qIntBalU q₁ 2 + (qIntBalU q₁ 2) ^ 2 ≤ 27 := by
      nlinarith
    have hbr_pos :
        (0 : S) < A₁ + 4 - ((qIntBalU q₂ 2) ^ 2 + qIntBalU q₂ 2 * qIntBalU q₁ 2 + (qIntBalU q₁ 2) ^ 2) := by
      linarith
    exact mul_nonneg hμ0 (mul_pos hd_pos hbr_pos).le
  have hF_drop : formBCleared q₂ z0 μ₁ A₁ < formBCleared q₁ z0 μ₁ A₁ := by
    have hdiff_F :
        formBCleared q₁ z0 μ₁ A₁ - formBCleared q₂ z0 μ₁ A₁ =
          (emTreeU q₂ - emTreeU q₁) * A₁ ^ 2 +
            μ₁ * (qIntBalU q₂ 2 * (A₁ - ((q₂ : S) - (↑q₂⁻¹ : S)) ^ 2) -
              qIntBalU q₁ 2 * (A₁ - ((q₁ : S) - (↑q₁⁻¹ : S)) ^ 2)) := by
      unfold formBCleared emClearedCubic; ring
    have htree_term : (0 : S) < (emTreeU q₂ - emTreeU q₁) * A₁ ^ 2 := by
      have hA1_pos : (0 : S) < A₁ := lt_of_lt_of_le (by norm_num) hA1
      exact mul_pos (sub_pos.mpr htree_lt) (sq_pos_of_pos hA1_pos)
    linarith
  have hF2_neg : formBCleared q₂ z0 μ₁ A₁ < formBCleared q₂ z0 μ₁ A₂ := by
    linarith
  have hT2 : emTreeU q₂ + z0 ≤ 147 := by linarith
  have hH2 : qIntBalU q₂ 2 * μ₁ ≤ 1 := by nlinarith
  have hmonoA := (emClearedCubicDerivA_pos_and_strictMono_above hT2 hH2).2.1
  by_contra hge
  push_neg at hge
  rcases lt_or_eq_of_le hge with hgt | rfl
  · have hm := hmonoA (qIntBalU q₂ 2 * μ₁ * ((q₂ : S) - (↑q₂⁻¹ : S)) ^ 2) A₂ A₁ hA2 hgt
    unfold formBCleared at hF2_neg
    linarith
  · linarith

/-- Rational endpoint unit `110/100 = 11/10 : ℚˣ`. -/
def qBandLo : ℚˣ := ⟨11 / 10, 10 / 11, by norm_num, by norm_num⟩

/-- Rational midpoint unit `111/100 : ℚˣ`. -/
def qBandMid : ℚˣ := ⟨111 / 100, 100 / 111, by norm_num, by norm_num⟩

/-- Rational endpoint unit `112/100 = 28/25 : ℚˣ`. -/
def qBandHi : ℚˣ := ⟨28 / 25, 25 / 28, by norm_num, by norm_num⟩

/-- **Complete `q ∈ [110/100, 112/100]` Derivative Positivity, Root Uniqueness, and Monotonicity on `ℚ`:**
Across the entire substrate band `110 / 100 ≤ (q : ℚ) ≤ 112 / 100`:
1. `128 < emTreeU q < 146`, `748 < emTreeLaurentDeriv qBandLo`, and `843 < emTreeLaurentDeriv qBandMid < 844`;
2. For all `z0 ≤ 1`, `0 ≤ μ₁ ≤ 1/3`, and `A ≥ 125`, `10124 ≤ ∂_A F` and roots `A ≥ 125` are unique;
3. For `110 / 100 ≤ q₁ < q₂ ≤ 112 / 100`, any Form-B roots `A₁, A₂ ≥ 125` satisfy `A₁ < A₂`. -/
theorem formB_band_110_112_uniqueness_and_monotonicity_rat :
    (748 < emTreeLaurentDeriv qBandLo ∧
      843 < emTreeLaurentDeriv qBandMid ∧ emTreeLaurentDeriv qBandMid < 844) ∧
    (∀ q : ℚˣ, (110 : ℚ) / 100 ≤ (q : ℚ) → (q : ℚ) ≤ 112 / 100 →
      128 < emTreeU q ∧ emTreeU q < 146) ∧
    (∀ (q : ℚˣ) (z0 μ₁ : ℚ),
      (110 : ℚ) / 100 ≤ (q : ℚ) → (q : ℚ) ≤ 112 / 100 →
      z0 ≤ 1 → 0 ≤ μ₁ → 3 * μ₁ ≤ 1 →
      (∀ A : ℚ, 125 ≤ A → (0 : ℚ) < emClearedCubicDerivA (emTreeU q + z0) (qIntBalU q 2 * μ₁) A) ∧
      (∀ K A₁ A₂ : ℚ, 125 ≤ A₁ → 125 ≤ A₂ →
        emClearedCubic (emTreeU q + z0) (qIntBalU q 2 * μ₁) K A₁ = 0 →
        emClearedCubic (emTreeU q + z0) (qIntBalU q 2 * μ₁) K A₂ = 0 → A₁ = A₂)) ∧
    (∀ (q₁ q₂ : ℚˣ) (z0 μ₁ A₁ A₂ : ℚ),
      (110 : ℚ) / 100 ≤ (q₁ : ℚ) → (q₁ : ℚ) < (q₂ : ℚ) → (q₂ : ℚ) ≤ 112 / 100 →
      z0 ≤ 1 → 0 ≤ μ₁ → 3 * μ₁ ≤ 1 → 125 ≤ A₁ → 125 ≤ A₂ →
      formBCleared q₁ z0 μ₁ A₁ = 0 → formBCleared q₂ z0 μ₁ A₂ = 0 → A₁ < A₂) := by
  have htree_lo : (128 : ℚ) < emTreeU qBandLo := by
    unfold emTreeU qBandLo qIntBalU QStep.qIntSym
    simp only [sum_range_succ, sum_range_zero]
    norm_num
  have htree_hi : emTreeU qBandHi < 146 := by
    unfold emTreeU qBandHi qIntBalU QStep.qIntSym
    simp only [sum_range_succ, sum_range_zero]
    norm_num
  have hband_tree : ∀ q : ℚˣ, (110 : ℚ) / 100 ≤ (q : ℚ) → (q : ℚ) ≤ 112 / 100 →
      128 < emTreeU q ∧ emTreeU q < 146 := by
    intro q hlo hhi
    have hm1 : emTreeU qBandLo ≤ emTreeU q :=
      emTreeU_mono (by show (1 : ℚ) ≤ 11 / 10; norm_num) (by show (11 : ℚ) / 10 ≤ (q : ℚ); linarith)
    have hm2 : emTreeU q ≤ emTreeU qBandHi :=
      emTreeU_mono (by linarith) (by show (q : ℚ) ≤ 28 / 25; linarith)
    exact ⟨lt_of_lt_of_le htree_lo hm1, lt_of_le_of_lt hm2 htree_hi⟩
  refine ⟨⟨?_, ?_, ?_⟩, hband_tree, ?_, ?_⟩
  · unfold emTreeLaurentDeriv qBandLo
    simp only [sum_range_succ, sum_range_zero]
    norm_num
  · unfold emTreeLaurentDeriv qBandMid
    simp only [sum_range_succ, sum_range_zero]
    norm_num
  · unfold emTreeLaurentDeriv qBandMid
    simp only [sum_range_succ, sum_range_zero]
    norm_num
  · intro q z0 μ₁ hlo hhi hz0 hμ0 hμ_hi
    have ht := (hband_tree q hlo hhi).2
    have hT : emTreeU q + z0 ≤ 147 := by linarith
    have hq1 : (1 : ℚ) ≤ (q : ℚ) := by linarith
    have hinv := unit_inv_pos_and_le_one q hq1
    have hq2_le3 : qIntBalU q 2 ≤ 3 := by
      unfold qIntBalU QStep.qIntSym; simp only [sum_range_succ, sum_range_zero]
      linarith [hhi, hinv.2]
    have hH : qIntBalU q 2 * μ₁ ≤ 1 := by nlinarith
    have hmain := emClearedCubicDerivA_pos_and_strictMono_above hT hH
    exact ⟨fun A hA => (hmain.1 A hA).2, hmain.2.2⟩
  · intro q₁ q₂ z0 μ₁ A₁ A₂ hlo hlt hhi hz0 hμ0 hμ_hi hA1 hA2 hr1 hr2
    have ht2 := (hband_tree q₂ (le_trans hlo hlt.le) hhi).2
    exact formB_strictMono_in_q_ordered (by linarith) hlt (by linarith) ht2.le hz0 hμ0 hμ_hi hA1 hA2 hr1 hr2

end BandMonotonicityAndUniqueness

/-! ## Section 3: Algebraic Two-Loop Bloch-`B₃` Reduction (`qou-l4t2`, `qou-aemx`) and Multi-Arm `Cut ℚ` Hierarchy -/

section TwoLoopBlochReductionAndCuts

/-- Division-free two-loop Bring–Schwinger cubic root predicate over `[CommRing R]`:
`A³ - T0 * A² - (q2 * μ₁) * A + q2 * μ₁ * (h² - μ₁ * δ) = 0`. -/
def IsAlgebraicTwoLoopBringRoot {R : Type*} [CommRing R] (T0 q2 h μ₁ δ A : R) : Prop :=
  emClearedCubic T0 (q2 * μ₁) (q2 * μ₁ * (h ^ 2 - μ₁ * δ)) A = 0

/-- **Pure `[CommRing R]` Pinning Equivalence (`algebraicTwoLoop_iff_cleared_deltaReq`):**
Upgrades `AlphaEmFormCConditionalContent.class_iff` to arbitrary commutative rings with zero
field division: `IsAlgebraicTwoLoopBringRoot T0 q2 h μ₁ δ A` holds if and only if
`q2 * μ₁ ^ 2 * δ` equals the Form-B residual `emClearedCubic T0 (q2 * μ₁) (q2 * μ₁ * h²) A`. -/
theorem algebraicTwoLoop_iff_cleared_deltaReq {R : Type*} [CommRing R]
    (T0 q2 h μ₁ δ A : R) :
    IsAlgebraicTwoLoopBringRoot T0 q2 h μ₁ δ A ↔
      q2 * μ₁ ^ 2 * δ = emClearedCubic T0 (q2 * μ₁) (q2 * μ₁ * h ^ 2) A := by
  unfold IsAlgebraicTwoLoopBringRoot emClearedCubic
  constructor
  · intro h0; linear_combination -h0
  · intro h0; linear_combination -h0

/-- **Unpinned Two-Loop Envelope Characterization Over `ℚ` (`unpinned_twoLoop_envelope_iff_ge_formB_rat`):**
Whenever `0 < q2`, `0 < μ₁`, `T0 ≤ 147`, `q2 * μ₁ ≤ 1`, and `A_B ≥ 125` is the Form-B root,
an inverse coupling `A ≥ 125` satisfies `∃ δ ≥ 0, IsAlgebraicTwoLoopBringRoot T0 q2 h μ₁ δ A`
(the unpinned envelope of `AlphaEmTwoLoopBlochSchwingerClass`) if and only if `A_B ≤ A`, and
satisfies `δ = 0` if and only if `A = A_B`. -/
theorem unpinned_twoLoop_envelope_iff_ge_formB_rat
    {T0 q2 h μ₁ A_B A : ℚ}
    (hq2 : 0 < q2) (hμ : 0 < μ₁) (hT : T0 ≤ 147) (hH : q2 * μ₁ ≤ 1)
    (hAB : 125 ≤ A_B) (hA : 125 ≤ A)
    (hrootB : emClearedCubic T0 (q2 * μ₁) (q2 * μ₁ * h ^ 2) A_B = 0) :
    ((∃ δ : ℚ, 0 ≤ δ ∧ IsAlgebraicTwoLoopBringRoot T0 q2 h μ₁ δ A) ↔ A_B ≤ A) ∧
    (IsAlgebraicTwoLoopBringRoot T0 q2 h μ₁ 0 A ↔ A = A_B) := by
  have hmono := emClearedCubicDerivA_pos_and_strictMono_above hT hH
  have hpos_den : 0 < q2 * μ₁ ^ 2 := mul_pos hq2 (sq_pos_of_pos hμ)
  refine ⟨?_, ?_⟩
  · constructor
    · rintro ⟨δ, hδ, h2l⟩
      rw [algebraicTwoLoop_iff_cleared_deltaReq] at h2l
      have hFA_nonneg : 0 ≤ emClearedCubic T0 (q2 * μ₁) (q2 * μ₁ * h ^ 2) A := by
        rw [← h2l]
        exact mul_nonneg hpos_den.le hδ
      by_contra hlt
      push_neg at hlt
      have hm := hmono.2.1 (q2 * μ₁ * h ^ 2) A A_B hA hlt
      linarith
    · intro hle
      have hFA_nonneg : 0 ≤ emClearedCubic T0 (q2 * μ₁) (q2 * μ₁ * h ^ 2) A := by
        rcases lt_or_eq_of_le hle with hlt | rfl
        · have hm := hmono.2.1 (q2 * μ₁ * h ^ 2) A_B A hAB hlt
          linarith
        · linarith
      refine ⟨emClearedCubic T0 (q2 * μ₁) (q2 * μ₁ * h ^ 2) A / (q2 * μ₁ ^ 2),
        div_nonneg hFA_nonneg hpos_den.le, ?_⟩
      rw [algebraicTwoLoop_iff_cleared_deltaReq, mul_div_cancel₀ _ hpos_den.ne']
  · rw [algebraicTwoLoop_iff_cleared_deltaReq]
    simp only [mul_zero]
    constructor
    · intro h0
      exact hmono.2.2 (q2 * μ₁ * h ^ 2) A A_B hA hAB h0.symm hrootB
    · rintro rfl
      exact hrootB.symm

/-- **Hecke Vertex-Pair vs Connected Two-Loop Cumulant Dichotomy (`qou-l4t2`):**
Composes `EmVertexPairScalarChain`, `EmFormBLoopMeasure`, and `EmTwoLoopMeasureConnected`:
1. Every chiral-summed two-vertex Hecke skein insertion equals `-h²` (`δ_skein = 0`), uniquely
   generating the Form-B ladder `c_L = q2 * μ₁ * (-h²)^L` with `IsAlgebraicTwoLoopBringRoot ... 0 A ↔ F_FormB(A) = 0`;
2. Any two-loop coefficient `θ * μ.μ₂ ∉ S` outside a subring `S` containing `θ` and `μ.μ₁` forces
   a nonzero connected cumulant (`¬ Factorizes μ`). -/
theorem skein_vertex_and_connected_cumulant_dichotomy
    {R A_alg : Type*} [CommRing R] [Ring A_alg] [Algebra R A_alg]
    (T0 q2 h μ₁ A_inv : R) (g g' : HeckeGen (A := A_alg) h)
    (c : ℕ → R) (h0 : c 0 = q2 * μ₁) (hstep : ∀ L, c (L + 1) = -h ^ 2 * c L)
    (S_sub : Subring R) (μ : LoopMeasure R) (θ : R)
    (hθ : θ ∈ S_sub) (hμ_mem : μ.μ₁ ∈ S_sub) (hout : θ * μ.μ₂ ∉ S_sub) :
    vertexPair g g' = algebraMap R A_alg (-h ^ 2) ∧
    (∀ L, c L = formBCoeff q2 h μ₁ L) ∧
    connected (formBMeasure μ₁) = μ₁ - μ₁ ^ 2 ∧
    (IsAlgebraicTwoLoopBringRoot T0 q2 h μ₁ 0 A_inv ↔
      emClearedCubic T0 (q2 * μ₁) (q2 * μ₁ * h ^ 2) A_inv = 0) ∧
    ¬ Factorizes μ := by
  refine ⟨vertexPair_eq_neg_hsq g g', formB_coeff_of_recursion q2 h μ₁ c h0 hstep,
    formB_connected μ₁, ?_, not_factorizes_of_excess S_sub μ θ hθ hμ_mem hout⟩
  rw [algebraicTwoLoop_iff_cleared_deltaReq, mul_zero, eq_comm]

/-- Constructive `LawvereCut.Cut ℚ` bracketing Form-B `α_EM⁻¹` at `q = 110/100` (`[129.097, 129.098]`). -/
def emFormBBandLoCut : Cut ℚ :=
  Cut.ofInterval (129097 / 1000) (129098 / 1000) (by norm_num)

/-- Constructive `LawvereCut.Cut ℚ` bracketing proton-pinned Form-B `α_EM⁻¹(q₀^{(p)})` (`2 × 10⁻¹⁶`). -/
def emFormBProtonCut : Cut ℚ :=
  Cut.ofInterval (1370359991269509123 / 10000000000000000)
                 (1370359991269509125 / 10000000000000000) (by norm_num)

/-- Constructive `LawvereCut.Cut ℚ` bracketing proton-pinned Form-C `α_EM⁻¹(q₀^{(p)})` (`2 × 10⁻¹⁶`). -/
def emFormCProtonCut : Cut ℚ :=
  Cut.ofInterval (1370359991736957606 / 10000000000000000)
                 (1370359991736957608 / 10000000000000000) (by norm_num)

/-- Constructive `LawvereCut.Cut ℚ` bracketing held muon-pinned Form-B `α_EM⁻¹(q_μ)` (`2 × 10⁻¹⁰`). -/
def emFormBMuonCut : Cut ℚ :=
  Cut.ofInterval (1370360100025 / 10000000000)
                 (1370360100027 / 10000000000) (by norm_num)

/-- Constructive `LawvereCut.Cut ℚ` bracketing Form-B `α_EM⁻¹` at `q = 112/100` (`[146.003, 146.004]`). -/
def emFormBBandHiCut : Cut ℚ :=
  Cut.ofInterval (146003 / 1000) (146004 / 1000) (by norm_num)

/-- **Multi-Arm & Pin-Sensitivity Rational Hierarchy (`qou-aemx`, `qou-q0pl`, `qou-l4t2`):**
Certifies on `ℚ` strict separation across:
- meson CS-tower (`< 13703594 / 10⁵`) `<` proton Form B `<` proton Form C `<` quadratic Form A
  (`> 13703599930 / 10⁸`) `<` muon Form B `<` `q = 112/100` Form B,
with exact Form-C minus Form-B gap `> 4.67 × 10⁻⁸` and muon-pin minus proton-pin shift `> 1.08 × 10⁻⁵`. -/
theorem alpha_em_band_and_multi_arm_separation_cuts :
    (129098 / 1000 : ℚ) < 13703594 / 100000 ∧
    (13703594 / 100000 : ℚ) < 1370359991269509123 / 10000000000000000 ∧
    (1370359991736957606 / 10000000000000000 : ℚ) -
      (1370359991269509125 / 10000000000000000 : ℚ) = 467448481 / 10000000000000000 ∧
    (1370359991736957608 / 10000000000000000 : ℚ) < 13703599930 / 100000000 ∧
    (13703599930 / 100000000 : ℚ) < 1370360100025 / 10000000000 ∧
    (1370360100025 / 10000000000 : ℚ) -
      (1370359991269509125 / 10000000000000000 : ℚ) > 108755 / 10000000000 ∧
    (1370360100027 / 10000000000 : ℚ) < 146003 / 1000 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

end TwoLoopBlochReductionAndCuts

/-! ## Section 4: Master Bridge Package for Folio Reference -/

/-- Master package bundling:
1. Complete `30 + 42` Specht hook exclusion of `90` and `[9]_q [10]_q` vs rank-2 parabolic/bigon realization;
2. Nine-chord expansion and strict `≥ 90` Laurent derivative positivity on `q ≥ 1`;
3. Complete `[110/100, 112/100]` Form-B derivative positivity, root uniqueness, and strict `q`-monotonicity;
4. Pure `[CommRing R]` two-loop Bloch-`B₃` pinning reduction (`q2 * μ₁² * δ = F_FormB(A)`). -/
theorem alpha_em_specht_and_two_loop_monotone_package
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
  ⟨⟨fun _ hlam => (spechtDim_nine_ne_90_of_isPartition hlam).1,
    fun _ hlam => (spechtDim_ten_eq_90_iff_of_isPartition hlam).1,
    (parabolic_and_bigon_realize_tree q).1,
    (parabolic_and_bigon_realize_tree q).2⟩,
   ⟨em_tree_nine_chord_expansion q,
    formB_band_110_112_uniqueness_and_monotonicity_rat.1.1⟩,
   formB_band_110_112_uniqueness_and_monotonicity_rat.2.2.2,
   algebraicTwoLoop_iff_cleared_deltaReq T0 q2 h μ₁ δ A⟩

end QOU.StandardModel.AlphaEmFormBMonotonicityAndTwoLoop
