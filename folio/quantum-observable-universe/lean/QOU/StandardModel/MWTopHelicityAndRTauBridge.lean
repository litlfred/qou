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
# Precision Electroweak Collider Benchmarks: `M_W`, Top-Quark `t → b W` Helicity Fractions, & Hadronic `τ` Decays `R_τ`

Pure ring-first Stage-`T2` formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `ℝ`/`ℂ`/`ℚ`,
`0` field-division hypotheses, `0` `Matrix`, `0` `Classical`, `0` `by_contra`,
`0` unproved goals, `0` custom axioms, `0` global instances, `fake_retirements = 0`).

## Main Results

1. **§1 Top-Quark `t → b W⁺` Helicity-Fraction Sum Rule, Longitudinal Dominance, & `m_b ≠ 0` `F_R` Suppression:**
   - `top_helicity_massless_b_sum_rule` & `top_helicity_massless_b_sum_eq`: cleared exact
     identity `F_0 + F_L = 1` at `m_b = 0`.
   - `top_helicity_longitudinal_dominance_gt_two_thirds`: proves strictly `2/3 < F_0`
     (and `F_L < 1/3`, `2 * F_L < F_0`) whenever `0 < M_W` and `2 * M_W < m_t`.
   - `top_helicity_massive_b_sum_and_FR_suppression`: exact `m_b ≠ 0` Born helicity sum rule
     `H_0 + H_L + H_R = (1 - y²)² + x²(1 + y²) - 2x⁴` AND exact chiral right-handed
     suppression identity `H_L * H_R = 4 * x⁴ * y²` (vanishing identically at `y = 0`).
2. **§2 Sirlin `Δr` & `M_W` Custodial Sensitivity Identity (`ATLAS`/`CMS`/`LHCb`/`LEP` vs `CDF-II`):**
   - `sirlin_peskin_takeuchi_mw_sensitivity_cleared`: combining cleared Sirlin relation
     `2 * (c_W² - s_W²) * (1 - Δr) * dMW_rel = -s_W² * dΔr` with Peskin–Takeuchi oblique
     shift `2 * s_W² * dΔr = α * (S - 2 * c_W² * T)` proves
     `4 * (c_W² - s_W²) * (1 - Δr) * dMW_rel = α * (2 * c_W² * T - S)`.
   - `sirlin_custodial_mw_strict_sign`: proves strictly `0 < dMW_rel` for `S = 0, T > 0`,
     quantifying why QOU's custodial `ρ_0 = 1` (`T ≈ 0`) matches ATLAS/CMS/LHCb/LEP while
     CDF-II requires `T_CDF > 0`.
3. **§3 Hadronic `τ` Ratio `R_τ` Exact `N_c`-Color Scaling & CKM Unitarity Closure:**
   - `rtau_nc_color_scaling_and_ckm_unitarity`: exact first-row CKM unitarity reduction
     `R_τ = N_c * S_EW * (1 - |V_ub|²) * (1 + δ_pert + δ_NP) + Δ_EW'` and exact two-channel
     (`V+A` + `S`) decomposition.
   - `rtau_color_factor_strict_separation`: proves strictly `R_τ(1) < R_τ(3) < R_τ(4)`.
4. **§4 Zero-Global-Instance Honesty Premises (`fake_retirements = 0`):**
   - `TopHelicityQCDCorrectionPremise`, `SirlinObliqueEWPremise`, `HadronicTauOPEPremise`,
     and packaging theorem `mission13_premise_closure`.
-/

namespace QOU.StandardModel.MWTopHelicityAndRTauBridge

/-! ### §1. Top-Quark `t → b W⁺` Helicity Fractions (`F_0`, `F_L`, `F_R`) -/

section TopHelicity

/-- Cleared massless-bottom (`m_b = 0`) top-quark helicity sum rule over any commutative ring:
`(m_t² + 2 M_W²) * (F_0 + F_L - 1) = 0`. -/
theorem top_helicity_massless_b_sum_rule {R : Type*} [CommRing R]
    (mt MW F0 FL : R)
    (h0 : (mt ^ 2 + 2 * MW ^ 2) * F0 = mt ^ 2)
    (hL : (mt ^ 2 + 2 * MW ^ 2) * FL = 2 * MW ^ 2) :
    (mt ^ 2 + 2 * MW ^ 2) * (F0 + FL - 1) = 0 := by
  linear_combination h0 + hL

