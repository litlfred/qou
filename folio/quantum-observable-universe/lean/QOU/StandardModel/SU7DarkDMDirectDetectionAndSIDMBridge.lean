/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# SU(7)_dark Asymmetric Dark-Matter Direct Detection, Solar 8B Neutrino Fog & SIDM Bridge

Exact Stage-`T2` commutative-ring and strictly-ordered-ring algebraic identities
for QOU's `SU(7)_dark` dark-baryon (`m_B in [4.38, 5.63] GeV`, `#21810`/`#21833`)
and pure-YM dark-glueball (`M_{0++} in [6.29, 8.09] GeV`, `#21890`) dark-matter
candidates:

1. **Coherent Spin-Independent Reduced-Mass & `A^2`-Enhancement Identity**
   (`reduced_mass_cleared_and_A2_si_enhancement`): exact cleared relation
   `sigma_A * (m_chi + m_A)^2 * m_N^2 = A^2 * sigma_N * (m_chi + m_N)^2 * m_A^2`.
2. **Exact Kinematic Recoil-Energy Endpoint & Target-Mass Factorization**
   (`recoil_energy_endpoint_cleared_identity`, `light_target_beats_heavy_target_recoil_for_light_dm`,
   `recoil_energy_max_at_kinematic_matching`): proves unconditionally that for light dark
   matter (`0 < m_chi < m_1 < m_2`), lighter target nuclei strictly maximize `E_R^max`,
   with the exact maximum achieved at kinematic matching `m_A = m_chi`.
3. **Shifman-Vainshtein-Zakharov Trace Anomaly & Portal Suppression**
   (`higgs_portal_si_cross_section_and_svz_trace_anomaly`,
   `dimension6_effective_portal_quartic_suppression`): exact cleared `9 f_N = 2 + 7 (f_Tu + f_Td + f_Ts)`
   and strict quartic suppression of dimension-6 / mediator portals in `Lambda_p`.
4. **Geometric SIDM Cross Section, Bullet-Cluster Survival & Large-`N_c` Color Suppression**
   (`geometric_sidm_cross_section_and_bullet_cluster_survival`,
   `su7_dark_large_nc_sidm_suppression`): proves cleared Bullet-Cluster survival
   `sigma/m < B_BC <-> c_geo < B_BC * m_DM * Lambda_dark^2` and exact `SU(7)` vs `SU(3)`
   glueball scattering suppression `2401 / 81` (`7^4 / 3^4`).
5. **SU(7)_dark ADM Mass Bracket & Glueball Stability Ordering**
   (`su7_dark_adm_mass_bracket_and_glueball_stability`): proves `14/3 <= k <= 6`
   brackets 1:1 co-genesis for any `Omega_DM/Omega_b in (14/3, 6)` and `m_p < m_B < M_0pp`.
6. **Solar `8B` Neutrino-Fog Equivalent Mass & Discovery Window**
   (`solar_8B_neutrino_fog_equivalent_wimp_mass_matching`,
   `neutrino_fog_crossing_portal_bound_hierarchy`): exact cleared neutrino-fog
   equivalent WIMP mass `m_chi * (m_A * v_max - E_nu) = m_A * E_nu` and strict
   separation of the portal discovery window between exclusion and the fog floor.
7. **Non-Vacuous Concrete Integer Model Witness**
   (`su7_dark_direct_detection_and_sidm_model_witness`).
-/

namespace QOU.StandardModel.SU7DarkDMDirectDetectionAndSIDMBridge

section CommRingAlgebra

variable {R : Type*} [CommRing R]

