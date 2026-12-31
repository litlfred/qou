/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# CMB Recombination, Sound Horizon (`r_s`, `theta_s`), Baryon Loading & Hubble-Tension Audit Bridge

Exact Stage-`T2` commutative-ring and strictly-ordered-ring algebraic identities
for QOU's cosmic microwave background recombination (`z_* ~ 1089`), sound horizon
(`r_s`, `r_drag`, `theta_s`), `SU(7)_dark` dark-radiation entropy dilution (`#21810`),
BBN helium Silk-damping coupling (`#21833`), Bring-Schwinger recombination `alpha_EM`
elasticity lock (`#21857`), and the honest `Planck` vs `SH0ES` Hubble-tension audit:

1. **Baryon-Photon Sound Speed Deceleration** (`baryon_photon_sound_speed_deceleration`):
   exact cleared `3 * (1 + R_b) * c_s^2 = c^2` forces `3 * c_s^2 < c^2` for `R_b > 0`.
2. **Odd/Even Acoustic Peak Baryon Asymmetry** (`acoustic_odd_even_peak_baryon_asymmetry`):
   exact compression-vs-rarefaction enhancement `A_odd > A_even` and power asymmetry `12 A_0^2 R_b > 0`.
3. **Fixed-`theta_s` Sound-Horizon / `H_0` Inverse Scaling**
   (`acoustic_angle_sound_horizon_h0_inverse_scaling`, `hubble_tension_required_rs_shrinkage_bound`):
   exact cleared `H_1 * r_1 = H_2 * r_2` and strict `> 7%` `r_s` shrinkage whenever `H_2 > 1.08 H_1`.
4. **Acoustic Multipole Scale** (`acoustic_multipole_ell_A_and_peak_spacing`):
   exact cleared `ell_A * r_s = piVal * D_M`.
5. **`SU(7)_dark` Dark Radiation Entropy Dilution & Confinement Mandate**
   (`dark_radiation_entropy_dilution_scaling`, `su7_dark_gluon_dof_and_confinement_mandate`,
   `radiation_density_neff_monotonicity`): `g_gluon(SU(7)) = 96 = 6 * g_gluon(SU(3))`,
   strict dilution suppression with `g_dec`, and exact `Delta N_eff = 0` when confined (`g_d = 0`).
6. **Saha Recombination Rydberg Scaling & Reeb-Clock / Epoch Drift Lock**
   (`saha_recombination_rydberg_scaling_identity`, `cmb_alpha_bound_locks_epoch_q_drift`):
   exact `2 * C_S * T_rec = alpha^2 * m_e` and `kappa_Ryd = 2 * kappa_alpha` amplification.
7. **BBN Primordial Helium (`Y_p`) & CMB Silk-Damping Coupling**
   (`bbn_helium_silk_damping_coupling`): higher `Y_p` from extra `Delta N_eff` strictly increases
   Silk damping scale `r_D^2`, vetoing pure-`Delta N_eff` Hubble-tension resolutions.
8. **Non-Vacuous Concrete Integer Model Witness**
   (`cmb_sound_horizon_and_hubble_tension_model_witness`).
-/

namespace QOU.StandardModel.CMBSoundHorizonRecombinationAndHubbleTensionBridge

section CommRingAlgebra

variable {R : Type*} [CommRing R]

/-- **Theorem 4 (Acoustic Multipole Scale & Peak-Spacing Cleared Identity):**
From the cleared acoustic angle `theta_s * D_M = r_s` and multipole relation
`ell_A * theta_s = piVal`, multiplying through eliminates `theta_s` into the exact
polynomial identity `ell_A * r_s = piVal * D_M`. Moreover, for any two consecutive
acoustic peaks `ell_m = (m - phi) * ell_A` and `ell_{m+1} = (m + 1 - phi) * ell_A`,
their spacing equals `ell_A` identically. -/
theorem acoustic_multipole_ell_A_and_peak_spacing
    (theta_s D_M r_s ell_A piVal m phi ell_m ell_m1 : R)
    (htheta : theta_s * D_M = r_s)
    (hellA : ell_A * theta_s = piVal)
    (hm : ell_m = (m - phi) * ell_A)
    (hm1 : ell_m1 = (m + 1 - phi) * ell_A) :
    ell_A * r_s = piVal * D_M ∧ ell_m1 - ell_m = ell_A := by
  constructor
  · calc
      ell_A * r_s = ell_A * (theta_s * D_M) := by rw [← htheta]
      _ = (ell_A * theta_s) * D_M := by ring
      _ = piVal * D_M := by rw [hellA]
  · rw [hm, hm1]
    ring

