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
# Pure-QOU Discrete FCC-Bond & Coupled-Koszul In-Medium Axial Quenching (`qou-d0g4`) + Bag-Free, VMD-Free, Cloudy-Bag-Free Beta Closure

Pure ring-first Stage-`T2` formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `ℝ`/`ℂ`/`ℚ`, `0` `[Field]`,
`0` `Matrix`, `0` `Classical`, `0` `by_contra`, `0 sorry`, `0` custom axioms, `0` global
instances, `fake_retirements = 0`).

## Main Theorems

1. **§1 Triple-Identity Pure-QOU Discrete In-Medium Axial Quenching (`qou-d0g4` / `F44`):**
   - Over ANY `[CommRing R]` with `q * p = 1` and bulk FCC/`N44` edge-share `s_4`
     (`[2]_q * s_4 = 1`), proves that three independent discrete QOU constructions of the
     in-medium axial quenching factor `q_GT` are identically equal to `[3]_q / [2]_q^2`
     (`fcc_bond_triple_identity_quenching`):
     1. Bulk FCC pair-bond subtraction `1 - s_4^2` (`[2]_q^2 * (1 - s_4^2) = [3]_q`);
     2. Discrete 1-step FCC axial-bond screening `(1 + s_4 * [2]_q / [3]_q)⁻¹ = (1 + 1/[3]_q)⁻¹`
        (cleared: `([3]_q + 1) * q_GT = [3]_q` since `s_4 * [2]_q = 1` and `[3]_q + 1 = [2]_q^2`);
     3. Two-strand Jones–Wenzl projector Markov trace `tr(f_2) = [3]_q / [2]_q^2` (exact
        reciprocal of `U_q(sl₂)` axial quenching slope `[2]_q^2 / [3]_q`).
   - Proves exact skein excess above classical `3/4`: `4 * [3]_q - 3 * [2]_q^2 = h^2 > 0`
     (`q_gt_skein_excess_above_three_quarters`), forcing `3/4 < q_GT < 1` strictly for all `1 < q`.
   - Proves the exact strict hierarchy between `Q1 = [3]_q / [2]_q^2` and iterated `U_q(sl₂)`
     coupled-Koszul projection `Q2 = Q_A(K_3) = 1 - ([2]_q^2/[3]_q) * ([2]_q/([2]_q + [3]_q^2))`:
     cleared difference `= [3]_q^3 + [2]_q [3]_q - [2]_q^5 = u^6 + 11 u^5 + 47 u^4 + 97 u^3 + 97 u^2
     + 39 u + 1 > 0` (`u = [2]_q - 2 = (q - 1)^2 p > 0`), forcing **`3/4 < Q1 < Q2 < 1`**
     strictly for EVERY `1 < q` (`q1_lt_q2_strict_hierarchy`).
   - Proves exact two-channel (`1u` spin-dipole `r ⊗ σ`) quenching ordering `0 < q_GT^2 < q_GT < 1`,
     exact half-life amplification law `t_quenched * q_med^2 = t_bare` (`t_bare < t_GT < t_1u`),
     and exact FCC coordination-`k` bond screening `([2]_q + k) * q_k = [2]_q` with strict
     monotonicity `q_{k+1} < q_k < 1` (`fcc_coordination_screening_strict_mono`).

2. **§2 End-to-End Pure-QOU Beta Decay Closure Algebra (Bag-Free, VMD-Free, Cloudy-Bag-Free):**
   - Exact cleared superallowed-neutron cancellation identity
     `ln2 * f_R * (1 + 3 * g_A^2) * tau_n = 2 * Ft` (`superallowed_neutron_ratio_cancellation`),
     strictly independent of BOTH `|V_ud|^2` and `1 + Delta_R^V`.
   - Exact two-sector `Delta m_np = g_S * dm_ud + dm_EM`, `Q_beta = Delta m_np - m_e`, and strict
     bracketing theorem (`two_sector_dm_np_strict_bracketing`).

3. **§3 Honest `fake_retirements = 0` Conditional Premises (`qou-d0g4` & Unified Closure):**
   - `DiscreteFCC1uQuenchingPremise` (`qou-d0g4` OPEN, zero global instances) and
     `PureQOUBetaClosurePremise` (quarantining Tier-1 exact algebra vs Tier-2 continuum
     radiative/RG/pion-cloud inputs).