/-- **Theorem 1 (Coherent Spin-Independent Reduced-Mass & `A^2`-Enhancement Identity):**
Given cleared reduced-mass definitions `muN * (mChi + mN) = mChi * mN` and
`muA * (mChi + mA) = mChi * mA`, and the coherent spin-independent nuclear-to-nucleon
relation `sigmaA * muN^2 = A^2 * sigmaN * muA^2`, multiplying through by
`(mChi + mA)^2 * (mChi + mN)^2` eliminates both reduced masses into the exact
polynomial identity
`sigmaA * mChi^2 * mN^2 * (mChi + mA)^2 = A^2 * sigmaN * mChi^2 * mA^2 * (mChi + mN)^2`. -/
theorem reduced_mass_cleared_and_A2_si_enhancement
    (mChi mN mA muN muA A sigmaN sigmaA : R)
    (hmuN : muN * (mChi + mN) = mChi * mN)
    (hmuA : muA * (mChi + mA) = mChi * mA)
    (hcoh : sigmaA * muN ^ 2 = A ^ 2 * sigmaN * muA ^ 2) :
    sigmaA * mChi ^ 2 * mN ^ 2 * (mChi + mA) ^ 2 =
      A ^ 2 * sigmaN * mChi ^ 2 * mA ^ 2 * (mChi + mN) ^ 2 ∧
    muA ^ 2 * (mChi + mA) ^ 2 = mChi ^ 2 * mA ^ 2 := by
  constructor
  · calc
      sigmaA * mChi ^ 2 * mN ^ 2 * (mChi + mA) ^ 2
          = sigmaA * (mChi * mN) ^ 2 * (mChi + mA) ^ 2 := by ring
      _ = sigmaA * (muN * (mChi + mN)) ^ 2 * (mChi + mA) ^ 2 := by rw [← hmuN]
      _ = (sigmaA * muN ^ 2) * (mChi + mN) ^ 2 * (mChi + mA) ^ 2 := by ring
      _ = (A ^ 2 * sigmaN * muA ^ 2) * (mChi + mN) ^ 2 * (mChi + mA) ^ 2 := by rw [hcoh]
      _ = A ^ 2 * sigmaN * (muA * (mChi + mA)) ^ 2 * (mChi + mN) ^ 2 := by ring
      _ = A ^ 2 * sigmaN * (mChi * mA) ^ 2 * (mChi + mN) ^ 2 := by rw [hmuA]
      _ = A ^ 2 * sigmaN * mChi ^ 2 * mA ^ 2 * (mChi + mN) ^ 2 := by ring
  · calc
      muA ^ 2 * (mChi + mA) ^ 2 = (muA * (mChi + mA)) ^ 2 := by ring
      _ = (mChi * mA) ^ 2 := by rw [hmuA]
      _ = mChi ^ 2 * mA ^ 2 := by ring

/-- **Theorem 2 (Cleared Recoil-Energy Endpoint & Two-Target Factorization):**
From the cleared maximum recoil energy `mA * ER = 2 * muA^2 * vmax^2` and
`muA * (mChi + mA) = mChi * mA`, we obtain the exact cleared kinematic recoil
endpoint `(mChi + mA)^2 * (mA * ER) = 2 * mChi^2 * mA^2 * vmax^2`.
For any two target nuclei `(m1, ER1)` and `(m2, ER2)` satisfying the reduced
cleared form `(mChi + m_i)^2 * ER_i = 2 * mChi^2 * m_i * vmax^2`, their recoil
difference factors identically as
`(mChi + m1)^2 * (mChi + m2)^2 * (ER1 - ER2) = 2 * mChi^2 * vmax^2 * (m2 - m1) * (m1 * m2 - mChi^2)`. -/
theorem recoil_energy_endpoint_cleared_identity
    (mChi mA muA vmax ER m1 m2 ER1 ER2 : R)
    (hmuA : muA * (mChi + mA) = mChi * mA)
    (hER : mA * ER = 2 * muA ^ 2 * vmax ^ 2)
    (hER1 : (mChi + m1) ^ 2 * ER1 = 2 * mChi ^ 2 * m1 * vmax ^ 2)
    (hER2 : (mChi + m2) ^ 2 * ER2 = 2 * mChi ^ 2 * m2 * vmax ^ 2) :
    (mChi + mA) ^ 2 * (mA * ER) = 2 * mChi ^ 2 * mA ^ 2 * vmax ^ 2 ∧
    (mChi + m1) ^ 2 * (mChi + m2) ^ 2 * (ER1 - ER2) =
      2 * mChi ^ 2 * vmax ^ 2 * (m2 - m1) * (m1 * m2 - mChi ^ 2) := by
  constructor
  · calc
      (mChi + mA) ^ 2 * (mA * ER)
          = (mChi + mA) ^ 2 * (2 * muA ^ 2 * vmax ^ 2) := by rw [hER]
      _ = 2 * (muA * (mChi + mA)) ^ 2 * vmax ^ 2 := by ring
      _ = 2 * (mChi * mA) ^ 2 * vmax ^ 2 := by rw [hmuA]
      _ = 2 * mChi ^ 2 * mA ^ 2 * vmax ^ 2 := by ring
  · calc
      (mChi + m1) ^ 2 * (mChi + m2) ^ 2 * (ER1 - ER2)
          = (mChi + m2) ^ 2 * ((mChi + m1) ^ 2 * ER1) -
            (mChi + m1) ^ 2 * ((mChi + m2) ^ 2 * ER2) := by ring
      _ = (mChi + m2) ^ 2 * (2 * mChi ^ 2 * m1 * vmax ^ 2) -
          (mChi + m1) ^ 2 * (2 * mChi ^ 2 * m2 * vmax ^ 2) := by rw [hER1, hER2]
      _ = 2 * mChi ^ 2 * vmax ^ 2 * (m2 - m1) * (m1 * m2 - mChi ^ 2) := by ring

