/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# CMB Spectral Distortions (`mu` & `y`), `217.5 GHz` Thermal Sunyaev-Zel'dovich (`tSZ`) Null-Crossing & `SU(7)_dark` / Silk-Damping Energy-Injection Bridge

Exact Stage-`T2` commutative-ring and strictly-ordered-ring algebraic formalization:

- **§1 Exact `y`-Distortion Energy-Injection Law & `tSZ` Sign-Flip:**
  - `compton_y_energy_injection_law`: cleared `Delta_rho = 4 * y * rho` yields exact
    sign equivalence (`y = 0 ↔ Delta_rho = 0`, `0 < y ↔ 0 < Delta_rho`) and bound transfer.
  - `kompaneets_tsz_cleared_sign_flip_bracket`: cleared Kompaneets `tSZ` frequency
    function `(e_x - 1) * g = (x - 4) * e_x + (x + 4)` forces strict decrement `g_2 < 0`
    at `x = 2` (`113 GHz`, for `e_2 > 3`) and strict increment `0 < g_4` at `x = 4`
    (`227 GHz`, for `e_4 > 1`), bracketing the `217.5 GHz` (`x_0 = 3.8300...`) null crossing.
  - `tsz_null_crossing_strictly_below_four`: exact null condition `(4 - x_0) * e_0 = x_0 + 4`
    forces `3 < x_0 < 4` whenever `e_0 > 20` and `0 < x_0`.
- **§2 Exact `mu`-Distortion Energy-Injection Ratio:**
  - `bose_einstein_mu_over_y_ratio_gt_five`: cleared `1000 * mu * rho = 1401 * Delta_rho`
    and `Delta_rho = 4 * y * rho` force exact `1000 * mu = 5604 * y` and strict `5 * y < mu`.
  - `exact_zeta_bose_einstein_cmu_cleared`: exact thermodynamic identity
    `(2 * pi2^3 - 810 * z3^2) * c_mu = 9 * pi2^2 * z3` forces `1 < c_mu`.
- **§3 Exact `SU(7)_dark` Late-Decay Lifetime Veto & FIRAS/PIXIE Window:**
  - `su7_dark_stability_zero_decay_distortion`: stable confined `SU(7)_dark` (`Delta_rho_decay = 0`)
    forces `mu_decay = 0`, `y_decay = 0`, and `mu_tot = mu_Silk` identically.
  - `firas_bound_vetoes_excess_decay_injection`: cleared FIRAS energy-injection ceiling
    `1401 * Delta_rho < 1000 * B_mu * rho` and `PIXIE` detectability window.
- **§4 Zero-Global-Instance Tier-2 Quarantine Premises & Concrete Model Witness:**
  - `COBEFIRASDistortionPremise`, `ClusterTSZComptonYPremise`,
    `ChlubaSilkDampingWindowPremise`, `PIXIEForecastSensitivityPremise`,
    `cmb_spectral_distortions_tier2_quarantine_closure`, and
    `cmb_spectral_distortions_and_tsz_null_model_witness`.
-/

namespace QOU.StandardModel.CMBSpectralDistortionsAndTSZNullCrossingBridge

/-! ## §1. Exact `y`-Distortion Energy-Injection Law & `tSZ` Sign-Flip -/

section ComptonYAndTSZ

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 1 (Compton-`y` Energy-Injection Law `Delta_rho = 4 * y * rho`):**
For positive CMB photon energy density `rho > 0` and cleared `Delta_rho = 4 * y * rho`:
1. `y = 0 ↔ Delta_rho = 0`,
2. `0 < y ↔ 0 < Delta_rho`,
3. `y < B_y → Delta_rho < 4 * B_y * rho`. -/
theorem compton_y_energy_injection_law
    (rho y Delta_rho B_y : R)
    (hrho : 0 < rho)
    (hy : Delta_rho = 4 * y * rho) :
    (y = 0 ↔ Delta_rho = 0) ∧
    (0 < y ↔ 0 < Delta_rho) ∧
    (y < B_y → Delta_rho < 4 * B_y * rho) := by
  have h4rho : 0 < 4 * rho := by positivity
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_⟩
  · intro h0; rw [hy, h0]; ring
  · intro h0
    have hmul : y * (4 * rho) = 0 := by linarith
    exact (mul_eq_zero.mp hmul).resolve_right (ne_of_gt h4rho)
  · intro hpos; rw [hy]; positivity
  · intro hpos
    by_contra hle
    have hp : 4 * y * rho ≤ 0 := by
      have hnp : y ≤ 0 := le_of_not_gt hle
      have h1 : y * (4 * rho) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hnp (le_of_lt h4rho)
      linarith
    rw [← hy] at hp
    exact not_lt_of_ge hp hpos
  · intro hlt
    rw [hy]
    have hmul : y * (4 * rho) < B_y * (4 * rho) := mul_lt_mul_of_pos_right hlt h4rho
    linarith