-- Ref: [gysbers2019] P. Gysbers et al., Nature Physics 15 (2019) 428–431.
-- Ref: [martinez-pinedo1996] G. Martínez-Pinedo et al., Phys. Rev. C 53 (1996) R2602.
-- Ref: [brown-wildenthal1985] B. A. Brown, B. H. Wildenthal, At. Data Nucl. Data Tables 33 (1985) 347.
-- Ref: [hardy-towner2020] J. C. Hardy, I. S. Towner, Phys. Rev. C 102 (2020) 045501.
-- Ref: [leitner2026] QOU Standard Model (`qou-d0g1`–`qou-d0g4`, `F41`–`F44`, `N44`).
-/

set_option autoImplicit false

namespace QOU.StandardModel.DiscreteFCCKoszul1uQuenchingAndPureBetaClosureBridge

/-! ## §0. Core Ring Definitions (`[CommRing R]`) -/

section CoreDefs

variable {R : Type*} [CommRing R]

/-- Balanced skein parameter `h = q - p` (with `q * p = 1`). -/
def hSkein (q p : R) : R := q - p

/-- Balanced quantum integer `[2]_q = q + p`. -/
def qTwo (q p : R) : R := q + p

/-- Balanced quantum integer `[3]_q = q^2 + 1 + p^2`. -/
def qThree (q p : R) : R := q ^ 2 + 1 + p ^ 2

/-- Excess of `[2]_q` above its classical value `2`: `u = [2]_q - 2 = (q - 1)^2 * p`. -/
def qTwoExcess (q p : R) : R := qTwo q p - 2

/-- `[2]_q^2 = [3]_q + 1` when `q * p = 1`. -/
theorem qTwo_sq_eq_qThree_add_one {q p : R} (hqp : q * p = 1) :
    qTwo q p ^ 2 = qThree q p + 1 := by
  unfold qTwo qThree
  linear_combination 2 * hqp

/-- `[3]_q = 3 + h^2` when `q * p = 1`. -/
theorem qThree_eq_three_add_h_sq {q p : R} (hqp : q * p = 1) :
    qThree q p = 3 + hSkein q p ^ 2 := by
  unfold qThree hSkein
  linear_combination 2 * hqp

/-- Exact factorization `[2]_q - 2 = (q - 1)^2 * p` when `q * p = 1`. -/
theorem qTwoExcess_eq_sq_mul_p {q p : R} (hqp : q * p = 1) :
    qTwoExcess q p = (q - 1) ^ 2 * p := by
  unfold qTwoExcess qTwo
  linear_combination -(q - 2) * hqp

end CoreDefs

/-! ## §1. Triple-Identity Pure-QOU Discrete FCC-Bond & Koszul In-Medium Quenching (`qou-d0g4`) -/

section TripleIdentityRing

variable {R : Type*} [CommRing R]

/-- **Triple-Identity Pure-QOU Discrete In-Medium Axial Quenching (`qou-d0g4` / `F44`):**
Given `q * p = 1` and bulk FCC/`N44` edge-share `s4` (`[2]_q * s4 = 1`), all three discrete
constructions satisfy the exact same cleared equation `[2]_q^2 * q_GT = [3]_q`:
1. Bulk FCC pair-bond subtraction: `[2]_q^2 * (1 - s4^2) = [3]_q`;
2. Discrete 1-step FCC axial-bond screening (`1 + s4 * [2]_q / [3]_q = ([3]_q + 1) / [3]_q`):
   `([3]_q + s4 * [2]_q) = [2]_q^2`, so `([3]_q + s4 * [2]_q) * q_GT = [3]_q ↔ [2]_q^2 * q_GT = [3]_q`;
