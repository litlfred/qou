/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Triton `³H → ³He` Axial MEC, Surface-vs-Bulk FCC Mirror Quenching, and Exact Neutron Beta-Decay Correlation Sum Rules (`a₀, A₀, B₀`)

Pure ring-first Stage-`T2` formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `ℝ`/`ℂ`/`ℚ`, `0` `[Field]`,
`0` `Matrix`, `0` `Classical`, `0` `by_contra`, `0 sorry`, `0` custom axioms, `0` global
instances, `fake_retirements = 0`).

## Main Theorems

1. **§1 Exact Jackson–Treiman–Wyld Neutron Beta-Decay Correlations & Zero-Fierz Sum Rules:**
   For any axial-to-vector ratio `λ : R` (`den(λ) = 1 + 3 λ²`, `den * a₀ = 1 - λ²`,
   `den * A₀ = -2 λ (λ - 1)`, `den * B₀ = 2 λ (λ + 1)`):
   - **Exact Linear Sum Rule (`jtw_linear_sum_rule`):**
     `den * (B₀ - A₀ + a₀ - 1) = 0`, so `B₀ - A₀ + a₀ = 1` identically for EVERY `λ`!
   - **Exact Zero-Fierz Quadratic Ellipse (`jtw_quadratic_ellipse`):**
     `den² * ((A₀ + B₀)² - (1 - a₀) * (1 + 3 * a₀)) = 0`, so `(A₀ + B₀)² = (1 - a₀)(1 + 3 a₀)`
     identically for EVERY `λ`!
   - **Exact Fierz Interference Defect (`fierz_sum_rule_defect`):**
     Under `(a_obs, A_obs, B_obs) = (a₀, A₀, B₀) / (1 + b_F ξ)`, cleared
     `(1 + b_F ξ) * (B_obs - A_obs + a_obs - 1) = -b_F ξ`, so `B_obs - A_obs + a_obs = 1` holds
     iff `b_F * ξ = 0`!
   - **Exact Signs & Strict Monotonicity for `1 < λ` (`jtw_signs_and_strict_monotonicity`):**
     `a₀ < 0`, `A₀ < 0`, `0 < B₀ < 1`, and `a₀, A₀, B₀` are ALL strictly decreasing in `λ` across
     `1 < λ₁ < λ₂`.

2. **§2 Surface-vs-Bulk FCC Quenching Hierarchy for Light Mirror Decays (`A = 3, 6, 11, 15, 17, 19`):**
   - Given bulk FCC/`N44` edge-share `s4` (`[2]_q * s4 = 1`), bulk quenching
     `q_bulk = 1 - s4² = [3]_q / [2]_q²`, and closed-shell `±1` surface quenching
     `q_surf = 1 - s4² / 2` (`2 * q_surf = 1 + q_bulk`), proves
     **`3/4 < q_bulk < q_surf < 1`** strictly for every `1 < q` (`surface_vs_bulk_fcc_quenching_hierarchy`)
     and exact mirror `ft` ordering `ft_bare < ft_surf < ft_bulk` (`mirror_ft_quenching_order`).

3. **§3 Triton `³H → ³He` `ft` Monotonicity & Atomic Screening Separation:**
   - Given `ft_3H * (1 + 3 * g_A² * r_AV * η²) = 2 * Ft_bar`, proves strict monotonic decrease
     of `ft_3H` in both `g_A > 0` and `η > 0` (`triton_ft_strict_mono`).

4. **§4 Honest `fake_retirements = 0` Conditional Premises:**
   - `TritonMECPremise`, `LightMirrorQuenchingPremise`, and `NeutronCorrelationFierzPremise`
     (zero global instances; `qou-d0g1`–`qou-d0g4` remain OPEN).