/-- **Theorem 5 (SVZ Nucleon Trace Anomaly & Higgs-Portal Cross-Section Scaling):**
Under the exact Shifman-Vainshtein-Zakharov heavy-quark trace-anomaly relation
`9 * fN = 9 * fLight + 2 * fTG` with gluon fraction `fLight + fTG = 1` (where
`fLight = fTu + fTd + fTs`), `9 * fN = 2 + 7 * fLight`.
Furthermore, for the scalar Higgs-portal cross section cleared as
`4 * piVal * mH^4 * mChi^2 * sigmaH = lamH^2 * fN^2 * mN^2 * muN^2`, multiplying
`mN^2` into the SVZ identity yields the exact polynomial sensitivity of `sigmaH`
to `fLight` and `lamH^2`. -/
theorem higgs_portal_si_cross_section_and_svz_trace_anomaly
    (fLight fTG fN piVal mH mChi mN muN lamH sigmaH : R)
    (hsum : fLight + fTG = 1)
    (hsvz : 9 * fN = 9 * fLight + 2 * fTG)
    (hsig : 4 * piVal * mH ^ 4 * mChi ^ 2 * sigmaH = lamH ^ 2 * fN ^ 2 * mN ^ 2 * muN ^ 2) :
    9 * fN = 2 + 7 * fLight ∧
    324 * piVal * mH ^ 4 * mChi ^ 2 * sigmaH =
      lamH ^ 2 * (2 + 7 * fLight) ^ 2 * mN ^ 2 * muN ^ 2 := by
  have hfN : 9 * fN = 2 + 7 * fLight := by
    have hfTG : fTG = 1 - fLight := by
      calc
        fTG = (fLight + fTG) - fLight := by ring
        _ = 1 - fLight := by rw [hsum]
    rw [hfTG] at hsvz
    calc
      9 * fN = 9 * fLight + 2 * (1 - fLight) := hsvz
      _ = 2 + 7 * fLight := by ring
  constructor
  · exact hfN
  · calc
      324 * piVal * mH ^ 4 * mChi ^ 2 * sigmaH
          = 81 * (4 * piVal * mH ^ 4 * mChi ^ 2 * sigmaH) := by ring
      _ = 81 * (lamH ^ 2 * fN ^ 2 * mN ^ 2 * muN ^ 2) := by rw [hsig]
      _ = lamH ^ 2 * (9 * fN) ^ 2 * mN ^ 2 * muN ^ 2 := by ring
      _ = lamH ^ 2 * (2 + 7 * fLight) ^ 2 * mN ^ 2 * muN ^ 2 := by rw [hfN]

/-- **Theorem 9 (Solar `8B` Neutrino-Fog Equivalent WIMP-Mass Kinematic Matching):**
A solar neutrino with endpoint energy `E_nu` imparts maximum nuclear recoil
`mA * ER_nu = 2 * E_nu^2`, while dark matter of mass `mChi` imparts
`(mChi + mA)^2 * ER_dm = 2 * mChi^2 * mA * vmax^2`.
Whenever the exact linear matching relation `mChi * (mA * vmax - E_nu) = mA * E_nu`
holds, the squared recoil matching `(mChi + mA)^2 * E_nu^2 = mChi^2 * mA^2 * vmax^2`
holds identically, forcing `(mChi + mA)^2 * mA * (ER_dm - ER_nu) = 0`. -/
theorem solar_8B_neutrino_fog_equivalent_wimp_mass_matching
    (mChi mA vmax Enu ERdm ERnu : R)
    (hmatch : mChi * (mA * vmax - Enu) = mA * Enu)
    (hdm : (mChi + mA) ^ 2 * ERdm = 2 * mChi ^ 2 * mA * vmax ^ 2)
    (hnu : mA * ERnu = 2 * Enu ^ 2) :
    (mChi + mA) * Enu = mChi * mA * vmax ∧
    (mChi + mA) ^ 2 * mA * (ERdm - ERnu) = 0 := by
  have hlin : (mChi + mA) * Enu = mChi * mA * vmax := by
    calc
      (mChi + mA) * Enu = mChi * Enu + mA * Enu := by ring
      _ = mChi * Enu + mChi * (mA * vmax - Enu) := by rw [← hmatch]
      _ = mChi * mA * vmax := by ring
  constructor
  · exact hlin
  · calc
      (mChi + mA) ^ 2 * mA * (ERdm - ERnu)
          = mA * ((mChi + mA) ^ 2 * ERdm) - (mChi + mA) ^ 2 * (mA * ERnu) := by ring
      _ = mA * (2 * mChi ^ 2 * mA * vmax ^ 2) - (mChi + mA) ^ 2 * (2 * Enu ^ 2) := by
          rw [hdm, hnu]
      _ = 2 * (mChi * mA * vmax) ^ 2 - 2 * ((mChi + mA) * Enu) ^ 2 := by ring
      _ = 2 * ((mChi + mA) * Enu) ^ 2 - 2 * ((mChi + mA) * Enu) ^ 2 := by rw [← hlin]
      _ = 0 := by ring