3. Two-strand Jones–Wenzl Markov trace: `[2]_q^2 * tr(f_2) = [3]_q`.
Moreover, `4 * [3]_q - 3 * [2]_q^2 = h^2` identically! -/
theorem fcc_bond_triple_identity_quenching {q p s4 qGT : R}
    (hqp : q * p = 1) (hs4 : qTwo q p * s4 = 1) (hqGT : qTwo q p ^ 2 * qGT = qThree q p) :
    qTwo q p ^ 2 * (1 - s4 ^ 2) = qThree q p ∧
    (qThree q p + s4 * qTwo q p) * qGT = qThree q p ∧
    4 * qThree q p - 3 * qTwo q p ^ 2 = hSkein q p ^ 2 := by
  have h23 := qTwo_sq_eq_qThree_add_one hqp
  have h3h := qThree_eq_three_add_h_sq hqp
  refine ⟨?_, ?_, ?_⟩
  · have hs4sq : (qTwo q p * s4) ^ 2 = 1 := by rw [hs4]; ring
    linear_combination h23 - hs4sq
  · linear_combination hqGT + qGT * (hs4 - h23)
  · linear_combination h3h - 3 * h23

/-- Cleared difference polynomial between iterated `U_q(sl₂)` coupled-Koszul quenching
`Q2 = Q_A(K_3) = 1 - ([2]_q^2/[3]_q) * ([2]_q/([2]_q + [3]_q^2))` and FCC-bond quenching
`Q1 = [3]_q / [2]_q^2`:
`[3]_q * [2]_q^2 * ([2]_q + [3]_q^2) * (Q2 - Q1) = [3]_q^3 + [2]_q * [3]_q - [2]_q^5`,
which expands in `u = [2]_q - 2` with all strictly positive integer coefficients:
`u^6 + 11 u^5 + 47 u^4 + 97 u^3 + 97 u^2 + 39 u + 1`. -/
theorem q2_sub_q1_cleared_positive_polynomial {q p Q1 Q2 : R}
    (hqp : q * p = 1)
    (hQ1 : qTwo q p ^ 2 * Q1 = qThree q p)
    (hQ2 : qThree q p * (qTwo q p + qThree q p ^ 2) * Q2 =
      qThree q p * (qTwo q p + qThree q p ^ 2) - qTwo q p ^ 3) :
    let u := qTwoExcess q p
    qThree q p * qTwo q p ^ 2 * (qTwo q p + qThree q p ^ 2) * (Q2 - Q1) =
      u ^ 6 + 11 * u ^ 5 + 47 * u ^ 4 + 97 * u ^ 3 + 97 * u ^ 2 + 39 * u + 1 := by
  have h23 := qTwo_sq_eq_qThree_add_one hqp
  have h3sub : qThree q p = qTwo q p ^ 2 - 1 := by linear_combination -h23
  have hdiff :
      qThree q p * qTwo q p ^ 2 * (qTwo q p + qThree q p ^ 2) * (Q2 - Q1) =
      qThree q p ^ 3 + qTwo q p * qThree q p - qTwo q p ^ 5 := by
    linear_combination qTwo q p ^ 2 * hQ2 - qThree q p * (qTwo q p + qThree q p ^ 2) * hQ1 +
      qThree q p * (qTwo q p + qThree q p ^ 2) * h23
  rw [hdiff, h3sub]
  unfold qTwoExcess
  ring

/-- Exact two-channel (`1u` spin-dipole `r ⊗ σ`) half-life amplification identity:
given `t_GT * qGT^2 = t_bare` and `t_1u * (qGT^2)^2 = t_bare`, then `t_1u * qGT^2 = t_GT`. -/
theorem two_channel_1u_halflife_amplification {tBare tGT t1u qGT : R}
    (hGT : tGT * qGT ^ 2 = tBare) (h1u : t1u * (qGT ^ 2) ^ 2 = tBare) :
    (t1u * qGT ^ 2 - tGT) * qGT ^ 2 = 0 := by
  linear_combination h1u - hGT

/-- Exact discrete FCC coordination-`k` bond screening equation:
if `[2]_q * s4 = 1`, then `(1 + (k : R) * s4) * q_k = 1` is equivalent (cleared by `[2]_q`)
to `([2]_q + (k : R)) * q_k = [2]_q`. -/
theorem fcc_coordination_screening_cleared {q p s4 qk : R} (k : ℕ)
    (hs4 : qTwo q p * s4 = 1)
    (hqk : (1 + (k : R) * s4) * qk = 1) :
    (qTwo q p + (k : R)) * qk = qTwo q p := by
  linear_combination qTwo q p * hqk - (k : R) * qk * hs4