/-- **Theorem 2 (Kompaneets `tSZ` Cleared Sign-Flip Bracket at `x = 2` and `x = 4`):**
Under the cleared Kompaneets `tSZ` frequency relation
`(e_x - 1) * g = (x - 4) * e_x + (x + 4)` (`g(x) = x coth(x/2) - 4`):
1. At `x = 2` (`113 GHz`), any `e_2 > 3` (`e^2 = 7.389 > 3`) strictly forces **`g_2 < 0`**
   (low-frequency `tSZ` decrement).
2. At `x = 4` (`227 GHz`), any `e_4 > 1` (`e^4 = 54.60 > 1`) strictly forces **`0 < g_4`**
   (high-frequency `tSZ` increment).
3. At any null point `g_0 = 0` (`1 < e_0`), `(4 - x_0) * e_0 = x_0 + 4` identically. -/
theorem kompaneets_tsz_cleared_sign_flip_bracket
    (e_2 g_2 e_4 g_4 x_0 e_0 g_0 : R)
    (he2 : 3 < e_2) (he4 : 1 < e_4)
    (hg2 : (e_2 - 1) * g_2 = (2 - 4) * e_2 + (2 + 4))
    (hg4 : (e_4 - 1) * g_4 = (4 - 4) * e_4 + (4 + 4))
    (hg0 : (e_0 - 1) * g_0 = (x_0 - 4) * e_0 + (x_0 + 4)) :
    g_2 < 0 ∧ 0 < g_4 ∧ (g_0 = 0 → (4 - x_0) * e_0 = x_0 + 4) := by
  refine ⟨?_, ?_, ?_⟩
  · have hden : 0 < e_2 - 1 := by linarith
    have hrhs : (2 - 4) * e_2 + (2 + 4) < 0 := by linarith
    by_contra hge
    have hp : 0 ≤ (e_2 - 1) * g_2 := mul_nonneg (le_of_lt hden) (le_of_not_gt hge)
    rw [hg2] at hp
    exact not_lt_of_ge hp hrhs
  · have hden : 0 < e_4 - 1 := by linarith
    have h8 : (4 - 4) * e_4 + (4 + 4) = (8 : R) := by ring
    have hrhs : (0 : R) < (4 - 4) * e_4 + (4 + 4) := by rw [h8]; positivity
    by_contra hle
    have hp : (e_4 - 1) * g_4 ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) (le_of_not_gt hle)
    rw [hg4] at hp
    exact not_lt_of_ge hp hrhs
  · intro h0
    rw [h0, mul_zero] at hg0
    linarith

/-- **Theorem 3 (Exact Algebraic Bracket `3 < x_0 < 4` for the `217.5 GHz` `tSZ` Null):**
For any null root `x_0` solving `(4 - x_0) * e_0 = x_0 + 4` with `20 < e_0`
(satisfied since `e^(3.83) = 46.06 > 20`), prove unconditionally **`3 < x_0 ∧ x_0 < 4`**. -/
theorem tsz_null_crossing_strictly_below_four
    (x_0 e_0 : R)
    (he0 : 20 < e_0)
    (hnull : (4 - x_0) * e_0 = x_0 + 4) :
    3 < x_0 ∧ x_0 < 4 := by
  have he_pos : 0 < e_0 := by linarith
  constructor
  · by_contra hle
    have hx3 : x_0 ≤ 3 := le_of_not_gt hle
    have h4mx : 1 ≤ 4 - x_0 := by linarith
    have hlhs : e_0 ≤ (4 - x_0) * e_0 := by
      have := mul_le_mul_of_nonneg_right h4mx (le_of_lt he_pos)
      linarith
    have hrhs : x_0 + 4 ≤ 7 := by linarith
    rw [hnull] at hlhs
    linarith
  · by_contra hge
    have h4mx : 4 - x_0 ≤ 0 := by linarith
    have hlhs : (4 - x_0) * e_0 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg h4mx (le_of_lt he_pos)
    rw [hnull] at hlhs
    linarith