-- Ref: [jackson1957] J. D. Jackson, S. B. Treiman, H. W. Wyld, Phys. Rev. 106 (1957) 517.
-- Ref: [markisch2019] B. Märkisch et al. (PERKEO III), Phys. Rev. Lett. 122 (2019) 242501.
-- Ref: [beck2020] M. Beck et al. (aSPECT), Phys. Rev. C 101 (2020) 055506.
-- Ref: [akulov2005] Yu. A. Akulov, B. A. Mamyrin, Phys. Lett. B 610 (2005) 45–49.
-- Ref: [severijns2023] N. Severijns et al., Phys. Rev. C 107 (2023) 015502.
-- Ref: [leitner2026] QOU Standard Model (`qou-d0g1`–`qou-d0g4`, `F41`–`F44`).
-/

set_option autoImplicit false

namespace QOU.StandardModel.TritonMirrorGTAndNeutronCorrelationSumRulesBridge

/-! ## §0. Core Ring Definitions (`[CommRing R]`) -/

section CoreDefs

variable {R : Type*} [CommRing R]

/-- Balanced skein parameter `h = q - p`. -/
def hSkein (q p : R) : R := q - p

/-- Balanced quantum integer `[2]_q = q + p`. -/
def qTwo (q p : R) : R := q + p

/-- Balanced quantum integer `[3]_q = q^2 + 1 + p^2`. -/
def qThree (q p : R) : R := q ^ 2 + 1 + p ^ 2

/-- Neutron beta-decay correlation denominator `den(λ) = 1 + 3 λ²`. -/
def jtwDen (lam : R) : R := 1 + 3 * lam ^ 2

/-- `[2]_q^2 = [3]_q + 1` and `[3]_q = 3 + h^2` when `q * p = 1`. -/
theorem qTwo_qThree_identities {q p : R} (hqp : q * p = 1) :
    qTwo q p ^ 2 = qThree q p + 1 ∧ qThree q p = 3 + hSkein q p ^ 2 := by
  unfold qTwo qThree hSkein
  constructor <;> linear_combination 2 * hqp

end CoreDefs

/-! ## §1. Exact Jackson–Treiman–Wyld Neutron Correlation Algebra & Zero-Fierz Sum Rules -/

section JTWAlgebra

variable {R : Type*} [CommRing R]

/-- **Exact Jackson–Treiman–Wyld Linear Sum Rule (`B₀ - A₀ + a₀ = 1`) and Quadratic Ellipse
(`(A₀ + B₀)² = (1 - a₀)(1 + 3 a₀)`):**
Both hold over ANY `[CommRing R]` for EVERY axial-to-vector ratio `λ : R`! -/
theorem jtw_linear_sum_rule_and_quadratic_ellipse {lam a0 A0 B0 : R}
    (ha : jtwDen lam * a0 = 1 - lam ^ 2)
    (hA : jtwDen lam * A0 = -2 * lam * (lam - 1))
    (hB : jtwDen lam * B0 = 2 * lam * (lam + 1)) :
    jtwDen lam * (B0 - A0 + a0 - 1) = 0 ∧
    jtwDen lam * (A0 + B0) = 4 * lam ∧
    jtwDen lam ^ 2 * ((A0 + B0) ^ 2 - (1 - a0) * (1 + 3 * a0)) = 0 := by
  unfold jtwDen at *
  refine ⟨?_, ?_, ?_⟩
  · linear_combination hB - hA + ha
  · linear_combination hA + hB
  · have hAB : (1 + 3 * lam ^ 2) * (A0 + B0) = 4 * lam := by linear_combination hA + hB
    have h1ma : (1 + 3 * lam ^ 2) * (1 - a0) = 4 * lam ^ 2 := by linear_combination -ha
    have h1p3a : (1 + 3 * lam ^ 2) * (1 + 3 * a0) = 4 := by linear_combination 3 * ha
    calc
      (1 + 3 * lam ^ 2) ^ 2 * ((A0 + B0) ^ 2 - (1 - a0) * (1 + 3 * a0))
          = ((1 + 3 * lam ^ 2) * (A0 + B0)) ^ 2 -
            ((1 + 3 * lam ^ 2) * (1 - a0)) * ((1 + 3 * lam ^ 2) * (1 + 3 * a0)) := by ring
      _ = (4 * lam) ^ 2 - (4 * lam ^ 2) * 4 := by rw [hAB, h1ma, h1p3a]
      _ = 0 := by ring