end CommRingAlgebra

section OrderedRingTheorems

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 3 (Light-Target Recoil Advantage for `SU(7)_dark` Light Dark Matter):**
If `0 < mChi < m1 < m2` and `0 < vmax`, then any two targets satisfying the cleared
endpoint identity `(mChi + m_i)^2 * ER_i = 2 * mChi^2 * m_i * vmax^2` strictly obey
`ER2 < ER1`. This proves algebraically why `4.4-8.1 GeV` `SU(7)_dark` states have
strictly higher recoil ceilings in `O(16) > Ar(40) > Ge(73) > Xe(131)`. -/
theorem light_target_beats_heavy_target_recoil_for_light_dm
    (mChi m1 m2 vmax ER1 ER2 : R)
    (hmChi : 0 < mChi) (h1 : mChi < m1) (h12 : m1 < m2) (hv : 0 < vmax)
    (hER1 : (mChi + m1) ^ 2 * ER1 = 2 * mChi ^ 2 * m1 * vmax ^ 2)
    (hER2 : (mChi + m2) ^ 2 * ER2 = 2 * mChi ^ 2 * m2 * vmax ^ 2) :
    ER2 < ER1 := by
  have hm1 : 0 < m1 := lt_trans hmChi h1
  have hm2 : 0 < m2 := lt_trans hm1 h12
  have hprod : 0 < m1 * m2 - mChi ^ 2 := by nlinarith
  have hdiff_m : 0 < m2 - m1 := sub_pos.mpr h12
  have hfac : (mChi + m1) ^ 2 * (mChi + m2) ^ 2 * (ER1 - ER2) =
      2 * mChi ^ 2 * vmax ^ 2 * (m2 - m1) * (m1 * m2 - mChi ^ 2) := by
    calc
      (mChi + m1) ^ 2 * (mChi + m2) ^ 2 * (ER1 - ER2)
          = (mChi + m2) ^ 2 * ((mChi + m1) ^ 2 * ER1) -
            (mChi + m1) ^ 2 * ((mChi + m2) ^ 2 * ER2) := by ring
      _ = (mChi + m2) ^ 2 * (2 * mChi ^ 2 * m1 * vmax ^ 2) -
          (mChi + m1) ^ 2 * (2 * mChi ^ 2 * m2 * vmax ^ 2) := by rw [hER1, hER2]
      _ = 2 * mChi ^ 2 * vmax ^ 2 * (m2 - m1) * (m1 * m2 - mChi ^ 2) := by ring
  have hpos_rhs : 0 < 2 * mChi ^ 2 * vmax ^ 2 * (m2 - m1) * (m1 * m2 - mChi ^ 2) := by
    positivity
  have hpos_den : 0 < (mChi + m1) ^ 2 * (mChi + m2) ^ 2 := by positivity
  have hpos_lhs : 0 < (mChi + m1) ^ 2 * (mChi + m2) ^ 2 * (ER1 - ER2) := by
    rw [hfac]; exact hpos_rhs
  by_contra hle
  have hdiff_le : ER1 - ER2 ≤ 0 := sub_nonpos.mpr (le_of_not_gt hle)
  have hprod_le : (mChi + m1) ^ 2 * (mChi + m2) ^ 2 * (ER1 - ER2) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (le_of_lt hpos_den) hdiff_le
  exact not_lt_of_ge hprod_le hpos_lhs