/-- **Theorem 8 (Saha Recombination Rydberg Scaling & Differential-`q` Elasticity Identity):**
Under the cleared hydrogen Rydberg energy `2 * E_Ryd = alpha^2 * m_e` and Saha
recombination temperature `C_S * T_rec = E_Ryd`, we obtain `2 * C_S * T_rec = alpha^2 * m_e`.
In first-order log-elasticity variables, if `delta_ERyd = 2 * delta_alpha + delta_me`,
`delta_alpha = kappa_alpha * delta_q`, and `kappa_Ryd = 2 * kappa_alpha`, then at
fixed electron mass (`delta_me = 0`) the recombination fractional temperature shift
equals `kappa_Ryd * delta_q` identically. -/
theorem saha_recombination_rydberg_scaling_identity
    (E_Ryd alpha m_e C_S T_rec delta_ERyd delta_alpha delta_me kappa_alpha kappa_Ryd delta_q : R)
    (hRyd : 2 * E_Ryd = alpha ^ 2 * m_e)
    (hSaha : C_S * T_rec = E_Ryd)
    (hdRyd : delta_ERyd = 2 * delta_alpha + delta_me)
    (hdAlpha : delta_alpha = kappa_alpha * delta_q)
    (hkRyd : kappa_Ryd = 2 * kappa_alpha)
    (hme0 : delta_me = 0) :
    2 * C_S * T_rec = alpha ^ 2 * m_e ∧ delta_ERyd = kappa_Ryd * delta_q := by
  constructor
  · calc
      2 * C_S * T_rec = 2 * (C_S * T_rec) := by ring
      _ = 2 * E_Ryd := by rw [hSaha]
      _ = alpha ^ 2 * m_e := hRyd
  · rw [hdRyd, hme0, hdAlpha, hkRyd]
    ring

end CommRingAlgebra

section OrderedRingTheorems

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 1 (Baryon-Photon Sound Speed Deceleration):**
Given cleared baryon-to-photon momentum density ratio `4 * rho_g * R_b = 3 * rho_b`
and cleared baryon-photon sound speed `3 * (1 + R_b) * cs2 = c2` with positive
`rho_g, rho_b, c2`, prove:
1. `0 < R_b` (positive baryon loading),
2. `(4 * rho_g + 3 * rho_b) * (3 * cs2) = 4 * rho_g * c2` (exact cleared density form),
3. `3 * cs2 < c2` (strict acoustic deceleration below the pure-radiation `c^2 / 3` limit). -/
theorem baryon_photon_sound_speed_deceleration
    (rho_g rho_b R_b cs2 c2 : R)
    (hrg : 0 < rho_g) (hrb : 0 < rho_b) (hc2 : 0 < c2)
    (hRb : 4 * rho_g * R_b = 3 * rho_b)
    (hcs : 3 * (1 + R_b) * cs2 = c2) :
    0 < R_b ∧
    (4 * rho_g + 3 * rho_b) * (3 * cs2) = 4 * rho_g * c2 ∧
    3 * cs2 < c2 := by
  have hRb_pos : 0 < R_b := by
    have hden : 0 < 4 * rho_g := by positivity
    have hrhs : 0 < 3 * rho_b := by positivity
    by_contra hle
    have hp : 4 * rho_g * R_b ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) (le_of_not_gt hle)
    rw [hRb] at hp
    exact not_lt_of_ge hp hrhs
  have hcs2_pos : 0 < cs2 := by
    have hden : 0 < 3 * (1 + R_b) := by positivity
    by_contra hle
    have hp : 3 * (1 + R_b) * cs2 ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) (le_of_not_gt hle)
    rw [hcs] at hp
    exact not_lt_of_ge hp hc2
  have hdens : (4 * rho_g + 3 * rho_b) * (3 * cs2) = 4 * rho_g * c2 := by
    calc
      (4 * rho_g + 3 * rho_b) * (3 * cs2)
          = (4 * rho_g + 4 * rho_g * R_b) * (3 * cs2) := by rw [← hRb]
      _ = 4 * rho_g * (3 * (1 + R_b) * cs2) := by ring
      _ = 4 * rho_g * c2 := by rw [hcs]
  have hlt : 3 * cs2 < c2 := by
    have hsub : c2 - 3 * cs2 = 3 * R_b * cs2 := by
      calc
        c2 - 3 * cs2 = 3 * (1 + R_b) * cs2 - 3 * cs2 := by rw [← hcs]
        _ = 3 * R_b * cs2 := by ring
    have hpos : 0 < 3 * R_b * cs2 := by positivity
    linarith
  exact ⟨hRb_pos, hdens, hlt⟩