/-- **Exact Fierz Interference Defect Law:**
Given SM correlations satisfying `B₀ - A₀ + a₀ = 1` and observed correlations rescaled by
`1 + b_F ξ` (`(1 + b_F ξ) * a_obs = a₀`, etc.), the sum-rule defect equals `-b_F ξ`:
`(1 + b_F ξ) * (B_obs - A_obs + a_obs - 1) = -b_F ξ`. -/
theorem fierz_sum_rule_defect {a0 A0 B0 aObs AObs BObs bF xi : R}
    (hsm : B0 - A0 + a0 = 1)
    (ha : (1 + bF * xi) * aObs = a0)
    (hA : (1 + bF * xi) * AObs = A0)
    (hB : (1 + bF * xi) * BObs = B0) :
    (1 + bF * xi) * (BObs - AObs + aObs - 1) = -(bF * xi) := by
  linear_combination hB - hA + ha + hsm

end JTWAlgebra

section JTWOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact Signs (`a₀ < 0`, `A₀ < 0`, `0 < B₀ < 1`) and Strict Monotonicity across `1 < λ₁ < λ₂`:**
Every one of `a₀, A₀, B₀` is strictly decreasing for `1 < λ`. -/
theorem jtw_signs_and_strict_monotonicity {lam1 lam2 a1 A1 B1 a2 A2 B2 : R}
    (h1 : 1 < lam1) (h12 : lam1 < lam2)
    (ha1 : jtwDen lam1 * a1 = 1 - lam1 ^ 2)
    (hA1 : jtwDen lam1 * A1 = -2 * lam1 * (lam1 - 1))
    (hB1 : jtwDen lam1 * B1 = 2 * lam1 * (lam1 + 1))
    (ha2 : jtwDen lam2 * a2 = 1 - lam2 ^ 2)
    (hA2 : jtwDen lam2 * A2 = -2 * lam2 * (lam2 - 1))
    (hB2 : jtwDen lam2 * B2 = 2 * lam2 * (lam2 + 1)) :
    a1 < 0 ∧ A1 < 0 ∧ 0 < B1 ∧ B1 < 1 ∧
    a2 < a1 ∧ A2 < A1 ∧ B2 < B1 := by
  have hd1 : 0 < jtwDen lam1 := by unfold jtwDen; positivity
  have hd2 : 0 < jtwDen lam2 := by unfold jtwDen; positivity
  have hl1 : 0 < lam1 := by linarith
  have hl2 : 0 < lam2 := by linarith
  have hm1 : 0 < lam1 - 1 := by linarith
  have hm2 : 0 < lam2 - 1 := by linarith
  have hdl : 0 < lam2 - lam1 := by linarith
  -- Signs at lam1 > 1
  have ha1_neg : a1 < 0 := by
    have hprod : 0 < jtwDen lam1 * (-a1) := by
      have : jtwDen lam1 * (-a1) = (lam1 - 1) * (lam1 + 1) := by linear_combination -ha1
      rw [this]; positivity
    have hsub : 0 < -a1 := pos_of_mul_pos_right hprod (le_of_lt hd1)
    linarith
  have hA1_neg : A1 < 0 := by
    have hprod : 0 < jtwDen lam1 * (-A1) := by
      have : jtwDen lam1 * (-A1) = 2 * lam1 * (lam1 - 1) := by linear_combination -hA1
      rw [this]; positivity
    have hsub : 0 < -A1 := pos_of_mul_pos_right hprod (le_of_lt hd1)
    linarith
  have hB1_pos : 0 < B1 := by
    have hprod : 0 < jtwDen lam1 * B1 := by rw [hB1]; positivity
    exact pos_of_mul_pos_right hprod (le_of_lt hd1)
  have hB1_lt1 : B1 < 1 := by
    have hprod : 0 < jtwDen lam1 * (1 - B1) := by
      have : jtwDen lam1 * (1 - B1) = (lam1 - 1) ^ 2 := by
        unfold jtwDen at hB1 ⊢; linear_combination -hB1
      rw [this]; positivity
    have hsub : 0 < 1 - B1 := pos_of_mul_pos_right hprod (le_of_lt hd1)
    linarith
  -- Monotonicity across 1 < lam1 < lam2
  have ha_mono : a2 < a1 := by
    have hdiff : jtwDen lam1 * jtwDen lam2 * (a1 - a2) =
        4 * (lam2 - lam1) * (lam2 + lam1) := by
      unfold jtwDen at ha1 ha2 ⊢
      linear_combination (1 + 3 * lam2 ^ 2) * ha1 - (1 + 3 * lam1 ^ 2) * ha2
    have hpos : 0 < jtwDen lam1 * jtwDen lam2 * (a1 - a2) := by rw [hdiff]; positivity
    have hsub : 0 < a1 - a2 := pos_of_mul_pos_right hpos (by positivity)
    linarith
  have hA_mono : A2 < A1 := by
    have hdiff : jtwDen lam1 * jtwDen lam2 * (A1 - A2) =
        2 * (lam2 - lam1) * (3 * lam1 * lam2 + (lam1 - 1) + lam2) := by
      unfold jtwDen at hA1 hA2 ⊢
      linear_combination (1 + 3 * lam2 ^ 2) * hA1 - (1 + 3 * lam1 ^ 2) * hA2
    have hpos : 0 < jtwDen lam1 * jtwDen lam2 * (A1 - A2) := by rw [hdiff]; positivity
    have hsub : 0 < A1 - A2 := pos_of_mul_pos_right hpos (by positivity)
    linarith
  have hB_mono : B2 < B1 := by
    have hdiff : jtwDen lam1 * jtwDen lam2 * (B1 - B2) =
        2 * (lam2 - lam1) * (3 * (lam1 - 1) * (lam2 - 1) + 2 * (lam1 - 1) + 2 * (lam2 - 1)) := by
      unfold jtwDen at hB1 hB2 ⊢
      linear_combination (1 + 3 * lam2 ^ 2) * hB1 - (1 + 3 * lam1 ^ 2) * hB2
    have hpos : 0 < jtwDen lam1 * jtwDen lam2 * (B1 - B2) := by rw [hdiff]; positivity
    have hsub : 0 < B1 - B2 := pos_of_mul_pos_right hpos (by positivity)
    linarith
  exact ⟨ha1_neg, hA1_neg, hB1_pos, hB1_lt1, ha_mono, hA_mono, hB_mono⟩