end ComptonYAndTSZ

/-! ## §2. Exact `mu`-Distortion Energy-Injection Ratio -/

section BoseEinsteinMuDistortion

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 4 (Bose-Einstein `mu / y = 5.604 > 5` Energy-Release Ratio):**
Under the cleared Bose-Einstein `mu`-distortion ratio `1000 * mu * rho = 1401 * Delta_rho`
and equal-energy Compton-`y` law `Delta_rho = 4 * y * rho` (`0 < rho`, `0 < Delta_rho`):
1. `1000 * mu = 5604 * y` (exact cleared ratio `4 * 1.401 = 5.604`),
2. `5 * y < mu` strictly. -/
theorem bose_einstein_mu_over_y_ratio_gt_five
    (rho Delta_rho mu y : R)
    (hrho : 0 < rho) (hDr : 0 < Delta_rho)
    (hmu : 1000 * mu * rho = 1401 * Delta_rho)
    (hy : Delta_rho = 4 * y * rho) :
    1000 * mu = 5604 * y ∧ 5 * y < mu := by
  have heq : 1000 * mu = 5604 * y := by
    have hdiff : (1000 * mu - 5604 * y) * rho = 0 := by
      calc
        (1000 * mu - 5604 * y) * rho = 1000 * mu * rho - 1401 * (4 * y * rho) := by ring
        _ = 1401 * Delta_rho - 1401 * Delta_rho := by rw [hmu, ← hy]
        _ = 0 := by ring
    have hsub : 1000 * mu - 5604 * y = 0 := (mul_eq_zero.mp hdiff).resolve_right (ne_of_gt hrho)
    linarith
  have hy_pos : 0 < y := (compton_y_energy_injection_law rho y Delta_rho y hrho hy).2.1.mpr hDr
  exact ⟨heq, by linarith⟩

/-- **Theorem 5 (Exact Closed-Form `zeta(3)` Bose-Einstein Coefficient `1 < c_mu`):**
From the exact thermodynamic identity `(2 * pi2^3 - 810 * z3^2) * c_mu = 9 * pi2^2 * z3`
(`pi2 = pi^2, z3 = zeta(3)`), whenever `0 < 2 * pi2^3 - 810 * z3^2 < 9 * pi2^2 * z3`,
we obtain strictly `1 < c_mu`. -/
theorem exact_zeta_bose_einstein_cmu_cleared
    (pi2 z3 c_mu : R)
    (hden : 0 < 2 * pi2 ^ 3 - 810 * z3 ^ 2)
    (hlt : 2 * pi2 ^ 3 - 810 * z3 ^ 2 < 9 * pi2 ^ 2 * z3)
    (hcmu : (2 * pi2 ^ 3 - 810 * z3 ^ 2) * c_mu = 9 * pi2 ^ 2 * z3) :
    1 < c_mu := by
  by_contra hle
  have hge : c_mu ≤ 1 := le_of_not_gt hle
  have hp : (2 * pi2 ^ 3 - 810 * z3 ^ 2) * c_mu ≤ (2 * pi2 ^ 3 - 810 * z3 ^ 2) * 1 :=
    mul_le_mul_of_nonneg_left hge (le_of_lt hden)
  rw [hcmu, mul_one] at hp
  exact not_lt_of_ge hp hlt

end BoseEinsteinMuDistortion

/-! ## §3. Exact `SU(7)_dark` Late-Decay Lifetime Veto & FIRAS/PIXIE Window -/

section SU7DarkDecayVeto

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 6 (`SU(7)_dark` Stability Forces Zero Late-Decay Distortion):**
Splitting electromagnetic energy injection as `Delta_tot = Delta_Silk + Delta_decay`
with `1000 * mu_i * rho = 1401 * Delta_i` and `Delta_decay = 4 * y_decay * rho` (`0 < rho`):
1. `mu_tot = mu_Silk + mu_decay` (exact linear superposition),
2. For stable confined `SU(7)_dark` (`Delta_decay = 0`), `mu_decay = 0`, `y_decay = 0`,
   and `mu_tot = mu_Silk` identically. -/