/-- **Theorem 2 (Odd/Even Acoustic Peak Baryon Asymmetry):**
Baryon inertia shifts the zero-point of acoustic oscillations in gravitational potential
wells, boosting odd (compression) peaks `A_odd = A0 * (1 + 3 * R_b)` relative to even
(rarefaction) peaks `A_even = A0 * (1 - 3 * R_b)`. Whenever `0 < A0` and `0 < R_b`:
1. `A_odd - A_even = 6 * A0 * R_b > 0` (`A_even < A_odd`),
2. `A_odd^2 - A_even^2 = 12 * A0^2 * R_b > 0` (`A_even^2 < A_odd^2`). -/
theorem acoustic_odd_even_peak_baryon_asymmetry
    (A0 R_b A_odd A_even : R)
    (hA0 : 0 < A0) (hRb : 0 < R_b)
    (hodd : A_odd = A0 * (1 + 3 * R_b))
    (heven : A_even = A0 * (1 - 3 * R_b)) :
    A_odd - A_even = 6 * A0 * R_b ∧
    A_even < A_odd ∧
    A_odd ^ 2 - A_even ^ 2 = 12 * A0 ^ 2 * R_b ∧
    A_even ^ 2 < A_odd ^ 2 := by
  have hdiff : A_odd - A_even = 6 * A0 * R_b := by rw [hodd, heven]; ring
  have hsq : A_odd ^ 2 - A_even ^ 2 = 12 * A0 ^ 2 * R_b := by rw [hodd, heven]; ring
  have hpos1 : 0 < 6 * A0 * R_b := by positivity
  have hpos2 : 0 < 12 * A0 ^ 2 * R_b := by positivity
  refine ⟨hdiff, ?_, hsq, ?_⟩
  · linarith
  · linarith

/-- **Theorem 3 (Fixed-`theta_s` Sound-Horizon / `H_0` Inverse Scaling Law):**
At fixed acoustic angle `theta_s` (`theta_s * D_i = r_i`) and fixed dimensionless
late-time distance integral `I0` (`H_i * D_i = I0`), both cosmologies satisfy
`H_i * r_i = theta_s * I0`, so `H_1 * r_1 = H_2 * r_2`. Consequently, raising
`H_0` (`0 < H_1 < H_2`) strictly forces shrinking the sound horizon (`r_2 < r_1`). -/
theorem acoustic_angle_sound_horizon_h0_inverse_scaling
    (theta_s I0 H1 H2 D1 D2 r1 r2 : R)
    (hH1 : 0 < H1) (hH12 : H1 < H2) (hr2 : 0 < r2)
    (ht1 : theta_s * D1 = r1) (ht2 : theta_s * D2 = r2)
    (hd1 : H1 * D1 = I0) (hd2 : H2 * D2 = I0) :
    H1 * r1 = theta_s * I0 ∧
    H1 * r1 = H2 * r2 ∧
    r2 < r1 := by
  have hprod1 : H1 * r1 = theta_s * I0 := by
    calc
      H1 * r1 = H1 * (theta_s * D1) := by rw [← ht1]
      _ = theta_s * (H1 * D1) := by ring
      _ = theta_s * I0 := by rw [hd1]
  have hprod2 : H2 * r2 = theta_s * I0 := by
    calc
      H2 * r2 = H2 * (theta_s * D2) := by rw [← ht2]
      _ = theta_s * (H2 * D2) := by ring
      _ = theta_s * I0 := by rw [hd2]
  have heq : H1 * r1 = H2 * r2 := by rw [hprod1, hprod2]
  have hlt : r2 < r1 := by
    have hH2 : 0 < H2 := lt_trans hH1 hH12
    by_contra hle
    have hge : r1 ≤ r2 := le_of_not_gt hle
    have hstep1 : H1 * r1 ≤ H1 * r2 := mul_le_mul_of_nonneg_left hge (le_of_lt hH1)
    have hstep2 : H1 * r2 < H2 * r2 := mul_lt_mul_of_pos_right hH12 hr2
    have hstrict : H1 * r1 < H2 * r2 := lt_of_le_of_lt hstep1 hstep2
    rw [heq] at hstrict
    exact lt_irrefl _ hstrict
  exact ⟨hprod1, heq, hlt⟩