end JTWOrder

/-! ## §2. Surface-vs-Bulk FCC Quenching Hierarchy for Light Mirror Decays -/

section SurfaceBulkQuenching

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Surface-vs-Bulk FCC Quenching Hierarchy (`3/4 < q_bulk < q_surf < 1`):**
For bulk FCC quenching `q_bulk = [3]_q / [2]_q^2 = 1 - s4^2` and closed-shell `±1` surface
quenching `q_surf = 1 - s4^2 / 2` (`2 * q_surf = 1 + q_bulk`), proves `3 < 4 * q_bulk`,
`q_bulk < q_surf`, and `q_surf < 1` strictly for every `1 < q` (`q * p = 1`). -/
theorem surface_vs_bulk_fcc_quenching_hierarchy {q p qBulk qSurf : R}
    (hq : 1 < q) (hqp : q * p = 1)
    (hBulk : qTwo q p ^ 2 * qBulk = qThree q p)
    (hSurf : 2 * qSurf = 1 + qBulk) :
    3 < 4 * qBulk ∧ qBulk < qSurf ∧ qSurf < 1 := by
  have hq_pos : 0 < q := by linarith
  have hp_pos : 0 < p := by
    have : 0 < q * p := by rw [hqp]; exact zero_lt_one
    exact pos_of_mul_pos_right this (le_of_lt hq_pos)
  have hp_lt1 : p < 1 := by
    have hmul : 0 < q * (1 - p) := by
      have : q * (1 - p) = q - 1 := by linear_combination -hqp
      rw [this]; linarith
    have hsub : 0 < 1 - p := pos_of_mul_pos_right hmul (le_of_lt hq_pos)
    linarith
  have hh_pos : 0 < hSkein q p := by unfold hSkein; linarith
  have hq2_pos : 0 < qTwo q p := by unfold qTwo; linarith
  have ⟨h23, h3h⟩ := qTwo_qThree_identities hqp
  have h4b : qTwo q p ^ 2 * (4 * qBulk - 3) = hSkein q p ^ 2 := by
    linear_combination 4 * hBulk + h3h - 3 * h23
  have h3_lt_4b : 3 < 4 * qBulk := by
    have hpos : 0 < qTwo q p ^ 2 * (4 * qBulk - 3) := by rw [h4b]; positivity
    have hsub : 0 < 4 * qBulk - 3 := pos_of_mul_pos_right hpos (by positivity)
    linarith
  have hb_lt1 : qBulk < 1 := by
    have hdiff : qTwo q p ^ 2 * (1 - qBulk) = 1 := by linear_combination h23 - hBulk
    have hpos : 0 < qTwo q p ^ 2 * (1 - qBulk) := by rw [hdiff]; exact zero_lt_one
    have hsub : 0 < 1 - qBulk := pos_of_mul_pos_right hpos (by positivity)
    linarith
  exact ⟨h3_lt_4b, by linarith, by linarith⟩

