/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Cosmic Birefringence (`C_ell^{EB}` Parity Rotation `beta`), Exact `2 x 2` Faraday (`lambda^2`) vs. Achromatic (`lambda^0`) Separation, & Axion-Free `beta = 0` Falsification Bridge

Exact Stage-`T2` commutative-ring and strictly-ordered-ring algebraic formalization:

- **§1 Exact Stokes `(Q, U)` & `(E, B)` Rotation Identities:**
  - `stokes_rotation_preserves_polarization_intensity`: `Q'^2 + U'^2 = Q^2 + U^2` for `c^2 + s^2 = 1`.
  - `eb_rotation_power_spectra_identities`: exact power-spectrum trace conservation
    `C_EE' + C_BB' = C_EE + C_BB`, rotational invariant
    `(C_EE' - C_BB')^2 + 4 C_EB'^2 = (C_EE - C_BB)^2 + 4 C_EB^2`, and parity-odd cross-spectrum
    generation `C_EB' = c * s * (C_EE - C_BB)` when primordial `C_EB = 0`.
  - `eb_cross_spectrum_vanishing_and_sign_theorem`: `sin4b = 0 → C_EB' = 0`,
    `0 < sin4b ∧ C_BB < C_EE → 0 < C_EB'`, and `sin4b ≠ 0 ∧ C_EE ≠ C_BB → C_EB' ≠ 0`.
- **§2 Exact `2 x 2` Achromatic Birefringence (`lambda^0`) vs. Faraday (`lambda^2`) Separation:**
  - `faraday_vs_birefringence_cramer_inversion`: exact cleared Cramer inversion
    `(lam2_sq - lam1_sq) * beta = lam2_sq * dpsi_1 - lam1_sq * dpsi_2` and
    `(lam2_sq - lam1_sq) * RM = dpsi_2 - dpsi_1`, plus strict uniqueness for `lam1_sq < lam2_sq`.
  - `pure_faraday_and_achromatic_discriminators`: pure Faraday (`beta = 0`) locks
    `lam2_sq * dpsi_1 = lam1_sq * dpsi_2`; pure cosmic birefringence (`RM = 0`) locks
    `dpsi_1 = dpsi_2 = beta`; positive `RM` strictly increases rotation at longer wavelength.
- **§3 Exact Chern-Simons Axion-Free Null Lock & Falsification Condition:**
  - `chern_simons_axion_free_null_lock`: `2 * beta = g_agg * Delta_phi` locks `beta = 0` under
    QOU's real-`q` axion-free closure (`g_agg = 0`), and any confirmed `beta ≠ 0` strictly
    demands both `g_agg ≠ 0` and `Delta_phi ≠ 0`.
  - `instrumental_miscalibration_self_calibration_and_dust_bias`: exact cancellation of
    instrumental miscalibration `alpha_inst` via Galactic dust self-calibration (`beta = psi_obs - psi_dust`),
    and exact linear bias `beta_inf = beta - gamma_dust` from unmodeled intrinsic dust `EB`.
  - `five_sigma_falsification_threshold`: exact `5 * sigma_beta < beta_obs` falsifier against `beta_QOU = 0`.
- **§4 Zero-Global-Instance Tier-2 Quarantine Premises & Concrete Model Witness:**
  - `MinamiKomatsu2020Premise`, `EskiltKomatsu2022Premise`,
    `GalacticDustCalibrationSystematicPremise`, `LiteBIRDSOCMBS4ForecastPremise`,
    `cosmic_birefringence_tier2_quarantine_closure`, and
    `cosmic_birefringence_and_faraday_model_witness`.
-/

namespace QOU.StandardModel.CosmicBirefringenceFaradaySeparationAndParityBridge

/-! ## §1. Exact Stokes `(Q, U)` & `(E, B)` Rotation Identities -/

section StokesAndEBRotation

variable {R : Type*} [CommRing R]