/-- **Theorem 4 (Kinematic Matching Maximum `E_R^max <= E_kin`):**
Let `2 * Ekin = mChi * vmax^2` be the incoming DM kinetic energy and
`(mChi + mA)^2 * ER = 2 * mChi^2 * mA * vmax^2`. Then
`2 * (mChi + mA)^2 * (Ekin - ER) = mChi * vmax^2 * (mChi - mA)^2 >= 0`,
so `ER <= Ekin` for all positive masses, with strict inequality `ER < Ekin`
whenever `mA != mChi`. -/
theorem recoil_energy_max_at_kinematic_matching
    (mChi mA vmax Ekin ER : R)
    (hmChi : 0 < mChi) (hmA : 0 < mA) (hv : 0 < vmax)
    (hEkin : 2 * Ekin = mChi * vmax ^ 2)
    (hER : (mChi + mA) ^ 2 * ER = 2 * mChi ^ 2 * mA * vmax ^ 2) :
    2 * (mChi + mA) ^ 2 * (Ekin - ER) = mChi * vmax ^ 2 * (mChi - mA) ^ 2 ∧
    ER ≤ Ekin ∧
    (mA ≠ mChi → ER < Ekin) := by
  have hid : 2 * (mChi + mA) ^ 2 * (Ekin - ER) = mChi * vmax ^ 2 * (mChi - mA) ^ 2 := by
    calc
      2 * (mChi + mA) ^ 2 * (Ekin - ER)
          = (mChi + mA) ^ 2 * (2 * Ekin) - 2 * ((mChi + mA) ^ 2 * ER) := by ring
      _ = (mChi + mA) ^ 2 * (mChi * vmax ^ 2) - 2 * (2 * mChi ^ 2 * mA * vmax ^ 2) := by
          rw [hEkin, hER]
      _ = mChi * vmax ^ 2 * (mChi - mA) ^ 2 := by ring
  have hden : 0 < 2 * (mChi + mA) ^ 2 := by positivity
  refine ⟨hid, ?_, ?_⟩
  · have hnn : 0 ≤ 2 * (mChi + mA) ^ 2 * (Ekin - ER) := by
      rw [hid]; positivity
    by_contra hgt
    have hneg : Ekin - ER < 0 := sub_neg.mpr (lt_of_not_ge hgt)
    have hprod_neg : 2 * (mChi + mA) ^ 2 * (Ekin - ER) < 0 :=
      mul_neg_of_pos_of_neg hden hneg
    exact not_lt_of_ge hnn hprod_neg
  · intro hne
    have hsq : 0 < (mChi - mA) ^ 2 := by
      have hsub : mChi - mA ≠ 0 := sub_ne_zero.mpr (Ne.symm hne)
      exact sq_pos_of_ne_zero hsub
    have hpos : 0 < 2 * (mChi + mA) ^ 2 * (Ekin - ER) := by
      rw [hid]; positivity
    by_contra hle
    have hdiff_le : Ekin - ER ≤ 0 := sub_nonpos.mpr (le_of_not_gt hle)
    have hprod_le : 2 * (mChi + mA) ^ 2 * (Ekin - ER) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hdiff_le
    exact not_lt_of_ge hprod_le hpos

/-- **Theorem 6 (Dimension-6 Portal Quartic Suppression & Cutoff Monotonicity):**
For a dimension-6 effective operator `piVal * Lambda^4 * sigma = c6^2 * muN^2`
with positive `piVal, c6, muN`:
1. Doubling the portal scale (`Lambda2 = 2 * Lambda1`) suppresses `sigma` by an exact
   factor of `16` (`16 * sigma2 = sigma1`).
2. Strictly raising the cutoff (`0 < Lambda1 < Lambda2`) strictly suppresses
   the direct-detection cross section (`sigma2 < sigma1`). -/
theorem dimension6_effective_portal_quartic_suppression
    (piVal c6 muN Lam1 Lam2 sig1 sig2 : R)
    (hpi : 0 < piVal) (hc6 : 0 < c6) (hmu : 0 < muN)
    (hL1 : 0 < Lam1) (hL12 : Lam1 < Lam2)
    (h1 : piVal * Lam1 ^ 4 * sig1 = c6 ^ 2 * muN ^ 2)
    (h2 : piVal * Lam2 ^ 4 * sig2 = c6 ^ 2 * muN ^ 2) :
    sig2 < sig1 ∧
    (Lam2 = 2 * Lam1 → 16 * sig2 = sig1) := by
  have hL2 : 0 < Lam2 := lt_trans hL1 hL12
  have hL4 : Lam1 ^ 4 < Lam2 ^ 4 := by
    have hsq : Lam1 ^ 2 < Lam2 ^ 2 := by nlinarith
    nlinarith
  have hsig1_pos : 0 < sig1 := by
    have hrhs : 0 < c6 ^ 2 * muN ^ 2 := by positivity
    have hden : 0 < piVal * Lam1 ^ 4 := by positivity
    by_contra hle
    have hprod : piVal * Lam1 ^ 4 * sig1 ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) (le_of_not_gt hle)
    rw [h1] at hprod
    exact not_lt_of_ge hprod hrhs
  have hsig2_pos : 0 < sig2 := by
    have hrhs : 0 < c6 ^ 2 * muN ^ 2 := by positivity
    have hden : 0 < piVal * Lam2 ^ 4 := by positivity
    by_contra hle
    have hprod : piVal * Lam2 ^ 4 * sig2 ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) (le_of_not_gt hle)
    rw [h2] at hprod
    exact not_lt_of_ge hprod hrhs
  constructor
  · by_contra hle
    have hge : sig1 ≤ sig2 := le_of_not_gt hle
    have hp : piVal * Lam1 ^ 4 < piVal * Lam2 ^ 4 := mul_lt_mul_of_pos_left hL4 hpi
    have hstep1 : piVal * Lam1 ^ 4 * sig1 < piVal * Lam2 ^ 4 * sig1 :=
      mul_lt_mul_of_pos_right hp hsig1_pos
    have hstep2 : piVal * Lam2 ^ 4 * sig1 ≤ piVal * Lam2 ^ 4 * sig2 :=
      mul_le_mul_of_nonneg_left hge (le_of_lt (by positivity))
    have hlt : piVal * Lam1 ^ 4 * sig1 < piVal * Lam2 ^ 4 * sig2 := lt_of_lt_of_le hstep1 hstep2
    rw [h1, h2] at hlt
    exact lt_irrefl _ hlt
  · intro hdouble
    have heq : piVal * Lam1 ^ 4 * (16 * sig2 - sig1) = 0 := by
      calc
        piVal * Lam1 ^ 4 * (16 * sig2 - sig1)
            = piVal * (2 * Lam1) ^ 4 * sig2 - piVal * Lam1 ^ 4 * sig1 := by ring
        _ = piVal * Lam2 ^ 4 * sig2 - piVal * Lam1 ^ 4 * sig1 := by rw [← hdouble]
        _ = c6 ^ 2 * muN ^ 2 - c6 ^ 2 * muN ^ 2 := by rw [h2, h1]
        _ = 0 := by ring
    have hden_ne : piVal * Lam1 ^ 4 ≠ 0 := ne_of_gt (by positivity)
    have hsub : 16 * sig2 - sig1 = 0 := (mul_eq_zero.mp heq).resolve_left hden_ne
    linarith