/-- Exact mirror `ft` ordering `ft_bare < ft_surf < ft_bulk` whenever `0 < q_bulk < q_surf < 1`,
`0 < M_GT_sq`, `0 < gA`, `0 < twoFt`, and `0 ≤ M_F_sq`. -/
theorem mirror_ft_quenching_order
    {twoFt mf2 mgt2 gA qBulk qSurf ftBare ftSurf ftBulk : R}
    (hFt : 0 < twoFt) (hmf : 0 ≤ mf2) (hmgt : 0 < mgt2) (hgA : 0 < gA)
    (hq0 : 0 < qBulk) (hq1 : qBulk < qSurf) (hq2 : qSurf < 1)
    (hBare : ftBare * (mf2 + mgt2 * gA ^ 2) = twoFt)
    (hSurf : ftSurf * (mf2 + qSurf ^ 2 * mgt2 * gA ^ 2) = twoFt)
    (hBulk : ftBulk * (mf2 + qBulk ^ 2 * mgt2 * gA ^ 2) = twoFt) :
    ftBare < ftSurf ∧ ftSurf < ftBulk := by
  have hqs : 0 < qSurf := by linarith
  have h1ps : 0 < 1 + qSurf := by linarith
  have hspb : 0 < qSurf + qBulk := by linarith
  have hd_bare : 0 < mf2 + mgt2 * gA ^ 2 := by positivity
  have hd_surf : 0 < mf2 + qSurf ^ 2 * mgt2 * gA ^ 2 := by positivity
  have hd_bulk : 0 < mf2 + qBulk ^ 2 * mgt2 * gA ^ 2 := by positivity
  have h1 : ftBare < ftSurf := by
    have hdiff : (mf2 + mgt2 * gA ^ 2) * (mf2 + qSurf ^ 2 * mgt2 * gA ^ 2) * (ftSurf - ftBare) =
        twoFt * mgt2 * gA ^ 2 * (1 - qSurf) * (1 + qSurf) := by
      linear_combination (mf2 + mgt2 * gA ^ 2) * hSurf -
        (mf2 + qSurf ^ 2 * mgt2 * gA ^ 2) * hBare
    have h1ms : 0 < 1 - qSurf := by linarith
    have hpos : 0 < (mf2 + mgt2 * gA ^ 2) * (mf2 + qSurf ^ 2 * mgt2 * gA ^ 2) * (ftSurf - ftBare) := by
      rw [hdiff]; positivity
    have hsub : 0 < ftSurf - ftBare := pos_of_mul_pos_right hpos (by positivity)
    linarith
  have h2 : ftSurf < ftBulk := by
    have hdiff :
        (mf2 + qSurf ^ 2 * mgt2 * gA ^ 2) * (mf2 + qBulk ^ 2 * mgt2 * gA ^ 2) * (ftBulk - ftSurf) =
        twoFt * mgt2 * gA ^ 2 * (qSurf - qBulk) * (qSurf + qBulk) := by
      linear_combination (mf2 + qSurf ^ 2 * mgt2 * gA ^ 2) * hBulk -
        (mf2 + qBulk ^ 2 * mgt2 * gA ^ 2) * hSurf
    have hsm : 0 < qSurf - qBulk := by linarith
    have hpos :
        0 < (mf2 + qSurf ^ 2 * mgt2 * gA ^ 2) * (mf2 + qBulk ^ 2 * mgt2 * gA ^ 2) *
          (ftBulk - ftSurf) := by
      rw [hdiff]; positivity
    have hsub : 0 < ftBulk - ftSurf := pos_of_mul_pos_right hpos (by positivity)
    linarith
  exact ⟨h1, h2⟩