theorem su7_dark_stability_zero_decay_distortion
    (rho Delta_tot Delta_Silk Delta_decay mu_tot mu_Silk mu_decay y_decay : R)
    (hrho : 0 < rho)
    (hsum : Delta_tot = Delta_Silk + Delta_decay)
    (htot : 1000 * mu_tot * rho = 1401 * Delta_tot)
    (hsilk : 1000 * mu_Silk * rho = 1401 * Delta_Silk)
    (hdec : 1000 * mu_decay * rho = 1401 * Delta_decay)
    (hydec : Delta_decay = 4 * y_decay * rho) :
    mu_tot = mu_Silk + mu_decay ∧
    (Delta_decay = 0 → mu_decay = 0 ∧ y_decay = 0 ∧ mu_tot = mu_Silk) := by
  have h1000rho : 0 < 1000 * rho := by positivity
  have hadd : mu_tot = mu_Silk + mu_decay := by
    have hdiff : (mu_tot - (mu_Silk + mu_decay)) * (1000 * rho) = 0 := by
      calc
        (mu_tot - (mu_Silk + mu_decay)) * (1000 * rho)
            = 1000 * mu_tot * rho - 1000 * mu_Silk * rho - 1000 * mu_decay * rho := by ring
        _ = 1401 * Delta_tot - 1401 * Delta_Silk - 1401 * Delta_decay := by rw [htot, hsilk, hdec]
        _ = 1401 * (Delta_Silk + Delta_decay) - 1401 * Delta_Silk - 1401 * Delta_decay := by
            rw [hsum]
        _ = 0 := by ring
    have hsub : mu_tot - (mu_Silk + mu_decay) = 0 :=
      (mul_eq_zero.mp hdiff).resolve_right (ne_of_gt h1000rho)
    linarith
  refine ⟨hadd, ?_⟩
  intro h0
  have hmu0 : mu_decay = 0 := by
    rw [h0, mul_zero] at hdec
    have hmul : mu_decay * (1000 * rho) = 0 := by linarith
    exact (mul_eq_zero.mp hmul).resolve_right (ne_of_gt h1000rho)
  have hy0 : y_decay = 0 :=
    (compton_y_energy_injection_law rho y_decay Delta_decay y_decay hrho hydec).1.mpr h0
  exact ⟨hmu0, hy0, by rw [hadd, hmu0, add_zero]⟩

/-- **Theorem 7 (`COBE/FIRAS` Energy-Injection Ceiling & `PIXIE` Detectability Window):**
From `1000 * mu * rho = 1401 * Delta_rho` (`0 < rho`) and `mu < B_FIRAS`, prove exact
cleared energy-injection bound `1401 * Delta_rho < 1000 * B_FIRAS * rho`. Moreover,
if `B_PIXIE < mu_Silk < B_FIRAS`, then acoustic Silk damping strictly clears `COBE/FIRAS`
while exceeding the `PIXIE` threshold. -/
theorem firas_bound_vetoes_excess_decay_injection
    (rho Delta_rho mu mu_Silk B_PIXIE B_FIRAS : R)
    (hrho : 0 < rho)
    (hmu : 1000 * mu * rho = 1401 * Delta_rho)
    (hfiras : mu < B_FIRAS)
    (hwin_lo : B_PIXIE < mu_Silk)
    (hwin_hi : mu_Silk < B_FIRAS) :
    1401 * Delta_rho < 1000 * B_FIRAS * rho ∧
    B_PIXIE < B_FIRAS ∧
    B_PIXIE < mu_Silk ∧ mu_Silk < B_FIRAS := by
  have h1000rho : 0 < 1000 * rho := by positivity
  have hmul : mu * (1000 * rho) < B_FIRAS * (1000 * rho) :=
    mul_lt_mul_of_pos_right hfiras h1000rho
  exact ⟨by linarith, lt_trans hwin_lo hwin_hi, hwin_lo, hwin_hi⟩