/-- **Theorem 1 (Stokes `(Q, U)` Polarization Intensity Invariance):**
Under a uniform polarization rotation by angle `beta` (`c = cos(2 beta), s = sin(2 beta)` with
`c^2 + s^2 = 1`), `Q' = c * Q - s * U` and `U' = s * Q + c * U` preserve total linear
polarization intensity `Q'^2 + U'^2 = Q^2 + U^2` identically over any `[CommRing R]`. -/
theorem stokes_rotation_preserves_polarization_intensity
    (c s Q U Q' U' : R)
    (hcs : c ^ 2 + s ^ 2 = 1)
    (hQ : Q' = c * Q - s * U)
    (hU : U' = s * Q + c * U) :
    Q' ^ 2 + U' ^ 2 = Q ^ 2 + U ^ 2 := by
  rw [hQ, hU]
  calc
    (c * Q - s * U) ^ 2 + (s * Q + c * U) ^ 2
        = (c ^ 2 + s ^ 2) * (Q ^ 2 + U ^ 2) := by ring
    _ = 1 * (Q ^ 2 + U ^ 2) := by rw [hcs]
    _ = Q ^ 2 + U ^ 2 := by ring

/-- **Theorem 2 (Exact `(E, B)` Power-Spectrum Rotation, Trace Conservation & `C_EB` Generation):**
For rotated polarization power spectra (`c^2 + s^2 = 1`):
- `C_EE' = c^2 * C_EE + s^2 * C_BB - 2 * c * s * C_EB`,
- `C_BB' = s^2 * C_EE + c^2 * C_BB + 2 * c * s * C_EB`,
- `C_EB' = c * s * (C_EE - C_BB) + (c^2 - s^2) * C_EB`,
prove identically over any `[CommRing R]`:
1. Exact trace conservation: `C_EE' + C_BB' = C_EE + C_BB`,
2. Exact rotational invariant: `(C_EE' - C_BB')^2 + 4 * C_EB'^2 = (C_EE - C_BB)^2 + 4 * C_EB^2`,
3. When primordial `C_EB = 0`, `C_EB' = c * s * (C_EE - C_BB)` and
   `2 * C_EB' = (2 * c * s) * (C_EE - C_BB)`. -/
theorem eb_rotation_power_spectra_identities
    (c s C_EE C_BB C_EB C_EE' C_BB' C_EB' : R)
    (hcs : c ^ 2 + s ^ 2 = 1)
    (hEE : C_EE' = c ^ 2 * C_EE + s ^ 2 * C_BB - 2 * c * s * C_EB)
    (hBB : C_BB' = s ^ 2 * C_EE + c ^ 2 * C_BB + 2 * c * s * C_EB)
    (hEB : C_EB' = c * s * (C_EE - C_BB) + (c ^ 2 - s ^ 2) * C_EB) :
    C_EE' + C_BB' = C_EE + C_BB ∧
    (C_EE' - C_BB') ^ 2 + 4 * C_EB' ^ 2 = (C_EE - C_BB) ^ 2 + 4 * C_EB ^ 2 ∧
    (C_EB = 0 → C_EB' = c * s * (C_EE - C_BB) ∧ 2 * C_EB' = (2 * c * s) * (C_EE - C_BB)) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [hEE, hBB]
    calc
      (c ^ 2 * C_EE + s ^ 2 * C_BB - 2 * c * s * C_EB) +
          (s ^ 2 * C_EE + c ^ 2 * C_BB + 2 * c * s * C_EB)
          = (c ^ 2 + s ^ 2) * (C_EE + C_BB) := by ring
      _ = 1 * (C_EE + C_BB) := by rw [hcs]
      _ = C_EE + C_BB := by ring
  · rw [hEE, hBB, hEB]
    calc
      ((c ^ 2 * C_EE + s ^ 2 * C_BB - 2 * c * s * C_EB) -
          (s ^ 2 * C_EE + c ^ 2 * C_BB + 2 * c * s * C_EB)) ^ 2 +
          4 * (c * s * (C_EE - C_BB) + (c ^ 2 - s ^ 2) * C_EB) ^ 2
          = (c ^ 2 + s ^ 2) ^ 2 * ((C_EE - C_BB) ^ 2 + 4 * C_EB ^ 2) := by ring
      _ = 1 ^ 2 * ((C_EE - C_BB) ^ 2 + 4 * C_EB ^ 2) := by rw [hcs]
      _ = (C_EE - C_BB) ^ 2 + 4 * C_EB ^ 2 := by ring
  · intro h0
    rw [hEB, h0]
    constructor <;> ring

end StokesAndEBRotation

section EBOrderedSign

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 3 (`C_EB'` Parity Null & Non-Vanishing Sign Law):**
Under the cleared parity-odd generation law `2 * C_EB' = sin4b * (C_EE - C_BB)`
(with primordial `C_EB = 0`):
1. `sin4b = 0 → C_EB' = 0` (exact parity conservation at `beta = 0`),
2. `0 < sin4b ∧ C_BB < C_EE → 0 < C_EB'` (strictly positive `EB` spectrum when `E` dominates `B`),
3. `sin4b ≠ 0 ∧ C_EE ≠ C_BB → C_EB' ≠ 0` (strict non-vanishing whenever `beta` rotates and `C_EE ≠ C_BB`). -/
theorem eb_cross_spectrum_vanishing_and_sign_theorem
    (sin4b C_EE C_BB C_EB' : R)
    (hgen : 2 * C_EB' = sin4b * (C_EE - C_BB)) :
    (sin4b = 0 → C_EB' = 0) ∧
    (0 < sin4b → C_BB < C_EE → 0 < C_EB') ∧
    (sin4b ≠ 0 → C_EE ≠ C_BB → C_EB' ≠ 0) := by
  have h2 : (0 : R) < 2 := by positivity
  refine ⟨?_, ?_, ?_⟩
  · intro h0
    rw [h0, zero_mul] at hgen
    exact (mul_eq_zero.mp hgen).resolve_left (ne_of_gt h2)
  · intro hs hgt
    have hdiff : 0 < C_EE - C_BB := by linarith
    have hprod : 0 < sin4b * (C_EE - C_BB) := mul_pos hs hdiff
    linarith
  · intro hs hne hzero
    rw [hzero, mul_zero] at hgen
    have hsub : C_EE - C_BB = 0 := (mul_eq_zero.mp hgen.symm).resolve_left hs
    exact hne (sub_eq_zero.mp hsub)

end EBOrderedSign

/-! ## §2. Exact `2 x 2` Achromatic Birefringence (`lambda^0`) vs. Faraday (`lambda^2`) Separation -/

section FaradaySeparation

variable {R : Type*} [CommRing R]

/-- **Theorem 4 (Exact `2 x 2` Cleared Cramer Inversion of Birefringence vs. Faraday Rotation):**
From two frequency measurements `dpsi_1 = beta + RM * lam1_sq` and
`dpsi_2 = beta + RM * lam2_sq`:
1. `(lam2_sq - lam1_sq) * beta = lam2_sq * dpsi_1 - lam1_sq * dpsi_2`,
2. `(lam2_sq - lam1_sq) * RM = dpsi_2 - dpsi_1`,
3. Pure Faraday (`beta = 0`) forces `lam2_sq * dpsi_1 = lam1_sq * dpsi_2`,
4. Pure achromatic birefringence (`RM = 0`) forces `dpsi_1 = beta ∧ dpsi_2 = beta`. -/
theorem faraday_vs_birefringence_cramer_inversion
    (lam1_sq lam2_sq beta RM dpsi_1 dpsi_2 : R)
    (h1 : dpsi_1 = beta + RM * lam1_sq)
    (h2 : dpsi_2 = beta + RM * lam2_sq) :
    (lam2_sq - lam1_sq) * beta = lam2_sq * dpsi_1 - lam1_sq * dpsi_2 ∧
    (lam2_sq - lam1_sq) * RM = dpsi_2 - dpsi_1 ∧
    (beta = 0 → lam2_sq * dpsi_1 = lam1_sq * dpsi_2) ∧
    (RM = 0 → dpsi_1 = beta ∧ dpsi_2 = beta) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [h1, h2]; ring
  · rw [h1, h2]; ring
  · intro hb; rw [h1, h2, hb]; ring
  · intro hr; rw [h1, h2, hr]; constructor <;> ring

end FaradaySeparation

section FaradayOrderedUniqueness

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 5 (Strict Uniqueness & Wavelength Monotonicity of `2 x 2` Faraday Separation):**
For two strictly distinct wavelengths `lam1_sq < lam2_sq`:
1. Uniqueness: any `(beta', RM')` matching the same `(dpsi_1, dpsi_2)` satisfies
   `beta' = beta ∧ RM' = RM` identically,
2. Monotonicity: for positive Galactic rotation measure `0 < RM`, the lower-frequency
   (longer-wavelength) channel rotates strictly more: `dpsi_1 < dpsi_2`. -/
theorem faraday_separation_uniqueness_and_monotonicity
    (lam1_sq lam2_sq beta RM beta' RM' dpsi_1 dpsi_2 : R)
    (hlam : lam1_sq < lam2_sq)
    (h1 : dpsi_1 = beta + RM * lam1_sq)
    (h2 : dpsi_2 = beta + RM * lam2_sq)
    (h1' : dpsi_1 = beta' + RM' * lam1_sq)
    (h2' : dpsi_2 = beta' + RM' * lam2_sq) :
    (beta' = beta ∧ RM' = RM) ∧
    (0 < RM → dpsi_1 < dpsi_2) := by
  have hden : 0 < lam2_sq - lam1_sq := by linarith
  have hne : lam2_sq - lam1_sq ≠ 0 := ne_of_gt hden
  have hc1 := faraday_vs_birefringence_cramer_inversion lam1_sq lam2_sq beta RM dpsi_1 dpsi_2 h1 h2
  have hc2 := faraday_vs_birefringence_cramer_inversion lam1_sq lam2_sq beta' RM' dpsi_1 dpsi_2 h1' h2'
  have hbeta : beta' = beta := by
    have hmul : (lam2_sq - lam1_sq) * (beta' - beta) = 0 := by
      calc
        (lam2_sq - lam1_sq) * (beta' - beta)
            = (lam2_sq - lam1_sq) * beta' - (lam2_sq - lam1_sq) * beta := by ring
        _ = (lam2_sq * dpsi_1 - lam1_sq * dpsi_2) - (lam2_sq * dpsi_1 - lam1_sq * dpsi_2) := by
            rw [hc2.1, hc1.1]
        _ = 0 := by ring
    exact sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left hne)
  have hRM : RM' = RM := by
    have hmul : (lam2_sq - lam1_sq) * (RM' - RM) = 0 := by
      calc
        (lam2_sq - lam1_sq) * (RM' - RM)
            = (lam2_sq - lam1_sq) * RM' - (lam2_sq - lam1_sq) * RM := by ring
        _ = (dpsi_2 - dpsi_1) - (dpsi_2 - dpsi_1) := by rw [hc2.2.1, hc1.2.1]
        _ = 0 := by ring
    exact sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left hne)
  refine ⟨⟨hbeta, hRM⟩, ?_⟩
  intro hRMpos
  have hpos : 0 < (lam2_sq - lam1_sq) * RM := mul_pos hden hRMpos
  linarith [hc1.2.1]

end FaradayOrderedUniqueness

/-! ## §3. Exact Chern-Simons Axion-Free Null Lock & Falsification Condition -/

section ChernSimonsAndCalibration

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 6 (Chern-Simons Axion-Free Null Lock `beta_QOU = 0` & Falsification Theorem):**
Under the cleared Chern-Simons birefringence relation `2 * beta = g_agg * Delta_phi`:
1. QOU's real-`q` axion-free Strong-CP closure (`g_agg = 0`) locks **`beta = 0`** identically,
2. Zero field excursion (`Delta_phi = 0`) locks `beta = 0`,
3. Any confirmed nonzero cosmic birefringence `beta ≠ 0` strictly forces both
   `g_agg ≠ 0` and `Delta_phi ≠ 0` (decisive falsifier of an axion-free parity-conserving vacuum). -/
theorem chern_simons_axion_free_null_lock
    (beta g_agg Delta_phi : R)
    (hcs : 2 * beta = g_agg * Delta_phi) :
    (g_agg = 0 → beta = 0) ∧
    (Delta_phi = 0 → beta = 0) ∧
    (beta ≠ 0 → g_agg ≠ 0 ∧ Delta_phi ≠ 0) := by
  have h2 : (0 : R) < 2 := by positivity
  refine ⟨?_, ?_, ?_⟩
  · intro hg
    rw [hg, zero_mul] at hcs
    exact (mul_eq_zero.mp hcs).resolve_left (ne_of_gt h2)
  · intro hd
    rw [hd, mul_zero] at hcs
    exact (mul_eq_zero.mp hcs).resolve_left (ne_of_gt h2)
  · intro hb
    constructor
    · intro hg
      rw [hg, zero_mul] at hcs
      exact hb ((mul_eq_zero.mp hcs).resolve_left (ne_of_gt h2))
    · intro hd
      rw [hd, mul_zero] at hcs
      exact hb ((mul_eq_zero.mp hcs).resolve_left (ne_of_gt h2))

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **Theorem 7 (Instrumental Miscalibration Self-Calibration & Intrinsic Dust `EB` Bias):**
With observed CMB polarization angle `psi_obs = beta + alpha_inst` and Galactic dust
reference angle `psi_dust = alpha_inst + gamma_dust` (where `alpha_inst` is the instrumental
polarization-angle miscalibration and `gamma_dust` is any unmodeled intrinsic Galactic dust
`EB` angle):
1. `alpha_inst` cancels identically in the difference: `psi_obs - psi_dust = beta - gamma_dust`,
2. When intrinsic dust `EB` vanishes (`gamma_dust = 0`, Minami-Komatsu ideal limit),
   `psi_obs - psi_dust = beta` identically,
3. When cosmic birefringence vanishes (`beta = 0`, QOU prediction), any apparent signal
   `psi_obs - psi_dust` equals `-gamma_dust` identically. -/
theorem instrumental_miscalibration_self_calibration_and_dust_bias
    (beta alpha_inst gamma_dust psi_obs psi_dust : R)
    (hobs : psi_obs = beta + alpha_inst)
    (hdust : psi_dust = alpha_inst + gamma_dust) :
    psi_obs - psi_dust = beta - gamma_dust ∧
    (gamma_dust = 0 → psi_obs - psi_dust = beta) ∧
    (beta = 0 → psi_obs - psi_dust = -gamma_dust) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [hobs, hdust]; ring
  · intro hg; rw [hobs, hdust, hg]; ring
  · intro hb; rw [hobs, hdust, hb]; ring

/-- **Theorem 8 (Exact `5 sigma` Falsification Condition Against `beta_QOU = 0`):**
For observed birefringence `beta_obs`, positive uncertainty `0 < sigma_beta`, and QOU null
`beta_QOU = 0`: whenever `5 * sigma_beta < beta_obs`, `beta_obs` is strictly positive and
exceeds `beta_QOU` by strictly more than `5 * sigma_beta`. -/
theorem five_sigma_falsification_threshold
    (beta_obs sigma_beta beta_QOU : R)
    (hsigma : 0 < sigma_beta)
    (hqou : beta_QOU = 0)
    (h5 : 5 * sigma_beta < beta_obs) :
    0 < beta_obs ∧ 5 * sigma_beta < beta_obs - beta_QOU := by
  refine ⟨by linarith, ?_⟩
  rw [hqou, sub_zero]
  exact h5

end ChernSimonsAndCalibration

/-! ## §4. Zero-Global-Instance Tier-2 Quarantine Premises & Concrete Model Witness -/

section Tier2QuarantinePremises

/-- Zero-global-instance Tier-2 quarantine premise for `Minami & Komatsu (2020 PRL)`
self-calibrated `Planck HFI` cosmic birefringence measurement (`beta = 0.35 ± 0.14 deg`). -/
structure MinamiKomatsu2020Premise (R : Type*) [CommRing R] [LinearOrder R] where
  beta : R
  alpha_inst : R
  psi_obs : R
  psi_dust : R
  hobs : psi_obs = beta + alpha_inst
  hdust : psi_dust = alpha_inst + 0

/-- Zero-global-instance Tier-2 quarantine premise for `Eskilt & Komatsu (2022 PRD)`
combined `Planck PR4 + WMAP` hint (`beta = 0.342 (+0.094, -0.091) deg`, `3.6 sigma`). -/
structure EskiltKomatsu2022Premise (R : Type*) [CommRing R] [LinearOrder R] where
  beta_obs : R
  sigma_beta : R
  hsigma_pos : 0 < sigma_beta
  h3sigma : 3 * sigma_beta < beta_obs

/-- Zero-global-instance Tier-2 quarantine premise for Galactic dust foreground intrinsic `EB`
calibration systematic (`Diego-Palazuelos et al. 2022`, `gamma_dust`). -/
structure GalacticDustCalibrationSystematicPremise (R : Type*) [CommRing R] [LinearOrder R] where
  alpha_inst : R
  gamma_dust : R
  psi_obs : R
  psi_dust : R
  hobs_null : psi_obs = 0 + alpha_inst
  hdust : psi_dust = alpha_inst + gamma_dust

/-- Zero-global-instance Tier-2 quarantine premise for `LiteBIRD / Simons Observatory / CMB-S4`
decisive falsification forecast (`sigma(beta) ~ 0.01-0.03 deg`, `> 5 sigma` if `beta ~ 0.30 deg`). -/
structure LiteBIRDSOCMBS4ForecastPremise (R : Type*) [CommRing R] [LinearOrder R] where
  beta_obs : R
  sigma_next : R
  beta_QOU : R
  hsigma_pos : 0 < sigma_next
  hqou_null : beta_QOU = 0
  h5sigma : 5 * sigma_next < beta_obs

/-- **Theorem 9 (Zero-Global-Instance Tier-2 Quarantine Closure):**
Combining all four explicit Tier-2 quarantine premises yields simultaneously:
1. Exact `alpha_inst` removal in the ideal Minami-Komatsu limit (`psi_obs - psi_dust = beta`),
2. Strictly positive `> 3 sigma` Eskilt-Komatsu hint (`0 < beta_obs`),
3. Exact dust-systematic attribution under QOU's null (`psi_obs - psi_dust = -gamma_dust`),
4. Decisive `> 5 sigma` falsification of `beta_QOU = 0` at `LiteBIRD / SO / CMB-S4` sensitivity. -/
theorem cosmic_birefringence_tier2_quarantine_closure
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pMK : MinamiKomatsu2020Premise R)
    (pEK : EskiltKomatsu2022Premise R)
    (pDust : GalacticDustCalibrationSystematicPremise R)
    (pNext : LiteBIRDSOCMBS4ForecastPremise R) :
    pMK.psi_obs - pMK.psi_dust = pMK.beta ∧
    0 < pEK.beta_obs ∧
    pDust.psi_obs - pDust.psi_dust = -pDust.gamma_dust ∧
    5 * pNext.sigma_next < pNext.beta_obs - pNext.beta_QOU := by
  have h1 := (instrumental_miscalibration_self_calibration_and_dust_bias
    pMK.beta pMK.alpha_inst 0 pMK.psi_obs pMK.psi_dust pMK.hobs pMK.hdust).2.1 rfl
  have h2 : 0 < pEK.beta_obs := by linarith [pEK.hsigma_pos, pEK.h3sigma]
  have h3 := (instrumental_miscalibration_self_calibration_and_dust_bias
    0 pDust.alpha_inst pDust.gamma_dust pDust.psi_obs pDust.psi_dust pDust.hobs_null pDust.hdust).2.2 rfl
  have h4 := (five_sigma_falsification_threshold
    pNext.beta_obs pNext.sigma_next pNext.beta_QOU pNext.hsigma_pos pNext.hqou_null pNext.h5sigma).2
  exact ⟨h1, h2, h3, h4⟩

end Tier2QuarantinePremises

/-- **Theorem 10 (Non-Vacuous Concrete Integer Model Witness):**
Exhibits an explicit integer tuple witnessing joint satisfiability of the cleared
`2 x 2` Faraday vs. cosmic birefringence Cramer inversion, positive `C_EB'` generation,
and the `5 sigma` falsification inequality. -/
theorem cosmic_birefringence_and_faraday_model_witness :
    ∃ (lam1_sq lam2_sq beta RM dpsi_1 dpsi_2 sin4b C_EE C_BB C_EB' sigma_next beta_obs : Int),
      lam1_sq < lam2_sq ∧
      dpsi_1 = beta + RM * lam1_sq ∧
      dpsi_2 = beta + RM * lam2_sq ∧
      (lam2_sq - lam1_sq) * beta = lam2_sq * dpsi_1 - lam1_sq * dpsi_2 ∧
      (lam2_sq - lam1_sq) * RM = dpsi_2 - dpsi_1 ∧
      0 < sin4b ∧ C_BB < C_EE ∧ 2 * C_EB' = sin4b * (C_EE - C_BB) ∧ 0 < C_EB' ∧
      0 < sigma_next ∧ 5 * sigma_next < beta_obs := by
  refine ⟨1, 16, 3, 2, 5, 35, 2, 10, 2, 8, 1, 30, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    decide

end QOU.StandardModel.CosmicBirefringenceFaradaySeparationAndParityBridge