/-- **Theorem 5 (`SU(7)_dark` Dark-Radiation Entropy-Dilution Suppression & Confined Zero):**
Clearing the `(4/3)` entropy-dilution exponent by cubing gives
`g_dec^4 * dNeff^3 = C_ent * g_d^3 * g_nu^4` (`C_ent > 0, g_nu > 0`).
1. When the dark sector confines into massive glueballs (`g_d = 0` massless dark DOF at
   recombination), `dNeff = 0` identically.
2. For any non-zero massless dark DOF (`g_d > 0`), higher decoupling entropy DOF
   (`0 < g_dec1 < g_dec2`) strictly suppresses dark radiation (`dNeff2 < dNeff1`). -/
theorem dark_radiation_entropy_dilution_scaling
    (C_ent g_nu g_d g_dec1 g_dec2 dN0 dN1 dN2 : R)
    (hgd1 : 0 < g_dec1) (hgd12 : g_dec1 < g_dec2)
    (h0 : g_dec1 ^ 4 * dN0 ^ 3 = C_ent * (0 : R) ^ 3 * g_nu ^ 4)
    (h1 : g_dec1 ^ 4 * dN1 ^ 3 = C_ent * g_d ^ 3 * g_nu ^ 4)
    (h2 : g_dec2 ^ 4 * dN2 ^ 3 = C_ent * g_d ^ 3 * g_nu ^ 4)
    (hdN1 : 0 < dN1) :
    dN0 = 0 ∧ dN2 < dN1 := by
  have hgd2 : 0 < g_dec2 := lt_trans hgd1 hgd12
  have hzero : dN0 = 0 := by
    have h0' : g_dec1 ^ 4 * dN0 ^ 3 = 0 := by
      rw [h0]; ring
    have hden_ne : g_dec1 ^ 4 ≠ 0 := ne_of_gt (by positivity)
    have hcube : dN0 ^ 3 = 0 := (mul_eq_zero.mp h0').resolve_left hden_ne
    have hmul : dN0 * (dN0 * dN0) = 0 := by
      calc
        dN0 * (dN0 * dN0) = dN0 ^ 3 := by ring
        _ = 0 := hcube
    rcases mul_eq_zero.mp hmul with h | h
    · exact h
    · exact (mul_eq_zero.mp h).elim id id
  have hlt : dN2 < dN1 := by
    have hg4 : g_dec1 ^ 4 < g_dec2 ^ 4 := by
      have hsq : g_dec1 ^ 2 < g_dec2 ^ 2 := by nlinarith
      nlinarith
    have hdN1_3 : 0 < dN1 ^ 3 := by positivity
    by_contra hle
    have hge : dN1 ≤ dN2 := le_of_not_gt hle
    have hcube_le : dN1 ^ 3 ≤ dN2 ^ 3 := by
      have hsq : dN1 ^ 2 ≤ dN2 ^ 2 := by nlinarith
      nlinarith
    have hstep1 : g_dec1 ^ 4 * dN1 ^ 3 < g_dec2 ^ 4 * dN1 ^ 3 :=
      mul_lt_mul_of_pos_right hg4 hdN1_3
    have hstep2 : g_dec2 ^ 4 * dN1 ^ 3 ≤ g_dec2 ^ 4 * dN2 ^ 3 :=
      mul_le_mul_of_nonneg_left hcube_le (le_of_lt (by positivity))
    have hstrict : g_dec1 ^ 4 * dN1 ^ 3 < g_dec2 ^ 4 * dN2 ^ 3 := lt_of_lt_of_le hstep1 hstep2
    rw [h1, h2] at hstrict
    exact lt_irrefl _ hstrict
  exact ⟨hzero, hlt⟩

/-- **Theorem 6 (`SU(7)_dark` Unconfined Gluon DOF = `96` & Confinement Mandate):**
A pure `SU(N_c)` Yang-Mills gauge sector carries `g_gluon(N_c) = 2 * (N_c^2 - 1)`
helicity degrees of freedom above its confinement temperature. For `SU(7)_dark` (`N_c = 7`)
versus `SU(3)` (`N_c = 3`), `g_gluon(7) = 96 = 6 * 16 = 6 * g_gluon(3)`, so any
unconfined `SU(7)_dark` radiation contribution scales as `6x` that of unconfined `SU(3)`. -/
theorem su7_dark_gluon_dof_and_confinement_mandate
    (dN_unit dN_su3 dN_su7 : R)
    (hunit : 0 < dN_unit)
    (h3 : dN_su3 = (2 * ((3 : R) ^ 2 - 1)) * dN_unit)
    (h7 : dN_su7 = (2 * ((7 : R) ^ 2 - 1)) * dN_unit) :
    (2 * ((7 : R) ^ 2 - 1)) = 96 ∧
    (2 * ((3 : R) ^ 2 - 1)) = 16 ∧
    dN_su7 = 6 * dN_su3 ∧
    dN_su3 < dN_su7 := by
  have h96 : (2 * ((7 : R) ^ 2 - 1)) = 96 := by ring
  have h16 : (2 * ((3 : R) ^ 2 - 1)) = 16 := by ring
  have h6 : dN_su7 = 6 * dN_su3 := by rw [h7, h3]; ring
  have hlt : dN_su3 < dN_su7 := by
    rw [h7, h3]
    linarith
  exact ⟨h96, h16, h6, hlt⟩

/-- **Theorem 7 (Radiation Density & Matter-Radiation Equality Monotonicity in `N_eff`):**
Given `Omega_r(i) = Omega_g * (1 + c_nu * N_i)` and cleared matter-radiation equality
scale factor `Omega_m * a_eq(i) = Omega_r(i)` with positive `Omega_g, Omega_m, c_nu`:
adding dark radiation `N_1 < N_2` strictly increases `Omega_r` (`Omega_r1 < Omega_r2`)
and strictly delays matter-radiation equality (`a_eq1 < a_eq2`). -/
theorem radiation_density_neff_monotonicity
    (Omega_g Omega_m c_nu N1 N2 Or1 Or2 aeq1 aeq2 : R)
    (hOg : 0 < Omega_g) (hOm : 0 < Omega_m) (hc : 0 < c_nu) (hN : N1 < N2)
    (hOr1 : Or1 = Omega_g * (1 + c_nu * N1))
    (hOr2 : Or2 = Omega_g * (1 + c_nu * N2))
    (ha1 : Omega_m * aeq1 = Or1)
    (ha2 : Omega_m * aeq2 = Or2) :
    Or1 < Or2 ∧ aeq1 < aeq2 := by
  have hOr_lt : Or1 < Or2 := by
    have hdiff : Or2 - Or1 = Omega_g * c_nu * (N2 - N1) := by rw [hOr1, hOr2]; ring
    have hNpos : 0 < N2 - N1 := sub_pos.mpr hN
    have hpos : 0 < Omega_g * c_nu * (N2 - N1) := by positivity
    linarith
  have ha_lt : aeq1 < aeq2 := by
    by_contra hle
    have hge : aeq2 ≤ aeq1 := le_of_not_gt hle
    have hmul : Omega_m * aeq2 ≤ Omega_m * aeq1 := mul_le_mul_of_nonneg_left hge (le_of_lt hOm)
    rw [ha1, ha2] at hmul
    exact not_lt_of_ge hmul hOr_lt
  exact ⟨hOr_lt, ha_lt⟩

/-- **Theorem 9 (CMB `alpha_EM` Bound Locks Epoch `|Delta q / q_0|` Drift):**
If `abs_kappa * delta_q = delta_alpha` with `6 < abs_kappa` (as in QOU `#21857` where
`|kappa_alpha| = 6.8334 > 6` and `|kappa_Ryd| = 2 * |kappa_alpha| = 13.6668 > 13`) and
the CMB recombination bound `delta_alpha < B_alpha` holds with `0 ≤ delta_q`, then
`6 * delta_q < B_alpha` and `delta_q < B_q` whenever `B_alpha ≤ abs_kappa * B_q`. -/
theorem cmb_alpha_bound_locks_epoch_q_drift
    (abs_kappa delta_q delta_alpha B_alpha B_q : R)
    (hk6 : 6 < abs_kappa) (hdq : 0 ≤ delta_q)
    (hrel : abs_kappa * delta_q = delta_alpha)
    (hbnd : delta_alpha < B_alpha)
    (hBq : B_alpha ≤ abs_kappa * B_q) :
    6 * delta_q < B_alpha ∧ delta_q < B_q := by
  have hk_pos : 0 < abs_kappa := by linarith
  have h6 : 6 * delta_q < B_alpha := by
    have hle : 6 * delta_q ≤ abs_kappa * delta_q := mul_le_mul_of_nonneg_right (le_of_lt hk6) hdq
    linarith
  have hq : delta_q < B_q := by
    have hlt : abs_kappa * delta_q < abs_kappa * B_q := lt_of_lt_of_le (by rwa [hrel]) hBq
    by_contra hle
    have hge : B_q ≤ delta_q := le_of_not_gt hle
    have hmul : abs_kappa * B_q ≤ abs_kappa * delta_q := mul_le_mul_of_nonneg_left hge (le_of_lt hk_pos)
    exact not_lt_of_ge hmul hlt
  exact ⟨h6, hq⟩

/-- **Theorem 10 (BBN Primordial Helium `Y_p` & CMB Silk-Damping Coupling):**
Because `^4He` recombines prior to hydrogen, free-electron density per baryon scales as
`1 - Y_p`, so the cleared squared Silk damping scale satisfies `(1 - Y_p) * rD2 = C_D`
(`C_D > 0`, `Y_p < 1`). Raising `Y_p` (e.g. from extra `Delta N_eff > 0` in `#21833`)
strictly increases the Silk damping scale (`rD2_1 < rD2_2`), explaining the Planck
high-`ell` damping-tail veto on dark-radiation Hubble-tension fixes. -/
theorem bbn_helium_silk_damping_coupling
    (Yp1 Yp2 rD2_1 rD2_2 C_D : R)
    (hCD : 0 < C_D) (hYp12 : Yp1 < Yp2) (hYp2 : Yp2 < 1)
    (h1 : (1 - Yp1) * rD2_1 = C_D)
    (h2 : (1 - Yp2) * rD2_2 = C_D) :
    rD2_1 < rD2_2 := by
  have h1m2 : 0 < 1 - Yp2 := sub_pos.mpr hYp2
  have h1m_lt : 1 - Yp2 < 1 - Yp1 := by linarith
  have h1m1 : 0 < 1 - Yp1 := lt_trans h1m2 h1m_lt
  have hr1_pos : 0 < rD2_1 := by
    by_contra hle
    have hp : (1 - Yp1) * rD2_1 ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt h1m1) (le_of_not_gt hle)
    rw [h1] at hp
    exact not_lt_of_ge hp hCD
  by_contra hle
  have hge : rD2_2 ≤ rD2_1 := le_of_not_gt hle
  have hstep1 : (1 - Yp2) * rD2_2 ≤ (1 - Yp2) * rD2_1 :=
    mul_le_mul_of_nonneg_left hge (le_of_lt h1m2)
  have hstep2 : (1 - Yp2) * rD2_1 < (1 - Yp1) * rD2_1 :=
    mul_lt_mul_of_pos_right h1m_lt hr1_pos
  have hstrict : (1 - Yp2) * rD2_2 < (1 - Yp1) * rD2_1 := lt_of_le_of_lt hstep1 hstep2
  rw [h1, h2] at hstrict
  exact lt_irrefl _ hstrict