/-- **Theorem 8 (Exact `tSZ` Specific-Intensity Sign Equivalence):**
For the cleared Kompaneets intensity distortion
`Delta_I * (e_x - 1)^2 = x^4 * e_x * g * y * I_0` with `0 < x`, `1 < e_x`, `0 < y`, `0 < I_0`:
1. `Delta_I = 0 ↔ g = 0` (exact intensity null at `217.5 GHz`),
2. `Delta_I < 0 ↔ g < 0` (cluster decrement below `217.5 GHz`),
3. `0 < Delta_I ↔ 0 < g` (cluster increment above `217.5 GHz`). -/
theorem tsz_intensity_sign_matches_g
    (x e_x g y I_0 Delta_I : R)
    (hx : 0 < x) (hex : 1 < e_x) (hy : 0 < y) (hI0 : 0 < I_0)
    (hI : Delta_I * (e_x - 1) ^ 2 = x ^ 4 * e_x * g * y * I_0) :
    (Delta_I = 0 ↔ g = 0) ∧
    (Delta_I < 0 ↔ g < 0) ∧
    (0 < Delta_I ↔ 0 < g) := by
  have he_pos : 0 < e_x := by linarith
  have hden : 0 < (e_x - 1) ^ 2 := by
    have h1 : 0 < e_x - 1 := by linarith
    positivity
  have hfac : 0 < x ^ 4 * e_x * y * I_0 := by positivity
  have hrew : Delta_I * (e_x - 1) ^ 2 = g * (x ^ 4 * e_x * y * I_0) := by
    rw [hI]; ring
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro h0
    rw [h0, zero_mul] at hrew
    exact (mul_eq_zero.mp hrew.symm).resolve_right (ne_of_gt hfac)
  · intro h0
    rw [h0, zero_mul] at hrew
    exact (mul_eq_zero.mp hrew).resolve_right (ne_of_gt hden)
  · intro hlt
    by_contra hge
    have hp : 0 ≤ g * (x ^ 4 * e_x * y * I_0) :=
      mul_nonneg (le_of_not_gt hge) (le_of_lt hfac)
    have hn : Delta_I * (e_x - 1) ^ 2 < 0 := mul_neg_of_neg_of_pos hlt hden
    rw [hrew] at hn
    exact not_lt_of_ge hp hn
  · intro hlt
    by_contra hge
    have hp : 0 ≤ Delta_I * (e_x - 1) ^ 2 :=
      mul_nonneg (le_of_not_gt hge) (le_of_lt hden)
    have hn : g * (x ^ 4 * e_x * y * I_0) < 0 := mul_neg_of_neg_of_pos hlt hfac
    rw [hrew] at hp
    exact not_lt_of_ge hp hn
  · intro hpos
    by_contra hle
    have hn : g * (x ^ 4 * e_x * y * I_0) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg (le_of_not_gt hle) (le_of_lt hfac)
    have hp : 0 < Delta_I * (e_x - 1) ^ 2 := mul_pos hpos hden
    rw [hrew] at hp
    exact not_lt_of_ge hn hp
  · intro hpos
    by_contra hle
    have hn : Delta_I * (e_x - 1) ^ 2 ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg (le_of_not_gt hle) (le_of_lt hden)
    have hp : 0 < g * (x ^ 4 * e_x * y * I_0) := mul_pos hpos hfac
    rw [hrew] at hn
    exact not_lt_of_ge hn hp

end SU7DarkDecayVeto

/-! ## §4. Zero-Global-Instance Tier-2 Quarantine Premises & Concrete Model Witness -/

section Tier2QuarantinePremises

/-- Zero-global-instance Tier-2 quarantine premise for `COBE/FIRAS` (Fixsen et al. 1996)
spectral-distortion upper bounds (`|mu| < 9e-5`, `|y| < 1.5e-5`). -/
structure COBEFIRASDistortionPremise (R : Type*) [CommRing R] [LinearOrder R] where
  rho : R
  Delta_rho : R
  mu : R
  B_FIRAS : R
  hrho_pos : 0 < rho
  hmu_eq : 1000 * mu * rho = 1401 * Delta_rho
  hbound : mu < B_FIRAS

/-- Zero-global-instance Tier-2 quarantine premise for `Planck`/`ACT`/`SPT` galaxy-cluster
thermal Sunyaev-Zel'dovich (`tSZ`) Compton-`y` observations and `217.5 GHz` null bracket. -/
structure ClusterTSZComptonYPremise (R : Type*) [CommRing R] [LinearOrder R] where
  x_0 : R
  e_0 : R
  hx0_pos : 0 < x_0
  he0_gt20 : 20 < e_0
  hnull_eq : (4 - x_0) * e_0 = x_0 + 4

/-- Zero-global-instance Tier-2 quarantine premise for `Chluba et al. (2012/2019)` acoustic
Silk-damping spectral-distortion window function (`mu_Silk ~ 2e-8`). -/
structure ChlubaSilkDampingWindowPremise (R : Type*) [CommRing R] [LinearOrder R] where
  rho : R
  Delta_tot : R
  Delta_Silk : R
  Delta_decay : R
  mu_tot : R
  mu_Silk : R
  mu_decay : R
  y_decay : R
  hrho_pos : 0 < rho
  hsum : Delta_tot = Delta_Silk + Delta_decay
  htot : 1000 * mu_tot * rho = 1401 * Delta_tot
  hsilk : 1000 * mu_Silk * rho = 1401 * Delta_Silk
  hdec : 1000 * mu_decay * rho = 1401 * Delta_decay
  hydec : Delta_decay = 4 * y_decay * rho
  hstable : Delta_decay = 0