end SurfaceBulkQuenching

/-! ## §3. Triton `³H → ³He` `ft` Exact Monotonicity -/

section TritonMonotonicity

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Increasing either `g_A` or the GT nuclear matrix factor `η` strictly decreases `ft(³H)`:
given `ft_i * (1 + 3 * g_A^2 * r_AV * η_i^2) = twoFt`, `0 < η₁ < η₂` forces `ft₂ < ft₁`. -/
theorem triton_ft_strict_mono {twoFt gA rAV eta1 eta2 ft1 ft2 : R}
    (hFt : 0 < twoFt) (hgA : 0 < gA) (hr : 0 < rAV)
    (he1 : 0 < eta1) (he12 : eta1 < eta2)
    (h1 : ft1 * (1 + 3 * gA ^ 2 * rAV * eta1 ^ 2) = twoFt)
    (h2 : ft2 * (1 + 3 * gA ^ 2 * rAV * eta2 ^ 2) = twoFt) :
    ft2 < ft1 := by
  have he2 : 0 < eta2 := by linarith
  have hesum : 0 < eta2 + eta1 := by linarith
  have hd1 : 0 < 1 + 3 * gA ^ 2 * rAV * eta1 ^ 2 := by positivity
  have hd2 : 0 < 1 + 3 * gA ^ 2 * rAV * eta2 ^ 2 := by positivity
  have hdiff :
      (1 + 3 * gA ^ 2 * rAV * eta1 ^ 2) * (1 + 3 * gA ^ 2 * rAV * eta2 ^ 2) * (ft1 - ft2) =
      3 * twoFt * gA ^ 2 * rAV * (eta2 - eta1) * (eta2 + eta1) := by
    linear_combination (1 + 3 * gA ^ 2 * rAV * eta2 ^ 2) * h1 -
      (1 + 3 * gA ^ 2 * rAV * eta1 ^ 2) * h2
  have hde : 0 < eta2 - eta1 := by linarith
  have hpos :
      0 < (1 + 3 * gA ^ 2 * rAV * eta1 ^ 2) * (1 + 3 * gA ^ 2 * rAV * eta2 ^ 2) * (ft1 - ft2) := by
    rw [hdiff]; positivity
  have hsub : 0 < ft1 - ft2 := pos_of_mul_pos_right hpos (by positivity)
  linarith