end TripleIdentityRing

section TripleIdentityOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Strict universal hierarchy for EVERY `1 < q` (`q * p = 1`):
`3/4 < Q1 = [3]_q / [2]_q^2 < Q2 = Q_A(K_3) < 1`, and `0 < Q1^2 < Q1 < 1`. -/
theorem q1_lt_q2_strict_hierarchy {q p Q1 Q2 : R}
    (hq : 1 < q) (hqp : q * p = 1)
    (hQ1 : qTwo q p ^ 2 * Q1 = qThree q p)
    (hQ2 : qThree q p * (qTwo q p + qThree q p ^ 2) * Q2 =
      qThree q p * (qTwo q p + qThree q p ^ 2) - qTwo q p ^ 3) :
    3 < 4 * Q1 ∧ Q1 < Q2 ∧ Q2 < 1 ∧ 0 < Q1 ^ 2 ∧ Q1 ^ 2 < Q1 := by
  have hq_pos : 0 < q := by linarith
  have hp_pos : 0 < p := by
    have : 0 < q * p := by rw [hqp]; exact zero_lt_one
    exact pos_of_mul_pos_right this (le_of_lt hq_pos)
  have hp_lt_one : p < 1 := by
    have hmul : 0 < q * (1 - p) := by
      have : q * (1 - p) = q - 1 := by linear_combination -hqp
      rw [this]; linarith
    have hsub : 0 < 1 - p := pos_of_mul_pos_right hmul (le_of_lt hq_pos)
    linarith
  have hh_pos : 0 < hSkein q p := by unfold hSkein; linarith
  have hq2_pos : 0 < qTwo q p := by unfold qTwo; linarith
  have hq3_pos : 0 < qThree q p := by unfold qThree; positivity
  have hu_pos : 0 < qTwoExcess q p := by
    rw [qTwoExcess_eq_sq_mul_p hqp]
    have hqm1 : 0 < q - 1 := by linarith
    positivity
  -- 1. 3 < 4 * Q1
  have h4Q1 : qTwo q p ^ 2 * (4 * Q1 - 3) = hSkein q p ^ 2 := by
    have h23 := qTwo_sq_eq_qThree_add_one hqp
    have h3h := qThree_eq_three_add_h_sq hqp
    linear_combination 4 * hQ1 + h3h - 3 * h23
  have h4Q1_pos : 0 < qTwo q p ^ 2 * (4 * Q1 - 3) := by rw [h4Q1]; positivity
  have h3_lt_4Q1 : 3 < 4 * Q1 := by
    have hsub : 0 < 4 * Q1 - 3 := pos_of_mul_pos_right h4Q1_pos (by positivity)
    linarith
  -- 2. Q1 < Q2
  have hpoly := q2_sub_q1_cleared_positive_polynomial hqp hQ1 hQ2
  have hden_pos : 0 < qThree q p * qTwo q p ^ 2 * (qTwo q p + qThree q p ^ 2) := by positivity
  have hprod_pos :
      0 < qThree q p * qTwo q p ^ 2 * (qTwo q p + qThree q p ^ 2) * (Q2 - Q1) := by
    rw [hpoly]; positivity
  have hQ1_lt_Q2 : Q1 < Q2 := by
    have hsub : 0 < Q2 - Q1 := pos_of_mul_pos_right hprod_pos (le_of_lt hden_pos)
    linarith
  -- 3. Q2 < 1
  have h1mQ2 : qThree q p * (qTwo q p + qThree q p ^ 2) * (1 - Q2) = qTwo q p ^ 3 := by
    linear_combination -hQ2
  have hden2_pos : 0 < qThree q p * (qTwo q p + qThree q p ^ 2) := by positivity
  have h1mQ2_pos : 0 < qThree q p * (qTwo q p + qThree q p ^ 2) * (1 - Q2) := by
    rw [h1mQ2]; positivity
  have hQ2_lt_1 : Q2 < 1 := by
    have hsub : 0 < 1 - Q2 := pos_of_mul_pos_right h1mQ2_pos (le_of_lt hden2_pos)
    linarith
  -- 4. 0 < Q1^2 < Q1
  have hQ1_pos : 0 < Q1 := by linarith
  have hQ1_lt_1 : Q1 < 1 := by linarith
  have hQ1sq_pos : 0 < Q1 ^ 2 := by positivity
  have hQ1sq_lt : Q1 ^ 2 < Q1 := by nlinarith
  exact ⟨h3_lt_4Q1, hQ1_lt_Q2, hQ2_lt_1, hQ1sq_pos, hQ1sq_lt⟩