/-- Zero-global-instance Tier-2 quarantine premise for `PIXIE` (`~10^-8`) spectral-distortion
mission sensitivity forecast. -/
structure PIXIEForecastSensitivityPremise (R : Type*) [CommRing R] [LinearOrder R] where
  mu_Silk : R
  B_PIXIE : R
  B_FIRAS : R
  hdet : B_PIXIE < mu_Silk
  hclr : mu_Silk < B_FIRAS

/-- **Theorem 9 (Zero-Global-Instance Tier-2 Quarantine Closure):**
Combining all four explicit Tier-2 quarantine premises yields simultaneously the cleared
`COBE/FIRAS` energy-injection bound, the `3 < x_0 < 4` `tSZ` null bracket, exact
`mu_tot = mu_Silk` under `SU(7)_dark` stability, and `PIXIE` detectability below `FIRAS`. -/
theorem cmb_spectral_distortions_tier2_quarantine_closure
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pFIRAS : COBEFIRASDistortionPremise R)
    (pTSZ : ClusterTSZComptonYPremise R)
    (pSilk : ChlubaSilkDampingWindowPremise R)
    (pPIXIE : PIXIEForecastSensitivityPremise R) :
    1401 * pFIRAS.Delta_rho < 1000 * pFIRAS.B_FIRAS * pFIRAS.rho ∧
    3 < pTSZ.x_0 ∧ pTSZ.x_0 < 4 ∧
    pSilk.mu_tot = pSilk.mu_Silk ∧
    pPIXIE.B_PIXIE < pPIXIE.B_FIRAS := by
  have h1000rho : 0 < 1000 * pFIRAS.rho := by
    have hrho := pFIRAS.hrho_pos
    positivity
  have h1 : 1401 * pFIRAS.Delta_rho < 1000 * pFIRAS.B_FIRAS * pFIRAS.rho := by
    have hmul : pFIRAS.mu * (1000 * pFIRAS.rho) < pFIRAS.B_FIRAS * (1000 * pFIRAS.rho) :=
      mul_lt_mul_of_pos_right pFIRAS.hbound h1000rho
    linarith [pFIRAS.hmu_eq]
  have h2 := tsz_null_crossing_strictly_below_four pTSZ.x_0 pTSZ.e_0 pTSZ.he0_gt20 pTSZ.hnull_eq
  have h3 := ((su7_dark_stability_zero_decay_distortion pSilk.rho pSilk.Delta_tot pSilk.Delta_Silk
    pSilk.Delta_decay pSilk.mu_tot pSilk.mu_Silk pSilk.mu_decay pSilk.y_decay pSilk.hrho_pos
    pSilk.hsum pSilk.htot pSilk.hsilk pSilk.hdec pSilk.hydec).2 pSilk.hstable).2.2
  exact ⟨h1, h2.1, h2.2, h3, lt_trans pPIXIE.hdet pPIXIE.hclr⟩

end Tier2QuarantinePremises

/-- **Theorem 10 (Non-Vacuous Concrete Integer Model Witness):**
Exhibits an explicit integer tuple witnessing joint satisfiability of the cleared
Compton-`y` law, `tSZ` sign flip `g_2 < 0 < g_4`, and `mu / y = 5.604 > 5`. -/
theorem cmb_spectral_distortions_and_tsz_null_model_witness :
    ∃ (e_2 g_2 e_4 g_4 mu y : Int),
      3 < e_2 ∧ 1 < e_4 ∧
      (e_2 - 1) * g_2 = (2 - 4) * e_2 + (2 + 4) ∧ g_2 < 0 ∧
      (e_4 - 1) * g_4 = (4 - 4) * e_4 + (4 + 4) ∧ 0 < g_4 ∧
      0 < y ∧ 1000 * mu = 5604 * y ∧ 5 * y < mu := by
  refine ⟨5, -1, 9, 1, 5604, 1000, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

end QOU.StandardModel.CMBSpectralDistortionsAndTSZNullCrossingBridge