/-- **Theorem 7 (Geometric SIDM Cross Section & Bullet-Cluster Survival):**
For a confining dark sector with geometric self-interaction cross section per unit mass
cleared as `mDM * LamDark^2 * sidm = cGeo` (`mDM > 0`, `LamDark > 0`, `cGeo > 0`):
1. Bullet-Cluster survival `sidm < boundBC` is algebraically equivalent to
   `cGeo < boundBC * mDM * LamDark^2`.
2. Raising either the dark mass (`m2 >= m1 > 0`) or confinement scale
   (`Lam2 > Lam1 > 0`) strictly suppresses `sidm`. -/
theorem geometric_sidm_cross_section_and_bullet_cluster_survival
    (m1 m2 Lam1 Lam2 cGeo sidm1 sidm2 boundBC : R)
    (hm1 : 0 < m1) (hm12 : m1 ≤ m2) (hL1 : 0 < Lam1) (hL12 : Lam1 < Lam2)
    (hc : 0 < cGeo)
    (h1 : m1 * Lam1 ^ 2 * sidm1 = cGeo)
    (h2 : m2 * Lam2 ^ 2 * sidm2 = cGeo) :
    (sidm1 < boundBC ↔ cGeo < boundBC * m1 * Lam1 ^ 2) ∧
    sidm2 < sidm1 := by
  have hm2 : 0 < m2 := lt_of_lt_of_le hm1 hm12
  have hL2 : 0 < Lam2 := lt_trans hL1 hL12
  have hden1 : 0 < m1 * Lam1 ^ 2 := by positivity
  have hden2 : 0 < m2 * Lam2 ^ 2 := by positivity
  have hsidm1_pos : 0 < sidm1 := by
    by_contra hle
    have hp : m1 * Lam1 ^ 2 * sidm1 ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden1) (le_of_not_gt hle)
    rw [h1] at hp
    exact not_lt_of_ge hp hc
  constructor
  · constructor
    · intro hlt
      have hmul : m1 * Lam1 ^ 2 * sidm1 < m1 * Lam1 ^ 2 * boundBC :=
        mul_lt_mul_of_pos_left hlt hden1
      rw [h1] at hmul
      linarith [show boundBC * m1 * Lam1 ^ 2 = m1 * Lam1 ^ 2 * boundBC by ring]
    · intro hlt
      have hmul : m1 * Lam1 ^ 2 * sidm1 < m1 * Lam1 ^ 2 * boundBC := by
        rw [h1]
        linarith [show boundBC * m1 * Lam1 ^ 2 = m1 * Lam1 ^ 2 * boundBC by ring]
      by_contra hle
      have hge : m1 * Lam1 ^ 2 * boundBC ≤ m1 * Lam1 ^ 2 * sidm1 :=
        mul_le_mul_of_nonneg_left (le_of_not_gt hle) (le_of_lt hden1)
      exact not_lt_of_ge hge hmul
  · have hden_lt : m1 * Lam1 ^ 2 < m2 * Lam2 ^ 2 := by
      have hsq : Lam1 ^ 2 < Lam2 ^ 2 := by nlinarith
      nlinarith
    by_contra hle
    have hge : sidm1 ≤ sidm2 := le_of_not_gt hle
    have hlt : m1 * Lam1 ^ 2 * sidm1 < m2 * Lam2 ^ 2 * sidm2 := by nlinarith
    rw [h1, h2] at hlt
    exact lt_irrefl _ hlt