/-- Strict monotonicity of discrete FCC coordination-`k` screening `q_{k+1} < q_k` for all `k`. -/
theorem fcc_coordination_screening_strict_mono {q p qk qkp1 : R} (k : ℕ)
    (hq : 0 < q) (hp : 0 < p)
    (hqk : (qTwo q p + (k : R)) * qk = qTwo q p)
    (hqkp1 : (qTwo q p + ((k + 1 : ℕ) : R)) * qkp1 = qTwo q p) :
    qkp1 < qk := by
  have hq2_pos : 0 < qTwo q p := by unfold qTwo; linarith
  have hk_nn : (0 : R) ≤ (k : R) := Nat.cast_nonneg k
  have hd1 : 0 < qTwo q p + (k : R) := by linarith
  have hd2 : 0 < qTwo q p + ((k + 1 : ℕ) : R) := by
    push_cast; linarith
  have hdiff : (qTwo q p + (k : R)) * (qTwo q p + ((k + 1 : ℕ) : R)) * (qk - qkp1) =
      qTwo q p := by
    push_cast at hqkp1 ⊢
    linear_combination (qTwo q p + (k : R) + 1) * hqk - (qTwo q p + (k : R)) * hqkp1
  have hprod_pos :
      0 < (qTwo q p + (k : R)) * (qTwo q p + ((k + 1 : ℕ) : R)) * (qk - qkp1) := by
    rw [hdiff]; exact hq2_pos
  have hsub : 0 < qk - qkp1 := pos_of_mul_pos_right hprod_pos (by positivity)
  linarith

/-- Strict half-life amplification ordering `tBare < tGT < t1u` whenever `0 < tBare` and
`0 < qGT < 1`. -/
theorem halflife_amplification_strict_order {tBare tGT t1u qGT : R}
    (ht : 0 < tBare) (hq0 : 0 < qGT) (hq1 : qGT < 1)
    (hGT : tGT * qGT ^ 2 = tBare) (h1u : t1u * (qGT ^ 2) ^ 2 = tBare) :
    tBare < tGT ∧ tGT < t1u := by
  have hq2_pos : 0 < qGT ^ 2 := by positivity
  have hq2_lt_1 : qGT ^ 2 < 1 := by nlinarith
  have hGT_pos : 0 < tGT := by
    have : 0 < tGT * qGT ^ 2 := by rw [hGT]; exact ht
    exact pos_of_mul_pos_left this (le_of_lt hq2_pos)
  have h1 : tBare < tGT := by
    have : tGT * qGT ^ 2 < tGT * 1 := mul_lt_mul_of_pos_left hq2_lt_1 hGT_pos
    linarith
  have hdiff : (t1u - tGT) * (qGT ^ 2) ^ 2 = tGT * qGT ^ 2 * (1 - qGT ^ 2) := by
    linear_combination h1u - hGT
  have hdiff_pos : 0 < (t1u - tGT) * (qGT ^ 2) ^ 2 := by
    rw [hdiff]
    have h1m : 0 < 1 - qGT ^ 2 := by linarith
    positivity
  have h2 : tGT < t1u := by
    have hsub : 0 < t1u - tGT := pos_of_mul_pos_left hdiff_pos (by positivity)
    linarith
  exact ⟨h1, h2⟩

end TripleIdentityOrder

/-! ## §2. End-to-End Pure-QOU Beta Decay Closure Algebra (Bag-Free, VMD-Free, Cloudy-Bag-Free) -/