/-- **Theorem 11 (Hubble-Tension Required `> 7%` Sound-Horizon Shrinkage Bound):**
Under exact fixed-`theta_s` inverse scaling `H1 * r1 = H2 * r2` with `0 < H1 < H2` and
`0 < r2`:
1. `H2 * (r1 - r2) = (H2 - H1) * r1` (exact cleared fractional shrinkage),
2. Whenever `100 * H2 > 108 * H1` (as in `SH0ES 73.04` vs `Planck 67.36`, `+8.43%`),
   the sound horizon must shrink by strictly more than `7%` (`100 * (r1 - r2) > 7 * r1`). -/
theorem hubble_tension_required_rs_shrinkage_bound
    (H1 H2 r1 r2 : R)
    (hH1 : 0 < H1) (hr1 : 0 < r1)
    (hinv : H1 * r1 = H2 * r2)
    (h8pct : 108 * H1 < 100 * H2) :
    H2 * (r1 - r2) = (H2 - H1) * r1 ∧
    7 * r1 < 100 * (r1 - r2) := by
  have hH2 : 0 < H2 := by linarith
  have hfrac : H2 * (r1 - r2) = (H2 - H1) * r1 := by
    calc
      H2 * (r1 - r2) = H2 * r1 - H2 * r2 := by ring
      _ = H2 * r1 - H1 * r1 := by rw [← hinv]
      _ = (H2 - H1) * r1 := by ring
  have hshrink : 7 * r1 < 100 * (r1 - r2) := by
    have hcoeff : 7 * H2 < 100 * (H2 - H1) := by
      have h100 : 100 * H1 < 93 * H2 := by linarith
      linarith
    have hmul : H2 * (7 * r1) < H2 * (100 * (r1 - r2)) := by
      calc
        H2 * (7 * r1) = (7 * H2) * r1 := by ring
        _ < (100 * (H2 - H1)) * r1 := mul_lt_mul_of_pos_right hcoeff hr1
        _ = 100 * ((H2 - H1) * r1) := by ring
        _ = 100 * (H2 * (r1 - r2)) := by rw [← hfrac]
        _ = H2 * (100 * (r1 - r2)) := by ring
    by_contra hle
    have hge : 100 * (r1 - r2) ≤ 7 * r1 := le_of_not_gt hle
    have hp : H2 * (100 * (r1 - r2)) ≤ H2 * (7 * r1) :=
      mul_le_mul_of_nonneg_left hge (le_of_lt hH2)
    exact not_lt_of_ge hp hmul
  exact ⟨hfrac, hshrink⟩

end OrderedRingTheorems

/-- **Theorem 12 (Non-Vacuous Concrete Integer Model Witness):**
Exhibits an explicit integer tuple witnessing joint satisfiability of the cleared
baryon-photon sound speed deceleration, odd/even acoustic peak asymmetry, fixed-`theta_s`
inverse scaling with `> 7%` shrinkage, and `SU(7)` vs `SU(3)` gluon DOF scaling. -/
theorem cmb_sound_horizon_and_hubble_tension_model_witness :
    ∃ (R_b cs2 c2 H1 H2 r1 r2 : Int),
      0 < R_b ∧ 0 < cs2 ∧ 3 * (1 + R_b) * cs2 = c2 ∧ 3 * cs2 < c2 ∧
      0 < H1 ∧ 108 * H1 < 100 * H2 ∧ 0 < r2 ∧ H1 * r1 = H2 * r2 ∧
      7 * r1 < 100 * (r1 - r2) ∧ (2 * (7 ^ 2 - 1) : Int) = 96 := by
  refine ⟨1, 2, 12, 67, 73, 146, 134, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

end QOU.StandardModel.CMBSoundHorizonRecombinationAndHubbleTensionBridge