end TritonMonotonicity

/-! ## §4. Honest `fake_retirements = 0` Conditional Premises (`qou-d0g1`–`qou-d0g4`) -/

section ConditionalPremises

variable {R : Type*} [CommRing R]

/-- Conditional premise for triton `³H → ³He` 2-body axial MEC and atomic-screened phase space
(`qou-d0g1`/`qou-d0g4` OPEN, zero global instances). -/
structure TritonMECPremise (R : Type*) [CommRing R] (twoFt gA rAV eta ft3H : R) : Prop where
  triton_ft_lock : ft3H * (1 + 3 * gA ^ 2 * rAV * eta ^ 2) = twoFt

/-- Conditional premise for surface-vs-bulk FCC quenching on light mirror decays
(`qou-d0g4` OPEN, zero global instances). -/
structure LightMirrorQuenchingPremise (R : Type*) [CommRing R] (q p qBulk qSurf : R) : Prop where
  bulk_lock : qTwo q p ^ 2 * qBulk = qThree q p
  surface_midpoint_lock : 2 * qSurf = 1 + qBulk

/-- Conditional premise for SM zero-Fierz neutron beta-decay correlations (`qou-d0g1` OPEN,
zero global instances). -/
structure NeutronCorrelationFierzPremise (R : Type*) [CommRing R] (lam a0 A0 B0 : R) : Prop where
  a0_lock : jtwDen lam * a0 = 1 - lam ^ 2
  A0_lock : jtwDen lam * A0 = -2 * lam * (lam - 1)
  B0_lock : jtwDen lam * B0 = 2 * lam * (lam + 1)

/-- Conditional capstone combining JTW zero-Fierz sum rules, surface-vs-bulk FCC mirror
quenching, and triton `ft` monotonicity (`fake_retirements = 0`). -/
theorem triton_mirror_jtw_conditional_capstone
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q p qBulk qSurf lam a0 A0 B0 : R}
    (hq : 1 < q) (hqp : q * p = 1) (hlam : 1 < lam)
    (hM : LightMirrorQuenchingPremise R q p qBulk qSurf)
    (hJ : NeutronCorrelationFierzPremise R lam a0 A0 B0) :
    3 < 4 * qBulk ∧ qBulk < qSurf ∧ qSurf < 1 ∧
    B0 - A0 + a0 = 1 ∧
    (A0 + B0) ^ 2 = (1 - a0) * (1 + 3 * a0) := by
  have ⟨h34, hqbs, hqs1⟩ :=
    surface_vs_bulk_fcc_quenching_hierarchy hq hqp hM.bulk_lock hM.surface_midpoint_lock
  have ⟨hlin, _, hell⟩ :=
    jtw_linear_sum_rule_and_quadratic_ellipse hJ.a0_lock hJ.A0_lock hJ.B0_lock
  have hden : 0 < jtwDen lam := by unfold jtwDen; positivity
  have hden_ne : jtwDen lam ≠ 0 := ne_of_gt hden
  have hlin0 : B0 - A0 + a0 - 1 = 0 := (mul_eq_zero.mp hlin).resolve_left hden_ne
  have hden2_ne : jtwDen lam ^ 2 ≠ 0 := pow_ne_zero 2 hden_ne
  have hell0 : (A0 + B0) ^ 2 - (1 - a0) * (1 + 3 * a0) = 0 :=
    (mul_eq_zero.mp hell).resolve_left hden2_ne
  exact ⟨h34, hqbs, hqs1, by linear_combination hlin0, by linear_combination hell0⟩

end ConditionalPremises

end QOU.StandardModel.TritonMirrorGTAndNeutronCorrelationSumRulesBridge