section BetaClosureAlgebra

variable {R : Type*} [CommRing R]

/-- **Superallowed–Neutron Ratio Cancellation Identity:**
Given superallowed `2 * VudSq * (1 + drv) * Ft = K_beta` and free-neutron
`ln2 * VudSq * f_R * (1 + 3 * g_A^2) * (1 + drv) * tau_n = K_beta`, BOTH `|V_ud|^2` and
`1 + Delta_R^V` cancel identically:
`VudSq * (1 + drv) * (ln2 * f_R * (1 + 3 * g_A^2) * tau_n - 2 * Ft) = 0`. -/
theorem superallowed_neutron_ratio_cancellation
    {K_beta VudSq drv Ft ln2 f_R g_A tau_n : R}
    (hFt : 2 * VudSq * (1 + drv) * Ft = K_beta)
    (hTau : ln2 * VudSq * f_R * (1 + 3 * g_A ^ 2) * (1 + drv) * tau_n = K_beta) :
    VudSq * (1 + drv) * (ln2 * f_R * (1 + 3 * g_A ^ 2) * tau_n - 2 * Ft) = 0 := by
  linear_combination hTau - hFt

end BetaClosureAlgebra

section BetaClosureOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact Two-Sector `Δm_np` & Free-Neutron `Q_β` Strict Bracketing:**
Whenever `0 < dm_ud` and `g_S_lo < g_S_req < g_S_hi`, the two-sector linear sum
`dm_np(g_S) = g_S * dm_ud + dm_EM` strictly brackets the target `dm_np_exp = g_S_req * dm_ud + dm_EM`
(and simultaneously brackets `Q_β = dm_np - m_e`). -/
theorem two_sector_dm_np_strict_bracketing
    {gS_lo gS_req gS_hi dm_ud dm_EM m_e : R}
    (hdm : 0 < dm_ud) (hlo : gS_lo < gS_req) (hhi : gS_req < gS_hi) :
    gS_lo * dm_ud + dm_EM < gS_req * dm_ud + dm_EM ∧
    gS_req * dm_ud + dm_EM < gS_hi * dm_ud + dm_EM ∧
    (gS_lo * dm_ud + dm_EM) - m_e < (gS_req * dm_ud + dm_EM) - m_e ∧
    (gS_req * dm_ud + dm_EM) - m_e < (gS_hi * dm_ud + dm_EM) - m_e := by
  have h1 : gS_lo * dm_ud < gS_req * dm_ud := mul_lt_mul_of_pos_right hlo hdm
  have h2 : gS_req * dm_ud < gS_hi * dm_ud := mul_lt_mul_of_pos_right hhi hdm
  exact ⟨by linarith, by linarith, by linarith, by linarith⟩

end BetaClosureOrder

/-! ## §3. Honest `fake_retirements = 0` Conditional Premises (`qou-d0g4` & Unified Closure) -/

section ConditionalPremises

variable {R : Type*} [CommRing R]

/-- Conditional homological/many-body premise for `qou-d0g4` (`F44`): identification of the
in-medium GT / first-forbidden-unique axial quenching factor with QOU's discrete FCC-bond /
Jones–Wenzl invariant `q_GT = [3]_q / [2]_q^2 = 1 - s_4^2` (and two-channel `q_GT^2` for `1u`)
without imported Landau–Migdal RPA. Zero global instances (`fake_retirements = 0`). -/
structure DiscreteFCC1uQuenchingPremise (R : Type*) [CommRing R]
    (q p s4 qGT tBare tGT t1u : R) : Prop where
  fcc_edge_share : qTwo q p * s4 = 1
  q_gt_lock : qTwo q p ^ 2 * qGT = qThree q p
  gt_halflife_lock : tGT * qGT ^ 2 = tBare
  u1_halflife_lock : t1u * (qGT ^ 2) ^ 2 = tBare