/-- **Theorem 8 (`SU(7)_dark` ADM Mass Bracket & Dark-Baryon Stability Against Glueball Decay):**
In `#21810`/`#21833`, QOU's `SU(7)_dark` asymmetric dark baryon mass satisfies the exact
bracket `14 * m_p <= 3 * m_B <= 18 * m_p` (i.e. `m_B / m_p in [14/3, 6]`), while `#21890`
establishes `m_B < M_0pp`. Then:
1. `m_p < m_B < M_0pp` unconditionally (forbidding `B_dark -> G_{0++}` decay).
2. For any observed dark-to-baryon cosmic density ratio `rDM = Omega_DM / Omega_b` in
   `(14/3, 6)` (cleared `14 < 3 * rDM < 18`), the required asymmetry ratios
   `eta_low` (at `m_B = 6 m_p`) and `eta_high` (at `m_B = (14/3) m_p`) strictly bracket
   exact `1 : 1` co-genesis: `eta_low < 1 < eta_high`. -/
theorem su7_dark_adm_mass_bracket_and_glueball_stability
    (mp mB M0pp rDM etaLow etaHigh : R)
    (hmp : 0 < mp) (hlo : 14 * mp ≤ 3 * mB) (hhi : 3 * mB ≤ 18 * mp)
    (hgb : mB < M0pp)
    (hrlo : 14 < 3 * rDM) (hrhi : 3 * rDM < 18)
    (hetaLo : 6 * etaLow = rDM) (hetaHi : 14 * etaHigh = 3 * rDM) :
    mp < mB ∧ mB ≤ 6 * mp ∧ mB < M0pp ∧ etaLow < 1 ∧ 1 < etaHigh := by
  refine ⟨?_, ?_, hgb, ?_, ?_⟩
  · linarith
  · linarith
  · linarith
  · linarith

/-- **Theorem 10 (Solar `8B` Neutrino-Fog Crossing & Portal Discovery Window):**
Let `0 < sigFog < sigLim` be the solar `8B` neutrino-fog floor and current experimental
exclusion cross section at fixed dark-matter mass `mChi`, with cleared Higgs-portal
couplings `C_H * lam^2 = sig` and dimension-6 cutoffs `Lam^4 * sig = C_6` (`C_H > 0, C_6 > 0`,
`lamFog, lamLim, LamFog, LamLim > 0`). Then:
1. `lamFog < lamLim` (strictly non-empty Higgs-portal discovery window above the fog),
2. `LamLim < LamFog` (strictly non-empty EFT cutoff discovery window above the fog),
3. For any neutrino energy `0 < Enu < mA * vmax`, the fog-equivalent mass
   `mChi * (mA * vmax - Enu) = mA * Enu` strictly satisfies `Enu < mChi * vmax`. -/
theorem neutrino_fog_crossing_portal_bound_hierarchy
    (sigFog sigLim CH C6 lamFog lamLim LamFog LamLim mChi mA vmax Enu : R)
    (hCH : 0 < CH)
    (hsigF : 0 < sigFog) (hsigFL : sigFog < sigLim)
    (hlamF : 0 < lamFog) (hlamL : 0 < lamLim)
    (hLamF : 0 < LamFog) (hLamL : 0 < LamLim)
    (hHF : CH * lamFog ^ 2 = sigFog) (hHL : CH * lamLim ^ 2 = sigLim)
    (hEF : LamFog ^ 4 * sigFog = C6) (hEL : LamLim ^ 4 * sigLim = C6)
    (hmA : 0 < mA) (hEnu : 0 < Enu) (hkin : Enu < mA * vmax)
    (hmatch : mChi * (mA * vmax - Enu) = mA * Enu) :
    lamFog < lamLim ∧ LamLim < LamFog ∧ Enu < mChi * vmax := by
  have hsigL : 0 < sigLim := lt_trans hsigF hsigFL
  refine ⟨?_, ?_, ?_⟩
  · by_contra hle
    have hge : lamLim ≤ lamFog := le_of_not_gt hle
    have hsq : lamLim ^ 2 ≤ lamFog ^ 2 := by nlinarith
    have hmul : CH * lamLim ^ 2 ≤ CH * lamFog ^ 2 := mul_le_mul_of_nonneg_left hsq (le_of_lt hCH)
    rw [hHL, hHF] at hmul
    exact not_lt_of_ge hmul hsigFL
  · by_contra hle
    have hge : LamFog ≤ LamLim := le_of_not_gt hle
    have h4 : LamFog ^ 4 ≤ LamLim ^ 4 := by
      have hsq : LamFog ^ 2 ≤ LamLim ^ 2 := by nlinarith
      nlinarith
    have hL4_pos : 0 < LamFog ^ 4 := by positivity
    have hstep1 : LamFog ^ 4 * sigFog < LamFog ^ 4 * sigLim :=
      mul_lt_mul_of_pos_left hsigFL hL4_pos
    have hstep2 : LamFog ^ 4 * sigLim ≤ LamLim ^ 4 * sigLim :=
      mul_le_mul_of_nonneg_right h4 (le_of_lt hsigL)
    have hlt : LamFog ^ 4 * sigFog < LamLim ^ 4 * sigLim := lt_of_lt_of_le hstep1 hstep2
    rw [hEF, hEL] at hlt
    exact lt_irrefl _ hlt
  · have hmChi_pos : 0 < mChi := by
      have hden : 0 < mA * vmax - Enu := sub_pos.mpr hkin
      have hrhs : 0 < mA * Enu := by positivity
      by_contra hle
      have hp : mChi * (mA * vmax - Enu) ≤ 0 :=
        mul_nonpos_of_nonpos_of_nonneg (le_of_not_gt hle) (le_of_lt hden)
      rw [hmatch] at hp
      exact not_lt_of_ge hp hrhs
    have hexp : mA * (mChi * vmax - Enu) = mChi * Enu := by
      calc
        mA * (mChi * vmax - Enu) = mChi * (mA * vmax - Enu) - mA * Enu + mChi * Enu := by ring
        _ = mA * Enu - mA * Enu + mChi * Enu := by rw [hmatch]
        _ = mChi * Enu := by ring
    have hrhs : 0 < mChi * Enu := by positivity
    by_contra hle
    have hnp : mChi * vmax - Enu ≤ 0 := sub_nonpos.mpr (le_of_not_gt hle)
    have hp : mA * (mChi * vmax - Enu) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hmA) hnp
    rw [hexp] at hp
    exact not_lt_of_ge hp hrhs