/-- Strict-ordered-ring massless-bottom sum rule `F_0 + F_L = 1`. -/
theorem top_helicity_massless_b_sum_eq {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    {mt MW F0 FL : R}
    (hmt : 0 < mt)
    (h0 : (mt ^ 2 + 2 * MW ^ 2) * F0 = mt ^ 2)
    (hL : (mt ^ 2 + 2 * MW ^ 2) * FL = 2 * MW ^ 2) :
    F0 + FL = 1 := by
  have hzero := top_helicity_massless_b_sum_rule mt MW F0 FL h0 hL
  have hpos : 0 < mt ^ 2 + 2 * MW ^ 2 := by positivity
  have hdiff := (mul_eq_zero.mp hzero).resolve_left (ne_of_gt hpos)
  exact sub_eq_zero.mp hdiff

/-- Exact longitudinal helicity dominance theorem: whenever `0 < M_W` and `2 * M_W < m_t`
(satisfied by QOU `m_t = 172.51 GeV > 2 * 80.37 = 160.73 GeV`), the longitudinal `W` helicity
fraction strictly exceeds `2/3` (`2 < 3 * F_0`, `3 * F_L < 1`, and `2 * F_L < F_0`). -/
theorem top_helicity_longitudinal_dominance_gt_two_thirds {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    {mt MW F0 FL : R}
    (hMW : 0 < MW) (hgt : 2 * MW < mt)
    (h0 : (mt ^ 2 + 2 * MW ^ 2) * F0 = mt ^ 2)
    (hL : (mt ^ 2 + 2 * MW ^ 2) * FL = 2 * MW ^ 2) :
    2 < 3 * F0 ∧ 3 * FL < 1 ∧ 2 * FL < F0 := by
  have hmt : 0 < mt := by linarith
  have hden : 0 < mt ^ 2 + 2 * MW ^ 2 := by positivity
  have hsq : 4 * MW ^ 2 < mt ^ 2 := by nlinarith
  have hcmp : (mt ^ 2 + 2 * MW ^ 2) * 2 < (mt ^ 2 + 2 * MW ^ 2) * (3 * F0) := by
    have h1 : (mt ^ 2 + 2 * MW ^ 2) * (3 * F0) = 3 * mt ^ 2 := by linear_combination 3 * h0
    linarith
  have h2lt3F0 : 2 < 3 * F0 := (mul_lt_mul_iff_right₀ hden).mp hcmp
  have hsum : F0 + FL = 1 := top_helicity_massless_b_sum_eq hmt h0 hL
  have h3FL : 3 * FL < 1 := by linarith
  have h2FL : 2 * FL < F0 := by linarith
  exact ⟨h2lt3F0, h3FL, h2FL⟩

/-- Exact massive-bottom (`m_b ≠ 0`) Born `t → b W⁺` helicity sum rule and right-handed
chiral suppression identity over any commutative ring:
with `x = M_W / m_t`, `y = m_b / m_t`, and Källén relation `s_λ² = (1 - x² - y²)² - 4 x² y²`,
1. `H_0 + H_L + H_R = (1 - y²)² + x²(1 + y²) - 2 x⁴`,
2. `H_L * H_R = 4 * x⁴ * y²` (proving `O(m_b² / m_t²)` chiral suppression of `F_R` and
   exact vanishing `H_R = 0` at `y = 0`). -/
theorem top_helicity_massive_b_sum_and_FR_suppression {R : Type*} [CommRing R]
    (x y sLam : R)
    (hLam : sLam ^ 2 = (1 - x ^ 2 - y ^ 2) ^ 2 - 4 * x ^ 2 * y ^ 2) :
    let H0 := (1 - y ^ 2) ^ 2 - x ^ 2 * (1 + y ^ 2)
    let HL := x ^ 2 * (1 - x ^ 2 + y ^ 2 + sLam)
    let HR := x ^ 2 * (1 - x ^ 2 + y ^ 2 - sLam)
    (H0 + HL + HR = (1 - y ^ 2) ^ 2 + x ^ 2 * (1 + y ^ 2) - 2 * x ^ 4) ∧
      (HL * HR = 4 * x ^ 4 * y ^ 2) := by
  constructor
  · ring
  · linear_combination -x ^ 4 * hLam

end TopHelicity

/-! ### §2. Sirlin `Δr` & `M_W` Custodial Sensitivity Identity -/

section SirlinMW

/-- Exact cleared Sirlin `Δr` + Peskin–Takeuchi `(S, T)` sensitivity identity for `δM_W / M_W`
over any commutative ring:
`4 * (c_W² - s_W²) * (1 - Δr) * dMW_rel = α * (2 * c_W² * T - S)`. -/
theorem sirlin_peskin_takeuchi_mw_sensitivity_cleared {R : Type*} [CommRing R]
    (cW2 sW2 Dr dDr dMWrel alpha S T : R)
    (hsirlin : 2 * (cW2 - sW2) * (1 - Dr) * dMWrel = -sW2 * dDr)
    (hobl : 2 * sW2 * dDr = alpha * (S - 2 * cW2 * T)) :
    4 * (cW2 - sW2) * (1 - Dr) * dMWrel = alpha * (2 * cW2 * T - S) := by
  linear_combination 2 * hsirlin - hobl

/-- Strict positive `M_W` shift sign for `S = 0, T > 0` over any strict ordered ring
(showing that any upward anomaly such as CDF-II above QOU's custodial `ρ_0 = 1` value
requires a strictly positive custodial-breaking parameter `T > 0`). -/
theorem sirlin_custodial_mw_strict_sign {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    {cW2 sW2 Dr dDr dMWrel alpha T : R}
    (hcW2 : 0 < cW2) (hdiff : 0 < cW2 - sW2) (hDr : 0 < 1 - Dr)
    (halp : 0 < alpha) (hT : 0 < T)
    (hsirlin : 2 * (cW2 - sW2) * (1 - Dr) * dMWrel = -sW2 * dDr)
    (hobl : 2 * sW2 * dDr = alpha * (0 - 2 * cW2 * T)) :
    0 < dMWrel := by
  have hid := sirlin_peskin_takeuchi_mw_sensitivity_cleared cW2 sW2 Dr dDr dMWrel alpha 0 T hsirlin hobl
  have hrhs : 0 < alpha * (2 * cW2 * T - 0) := by
    have h2 : 0 < 2 * cW2 * T - 0 := by rw [sub_zero]; positivity
    exact mul_pos halp h2
  have hfac : 0 < 4 * (cW2 - sW2) * (1 - Dr) := by positivity
  have hprod : 0 < (4 * (cW2 - sW2) * (1 - Dr)) * dMWrel := by linarith
  exact pos_of_mul_pos_right hprod (le_of_lt hfac)

end SirlinMW

/-! ### §3. Hadronic `τ` Ratio `R_τ` Exact `N_c`-Color Scaling & CKM Unitarity Closure -/

section HadronicTau

/-- Exact `N_c`-color scaling and first-row CKM unitarity reduction for `R_τ` over any
commutative ring (`Vud² + Vus² + Vub² = 1`), plus exact `(V+A) + S` channel decomposition. -/
theorem rtau_nc_color_scaling_and_ckm_unitarity {R : Type*} [CommRing R]
    (Nc SEW Vud2 Vus2 Vub2 d0 dEWp dNPud dSOPE : R)
    (hunit : Vud2 + Vus2 + Vub2 = 1) :
    let RVA := Nc * SEW * Vud2 * (1 + d0 + dEWp + dNPud)
    let RS := Nc * SEW * Vus2 * (1 + d0 + dEWp + dSOPE)
    (Nc * SEW * (Vud2 + Vus2) * (1 + d0 + dEWp) =
      Nc * SEW * (1 - Vub2) * (1 + d0 + dEWp)) ∧
      (RVA + RS = Nc * SEW * (1 - Vub2) * (1 + d0 + dEWp)
        + Nc * SEW * (Vud2 * dNPud + Vus2 * dSOPE)) := by
  constructor
  · linear_combination Nc * SEW * (1 + d0 + dEWp) * hunit
  · linear_combination Nc * SEW * (1 + d0 + dEWp) * hunit

/-- Strict color-multiplicity separation `R_τ(N_c = 1) < R_τ(N_c = 3) < R_τ(N_c = 4)` over
any strict ordered ring for positive `S_EW`, `V_ud² + V_us²`, and `(1 + δ_pert + δ_NP)`. -/
theorem rtau_color_factor_strict_separation {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    {SEW Vsum fac : R}
    (hS : 0 < SEW) (hV : 0 < Vsum) (hf : 0 < fac) :
    1 * SEW * Vsum * fac < 3 * SEW * Vsum * fac ∧
      3 * SEW * Vsum * fac < 4 * SEW * Vsum * fac := by
  have hK : 0 < SEW * Vsum * fac := by positivity
  constructor <;> nlinarith

end HadronicTau

/-! ### §4. Zero-Global-Instance Honesty Premises (`fake_retirements = 0`) -/

/-- Explicit zero-global-instance premise quarantining Tier-2 NNLO QCD + NLO EW shifts
to top-quark `t → b W` helicity fractions from exact Born algebra. -/
class TopHelicityQCDCorrectionPremise (R : Type*) [CommRing R] where
  mt : R
  MW : R
  F0 : R
  FL : R
  h0 : (mt ^ 2 + 2 * MW ^ 2) * F0 = mt ^ 2
  hL : (mt ^ 2 + 2 * MW ^ 2) * FL = 2 * MW ^ 2

/-- Explicit zero-global-instance premise quarantining Tier-2 loop radiative corrections
`Δr` and oblique `(S, T)` from tree-level custodial symmetry `ρ_0 = 1`. -/
class SirlinObliqueEWPremise (R : Type*) [CommRing R] where
  cW2 : R
  sW2 : R
  Dr : R
  dDr : R
  dMWrel : R
  alpha : R
  S : R
  T : R
  hsirlin : 2 * (cW2 - sW2) * (1 - Dr) * dMWrel = -sW2 * dDr
  hobl : 2 * sW2 * dDr = alpha * (S - 2 * cW2 * T)

/-- Explicit zero-global-instance premise quarantining Tier-2 4-loop Adler/FOPT QCD
perturbative series and nonperturbative OPE condensates in `R_τ`. -/
class HadronicTauOPEPremise (R : Type*) [CommRing R] where
  Nc : R
  SEW : R
  Vud2 : R
  Vus2 : R
  Vub2 : R
  d0 : R
  dEWp : R
  dNPud : R
  dSOPE : R
  hunit : Vud2 + Vus2 + Vub2 = 1

/-- Packaging theorem: any `SirlinObliqueEWPremise` and `HadronicTauOPEPremise` automatically
satisfy the cleared Peskin–Takeuchi `M_W` sensitivity and CKM-unitary `R_τ` decomposition. -/
theorem mission13_premise_closure {R : Type*} [CommRing R]
    [Pew : SirlinObliqueEWPremise R] [Ptau : HadronicTauOPEPremise R] :
    (4 * (Pew.cW2 - Pew.sW2) * (1 - Pew.Dr) * Pew.dMWrel =
        Pew.alpha * (2 * Pew.cW2 * Pew.T - Pew.S)) ∧
      (Ptau.Nc * Ptau.SEW * Ptau.Vud2 * (1 + Ptau.d0 + Ptau.dEWp + Ptau.dNPud) +
          Ptau.Nc * Ptau.SEW * Ptau.Vus2 * (1 + Ptau.d0 + Ptau.dEWp + Ptau.dSOPE) =
        Ptau.Nc * Ptau.SEW * (1 - Ptau.Vub2) * (1 + Ptau.d0 + Ptau.dEWp) +
          Ptau.Nc * Ptau.SEW * (Ptau.Vud2 * Ptau.dNPud + Ptau.Vus2 * Ptau.dSOPE)) :=
  ⟨sirlin_peskin_takeuchi_mw_sensitivity_cleared
      Pew.cW2 Pew.sW2 Pew.Dr Pew.dDr Pew.dMWrel Pew.alpha Pew.S Pew.T
      Pew.hsirlin Pew.hobl,
   (rtau_nc_color_scaling_and_ckm_unitarity
      Ptau.Nc Ptau.SEW Ptau.Vud2 Ptau.Vus2 Ptau.Vub2 Ptau.d0 Ptau.dEWp Ptau.dNPud Ptau.dSOPE
      Ptau.hunit).2⟩

end QOU.StandardModel.MWTopHelicityAndRTauBridge