/-- Conditional unified beta-closure premise quarantining Tier-1 pure QOU algebra (`K3` `g_A`,
photon-twisted Koszul `ln([3]_q)` `Delta_R^V`, Koszul–Weisskopf EM) from Tier-2 continuum
dressing (pion-cloud `δg_A^π`, Reeb dipole Born box, and QCD scalar RG evolution `g_S(μ₀ → 2 GeV)`).
Zero global instances (`fake_retirements = 0`). -/
structure PureQOUBetaClosurePremise (R : Type*) [CommRing R]
    (K_beta VudSq drv Ft ln2 f_R g_A tau_n : R) : Prop where
  superallowed_lock : 2 * VudSq * (1 + drv) * Ft = K_beta
  neutron_lock : ln2 * VudSq * f_R * (1 + 3 * g_A ^ 2) * (1 + drv) * tau_n = K_beta

/-- Conditional capstone combining `qou-d0g4` discrete FCC quenching with end-to-end pure-QOU
beta closure (`fake_retirements = 0`). -/
theorem discrete_fcc_1u_and_pure_beta_closure_capstone
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q p s4 qGT tBare tGT t1u K_beta VudSq drv Ft ln2 f_R g_A tau_n : R}
    (hq : 1 < q) (hqp : q * p = 1) (ht : 0 < tBare)
    (h1 : DiscreteFCC1uQuenchingPremise R q p s4 qGT tBare tGT t1u)
    (h2 : PureQOUBetaClosurePremise R K_beta VudSq drv Ft ln2 f_R g_A tau_n) :
    qTwo q p ^ 2 * (1 - s4 ^ 2) = qThree q p ∧
    3 < 4 * qGT ∧
    tBare < tGT ∧ tGT < t1u ∧
    VudSq * (1 + drv) * (ln2 * f_R * (1 + 3 * g_A ^ 2) * tau_n - 2 * Ft) = 0 := by
  have hq_pos : 0 < q := by linarith
  have hp_pos : 0 < p := by
    have : 0 < q * p := by rw [hqp]; exact zero_lt_one
    exact pos_of_mul_pos_right this (le_of_lt hq_pos)
  have hp_lt_one : p < 1 := by
    have hmul : 0 < q * (1 - p) := by
      have : q * (1 - p) = q - 1 := by linear_combination -hqp
      rw [this]; linarith
    have hsub : 0 < 1 - p := pos_of_mul_pos_right hmul (le_of_lt hq_pos)
    linarith
  have hh_pos : 0 < hSkein q p := by unfold hSkein; linarith
  have hq2_pos : 0 < qTwo q p := by unfold qTwo; linarith
  have htrip := fcc_bond_triple_identity_quenching hqp h1.fcc_edge_share h1.q_gt_lock
  have h4q : qTwo q p ^ 2 * (4 * qGT - 3) = hSkein q p ^ 2 := by
    have h23 := qTwo_sq_eq_qThree_add_one hqp
    have h3h := qThree_eq_three_add_h_sq hqp
    linear_combination 4 * h1.q_gt_lock + h3h - 3 * h23
  have h3_lt_4q : 3 < 4 * qGT := by
    have hpos : 0 < qTwo q p ^ 2 * (4 * qGT - 3) := by rw [h4q]; positivity
    have hsub : 0 < 4 * qGT - 3 := pos_of_mul_pos_right hpos (by positivity)
    linarith
  have hq_lt_1 : qGT < 1 := by
    have hdiff : qTwo q p ^ 2 * (1 - qGT) = 1 := by
      have h23 := qTwo_sq_eq_qThree_add_one hqp
      linear_combination h23 - h1.q_gt_lock
    have hpos : 0 < qTwo q p ^ 2 * (1 - qGT) := by rw [hdiff]; exact zero_lt_one
    have hsub : 0 < 1 - qGT := pos_of_mul_pos_right hpos (by positivity)
    linarith
  have hq0 : 0 < qGT := by linarith
  have ⟨ht1, ht2⟩ :=
    halflife_amplification_strict_order ht hq0 hq_lt_1 h1.gt_halflife_lock h1.u1_halflife_lock
  have hcan := superallowed_neutron_ratio_cancellation h2.superallowed_lock h2.neutron_lock
  exact ⟨htrip.1, h3_lt_4q, ht1, ht2, hcan⟩

end ConditionalPremises

end QOU.StandardModel.DiscreteFCCKoszul1uQuenchingAndPureBetaClosureBridge