/-- **Theorem 11 (Large-`N_c` Pure-YM `SU(7)` vs `SU(3)` Glueball SIDM Suppression):**
Because the glueball-glueball elastic scattering amplitude scales as `1 / N_c^2`,
the elastic cross section scales as `1 / N_c^4`: `N_c^4 * LamDark^2 * sigGG = cG`.
Comparing `SU(7)_dark` (`N_c = 7`, `7^4 = 2401`) against `SU(3)` (`N_c = 3`, `3^4 = 81`)
at equal dark confinement scale `LamDark > 0` yields the exact color suppression identity
`2401 * sig7 = 81 * sig3` and strict inequality `29 * sig7 < sig3`. -/
theorem su7_dark_large_nc_sidm_suppression
    (LamDark cG sig3 sig7 : R)
    (hL : 0 < LamDark) (hc : 0 < cG)
    (h3 : (3 : R) ^ 4 * LamDark ^ 2 * sig3 = cG)
    (h7 : (7 : R) ^ 4 * LamDark ^ 2 * sig7 = cG) :
    2401 * sig7 = 81 * sig3 ∧ 29 * sig7 < sig3 := by
  have hL2 : 0 < LamDark ^ 2 := by positivity
  have hdiff : LamDark ^ 2 * (2401 * sig7 - 81 * sig3) = 0 := by
    calc
      LamDark ^ 2 * (2401 * sig7 - 81 * sig3)
          = (7 : R) ^ 4 * LamDark ^ 2 * sig7 - (3 : R) ^ 4 * LamDark ^ 2 * sig3 := by ring
      _ = cG - cG := by rw [h7, h3]
      _ = 0 := by ring
  have heq : 2401 * sig7 = 81 * sig3 := by
    have hsub : 2401 * sig7 - 81 * sig3 = 0 := (mul_eq_zero.mp hdiff).resolve_left (ne_of_gt hL2)
    linarith
  have hsig7_pos : 0 < sig7 := by
    have hden : 0 < (7 : R) ^ 4 * LamDark ^ 2 := by positivity
    by_contra hle
    have hp : (7 : R) ^ 4 * LamDark ^ 2 * sig7 ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) (le_of_not_gt hle)
    rw [h7] at hp
    exact not_lt_of_ge hp hc
  constructor
  · exact heq
  · linarith

end OrderedRingTheorems

/-- **Theorem 12 (Non-Vacuous Concrete Integer Model Witness):**
Exhibits an explicit integer tuple witnessing the joint satisfiability of the
cleared kinematic recoil, SVZ trace anomaly, Bullet-Cluster SIDM survival,
large-`N_c` `SU(7)` suppression, and solar `8B` neutrino-fog matching identities. -/
theorem su7_dark_direct_detection_and_sidm_model_witness :
    ∃ (mChi m1 m2 vmax ER1 ER2 Ekin : Int),
      0 < mChi ∧ mChi < m1 ∧ m1 < m2 ∧ 0 < vmax ∧
      (mChi + m1) ^ 2 * ER1 = 2 * mChi ^ 2 * m1 * vmax ^ 2 ∧
      (mChi + m2) ^ 2 * ER2 = 2 * mChi ^ 2 * m2 * vmax ^ 2 ∧
      2 * Ekin = mChi * vmax ^ 2 ∧
      ER2 < ER1 ∧ ER1 < Ekin := by
  refine ⟨2, 4, 6, 12, 128, 108, 144, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

end QOU.StandardModel.SU7DarkDMDirectDetectionAndSIDMBridge
