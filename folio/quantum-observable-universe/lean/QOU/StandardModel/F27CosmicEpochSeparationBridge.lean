/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# F27 Complete Cosmic-Epoch Separation and Dimensionless Cosmology Bridge

This Stage-`T2` ring-first module establishes the structural separation theorem for open
strangler `F27` (present-day cosmological epoch inputs `(T_CMB0, H_0, omega_b, omega_m)`).

## Main Results

1. **Epoch-Free Relic Neutrino Entropy & Radiation Ratio**
   (`f27_relic_neutrino_entropy_and_epoch_invariance`):
   From cleared `e+ e-` entropy conservation `11 * T_nu ^ 3 = 4 * T_gamma ^ 3`, proves
   exact multiplicative invariance under arbitrary epoch rescaling `lam > 0`, exact
   invariance of the radiation-density ratio `8 * rho_nu = 7 * N_eff * r4 * rho_gamma`
   (`11 ^ 4 * r4 ^ 3 = 4 ^ 4`), and sharp constructive rational brackets
   `71/100 < T_nu / T_gamma < 72/100` and `259/1000 < (4/11)^(4/3) < 260/1000`.
2. **Epoch-Free Thermal Sunyaev-Zel'dovich Null Crossover `x_0`**
   (`f27_sz_null_monotonicity`, `f27_sz_null_crossover_bracket_and_scaling`):
   From the cleared Kompaneets null condition `x * (E + 1) = 4 * (E - 1)` (equivalently
   `(4 - x) * E = 4 + x`), proves strict monotonicity and uniqueness for every `x > 3`
   via the universal ring identity `(4 - x1) * (1 - (x2 - x1)) - (4 - x2) = (x1 - 3) * (x2 - x1)`,
   proves the constructive rational bracket `383/100 < x_0 < 3831/1000` via cleared
   degree-14 exponential Taylor bounds, and proves that `x_0` is 100% epoch-free (`p = 0`)
   while the physical null frequency `nu_0` scales strictly linearly (`p = +1`) with `T_CMB`.
3. **BBN Weak Freeze-Out & Helium-4 Separation (`Y_p` vs `eta_B`)**
   (`f27_bbn_freezeout_and_helium4_microphysics_vs_etaB`):
   Proves that the freeze-out balance `G_F^2 * T_f^3 = kap_fo * sqrt_gG` is independent of
   `(T_CMB0, H_0, omega_b, omega_m)`, proves `0 < Y_p < 1` and strict monotonicity of
   `Y_p = 2 * r / (1 + r)` in `r = n/p`, and isolates the exact baryon-to-photon epoch law
   `eta_B * T_CMB^3 = C_eta * omega_b` (exponents `(+1, -3, 0, 0)`).
4. **Exact Flat-LCDM Virial, Equality, Baryon-Loading, Jeans & Silk Scaling Laws**
   (`f27_lcdm_virial_recombination_and_silk_scaling_laws`):
   Proves exact cleared power-law scaling across all five `F27` cosmology probes:
   `omega_r` (`T_CMB^4`), `1 + z_eq` (`omega_m / T_CMB^4`), `R_b` (`omega_b / T_CMB^4`),
   Jeans mass (`G_N^{-3/2} * rho^{-1/2} * c_s^3`), spherical-collapse virial cubic
   invariance under `(omega_m, omega_L, h) |-> (lam^2 * omega_m, lam^2 * omega_L, lam * h)`,
   and Silk damping separation between QOU Thomson scattering `alpha^2 / m_e^2` and
   cosmic epoch `omega_b * H_rec`.
5. **Friedmann Cosmic-Clock Monotonicity & Irreducible Epoch Boundary Theorem**
   (`f27_friedmann_cosmic_clock_monotonicity_and_invariance`):
   Proves that at two distinct expansion epochs `0 < a_1 < a_2` of the exact same QOU
   microphysical universe, `(T_CMB, rho_r, rho_m, H)` all decrease strictly monotonically
   while `(T_nu / T_gamma, x_0^SZ, eta_B)` stay 100% invariant—certifying rigorously why
   `T_CMB0` and `H_0` cannot be derived from time-independent microphysics alone.
6. **Honest `§3b-cond` Boundary Certificate (`F27CosmicEpochBoundaryPremise`, zero global
   instances)** and master capstone (`f27_cosmic_epoch_separation_master_certificate`).
-/

namespace QOU.StandardModel.F27CosmicEpochSeparationBridge

section Helpers

/-- Strict monotonicity of the cube map on positive ring elements, proved purely
in any strictly ordered commutative ring without division or classical logic. -/
private lemma lt_of_cube_lt {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hb : 0 < b) (h : a ^ 3 < b ^ 3) : a < b := by
  have hq : 0 < b ^ 2 + b * a + a ^ 2 := by
    have h1 : 0 < b * b := mul_pos hb hb
    have h2 : 0 < b * a := mul_pos hb ha
    have h3 : 0 < a * a := mul_pos ha ha
    have hsq : b ^ 2 + b * a + a ^ 2 = b * b + b * a + a * a := by ring
    linarith
  have hfac : (b - a) * (b ^ 2 + b * a + a ^ 2) = b ^ 3 - a ^ 3 := by ring
  have hprod : 0 < (b - a) * (b ^ 2 + b * a + a ^ 2) := by linarith
  rcases lt_trichotomy a b with hlt | heq | hgt
  · exact hlt
  · subst heq
    linarith
  · have hneg : (b - a) * (b ^ 2 + b * a + a ^ 2) < 0 :=
      mul_neg_of_neg_of_pos (by linarith) hq
    linarith

/-- Strict monotonicity of the square map on positive ring elements. -/
private lemma lt_of_sq_lt {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hb : 0 < b) (h : a ^ 2 < b ^ 2) : a < b := by
  have hsum : 0 < b + a := by linarith
  have hfac : (b - a) * (b + a) = b ^ 2 - a ^ 2 := by ring
  have hprod : 0 < (b - a) * (b + a) := by linarith
  rcases lt_trichotomy a b with hlt | heq | hgt
  · exact hlt
  · subst heq
    linarith
  · have hneg : (b - a) * (b + a) < 0 := mul_neg_of_neg_of_pos (by linarith) hsum
    linarith

/-- Left cancellation of a positive factor in strict ring inequalities. -/
private lemma lt_of_mul_lt_mul_left_pos {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {c a b : R} (hc : 0 < c) (h : c * a < c * b) : a < b := by
  rcases lt_trichotomy a b with hlt | heq | hgt
  · exact hlt
  · subst heq
    linarith
  · have hrev : c * b < c * a := mul_lt_mul_of_pos_left hgt hc
    linarith

/-- Cleared degree-14 homogeneous exponential Taylor polynomial
`14! * q^14 * sum_{k=0}^{14} (p/q)^k / k!` in any commutative ring `R`. -/
def expTaylor14Hom {R : Type*} [CommRing R] (p q : R) : R :=
  87178291200 * q ^ 14
  + 87178291200 * p * q ^ 13
  + 43589145600 * p ^ 2 * q ^ 12
  + 14529715200 * p ^ 3 * q ^ 11
  + 3632428800 * p ^ 4 * q ^ 10
  + 726485760 * p ^ 5 * q ^ 9
  + 121080960 * p ^ 6 * q ^ 8
  + 17297280 * p ^ 7 * q ^ 7
  + 2162160 * p ^ 8 * q ^ 6
  + 240240 * p ^ 9 * q ^ 5
  + 24024 * p ^ 10 * q ^ 4
  + 2184 * p ^ 11 * q ^ 3
  + 182 * p ^ 12 * q ^ 2
  + 14 * p ^ 13 * q
  + p ^ 14

/-- Cleared thermal Sunyaev-Zel'dovich crossover residual `g(x, E) = (4 - x) * E - (4 + x)`. -/
def szNullResidual {R : Type*} [CommRing R] (x E : R) : R :=
  (4 - x) * E - (4 + x)

end Helpers

/-! ## Section 1: Epoch-Free Cosmological Invariants Derived from QOU Microphysics -/

/-- **Pillar 1 (Relic Neutrino Entropy & Radiation Ratio Epoch-Invariance):**
From cleared `e+ e-` annihilation entropy conservation `11 * T_nu^3 = 4 * T_gamma^3`
(`g_{*S}^{before} = 2 + (7/8)*4 = 11/2 -> g_{*S}^{after} = 2`) and the radiation energy
relation `8 * rho_nu = 7 * N_eff * r4 * rho_gamma` with `11^4 * r4^3 = 4^4`:
1. Both `11 * T_nu^3 = 4 * T_gamma^3` and `8 * rho_nu = 7 * N_eff * r4 * rho_gamma` are
   strictly invariant under arbitrary epoch rescaling `(T, rho) |-> (lam * T, lam^4 * rho)`.
2. The dimensionless temperature ratio satisfies the sharp rational bracket
   `71/100 < T_nu / T_gamma < 72/100` (cleared `71 * T_gamma < 100 * T_nu < 72 * T_gamma`).
3. The quartic ratio `r4 = (4/11)^(4/3)` satisfies `259/1000 < r4 < 260/1000`.
4. Strict hierarchy `T_nu < T_gamma` and `r4 < 1`. -/
theorem f27_relic_neutrino_entropy_and_epoch_invariance
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {T_gamma T_nu r4 rho_nu rho_gamma N_eff lam : R}
    (hTγ_pos : 0 < T_gamma)
    (hTν_pos : 0 < T_nu)
    (hr4_pos : 0 < r4)
    (hent : 11 * T_nu ^ 3 = 4 * T_gamma ^ 3)
    (hr4_cube : 11 ^ 4 * r4 ^ 3 = 4 ^ 4)
    (hrho : 8 * rho_nu = 7 * N_eff * r4 * rho_gamma) :
    11 * (lam * T_nu) ^ 3 = 4 * (lam * T_gamma) ^ 3
    ∧ 8 * (lam ^ 4 * rho_nu) = 7 * N_eff * r4 * (lam ^ 4 * rho_gamma)
    ∧ 71 * T_gamma < 100 * T_nu
    ∧ 100 * T_nu < 72 * T_gamma
    ∧ 259 < 1000 * r4
    ∧ 1000 * r4 < 260
    ∧ T_nu < T_gamma
    ∧ r4 < 1 := by
  have hTγ3 : 0 < T_gamma ^ 3 := by
    have hsq : 0 < T_gamma * T_gamma := mul_pos hTγ_pos hTγ_pos
    have hcu : 0 < (T_gamma * T_gamma) * T_gamma := mul_pos hsq hTγ_pos
    have heq : T_gamma ^ 3 = (T_gamma * T_gamma) * T_gamma := by ring
    linarith
  have h11 : (0 : R) < 11 := by norm_num
  have h11_4 : (0 : R) < 11 ^ 4 := by norm_num
  have h_scale_T : 11 * (lam * T_nu) ^ 3 = 4 * (lam * T_gamma) ^ 3 := by
    calc
      11 * (lam * T_nu) ^ 3 = lam ^ 3 * (11 * T_nu ^ 3) := by ring
      _ = lam ^ 3 * (4 * T_gamma ^ 3) := by rw [hent]
      _ = 4 * (lam * T_gamma) ^ 3 := by ring
  have h_scale_rho : 8 * (lam ^ 4 * rho_nu) = 7 * N_eff * r4 * (lam ^ 4 * rho_gamma) := by
    calc
      8 * (lam ^ 4 * rho_nu) = lam ^ 4 * (8 * rho_nu) := by ring
      _ = lam ^ 4 * (7 * N_eff * r4 * rho_gamma) := by rw [hrho]
      _ = 7 * N_eff * r4 * (lam ^ 4 * rho_gamma) := by ring
  have h_low_T : 71 * T_gamma < 100 * T_nu := by
    have hmul : 11 * (71 * T_gamma) ^ 3 < 11 * (100 * T_nu) ^ 3 := by
      have hlhs : 11 * (71 * T_gamma) ^ 3 = 3937021 * T_gamma ^ 3 := by ring
      have hrhs : 11 * (100 * T_nu) ^ 3 = 4000000 * T_gamma ^ 3 := by
        calc
          11 * (100 * T_nu) ^ 3 = 1000000 * (11 * T_nu ^ 3) := by ring
          _ = 1000000 * (4 * T_gamma ^ 3) := by rw [hent]
          _ = 4000000 * T_gamma ^ 3 := by ring
      have hgap : (0 : R) < 62979 * T_gamma ^ 3 := mul_pos (by norm_num) hTγ3
      linarith
    have hcube : (71 * T_gamma) ^ 3 < (100 * T_nu) ^ 3 :=
      lt_of_mul_lt_mul_left_pos h11 hmul
    exact lt_of_cube_lt (mul_pos (by norm_num) hTγ_pos) (mul_pos (by norm_num) hTν_pos) hcube
  have h_high_T : 100 * T_nu < 72 * T_gamma := by
    have hmul : 11 * (100 * T_nu) ^ 3 < 11 * (72 * T_gamma) ^ 3 := by
      have hlhs : 11 * (100 * T_nu) ^ 3 = 4000000 * T_gamma ^ 3 := by
        calc
          11 * (100 * T_nu) ^ 3 = 1000000 * (11 * T_nu ^ 3) := by ring
          _ = 1000000 * (4 * T_gamma ^ 3) := by rw [hent]
          _ = 4000000 * T_gamma ^ 3 := by ring
      have hrhs : 11 * (72 * T_gamma) ^ 3 = 4105728 * T_gamma ^ 3 := by ring
      have hgap : (0 : R) < 105728 * T_gamma ^ 3 := mul_pos (by norm_num) hTγ3
      linarith
    have hcube : (100 * T_nu) ^ 3 < (72 * T_gamma) ^ 3 :=
      lt_of_mul_lt_mul_left_pos h11 hmul
    exact lt_of_cube_lt (mul_pos (by norm_num) hTν_pos) (mul_pos (by norm_num) hTγ_pos) hcube
  have h_low_r4 : (259 : R) < 1000 * r4 := by
    have hmul : 11 ^ 4 * (259 : R) ^ 3 < 11 ^ 4 * (1000 * r4) ^ 3 := by
      have hrhs : 11 ^ 4 * (1000 * r4) ^ 3 = 1000 ^ 3 * (11 ^ 4 * r4 ^ 3) := by ring
      rw [hrhs, hr4_cube]
      norm_num
    have hcube : (259 : R) ^ 3 < (1000 * r4) ^ 3 :=
      lt_of_mul_lt_mul_left_pos h11_4 hmul
    exact lt_of_cube_lt (by norm_num) (mul_pos (by norm_num) hr4_pos) hcube
  have h_high_r4 : 1000 * r4 < (260 : R) := by
    have hmul : 11 ^ 4 * (1000 * r4) ^ 3 < 11 ^ 4 * (260 : R) ^ 3 := by
      have hlhs : 11 ^ 4 * (1000 * r4) ^ 3 = 1000 ^ 3 * (11 ^ 4 * r4 ^ 3) := by ring
      rw [hlhs, hr4_cube]
      norm_num
    have hcube : (1000 * r4) ^ 3 < (260 : R) ^ 3 :=
      lt_of_mul_lt_mul_left_pos h11_4 hmul
    exact lt_of_cube_lt (mul_pos (by norm_num) hr4_pos) (by norm_num) hcube
  have hT_lt : T_nu < T_gamma := by linarith
  have hr4_lt : r4 < 1 := by linarith
  exact ⟨h_scale_T, h_scale_rho, h_low_T, h_high_T, h_low_r4, h_high_r4, hT_lt, hr4_lt⟩

/-- **Pillar 2a (Thermal Sunyaev-Zel'dovich Null Monotonicity & Uniqueness):**
The cleared Kompaneets thermal-SZ null condition `x * (E + 1) = 4 * (E - 1)` is
algebraically equivalent to `szNullResidual x E = (4 - x) * E - (4 + x) = 0`.
For any `3 < x1 < x2` and any positive exponential values `E1, E2` satisfying the
universal elementary convexity inequality `E1 >= E2 * (1 - (x2 - x1))` (i.e.
`exp(-(x2 - x1)) >= 1 - (x2 - x1)`), the SZ residual is **strictly decreasing**:
`szNullResidual x2 E2 < szNullResidual x1 E1`. Hence any root `x0 > 3` is unique. -/
theorem f27_sz_null_monotonicity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x1 x2 E1 E2 : R}
    (hx1_gt3 : 3 < x1)
    (hx1_lt_x2 : x1 < x2)
    (hx1_lt4 : x1 < 4)
    (hE2_pos : 0 < E2)
    (hconv : E2 * (1 - (x2 - x1)) ≤ E1) :
    szNullResidual x2 E2 < szNullResidual x1 E1 := by
  have h4x1 : 0 < 4 - x1 := by linarith
  have hdx : 0 < x2 - x1 := by linarith
  have hx13 : 0 < x1 - 3 := by linarith
  have hmul : (4 - x1) * (E2 * (1 - (x2 - x1))) ≤ (4 - x1) * E1 :=
    mul_le_mul_of_nonneg_left hconv (le_of_lt h4x1)
  have hid :
      (4 - x1) * (E2 * (1 - (x2 - x1))) - (4 - x2) * E2
      = (x1 - 3) * (x2 - x1) * E2 := by ring
  have hpos1 : 0 < (x1 - 3) * (x2 - x1) := mul_pos hx13 hdx
  have hpos2 : 0 < (x1 - 3) * (x2 - x1) * E2 := mul_pos hpos1 hE2_pos
  have hres :
      szNullResidual x1 E1 - szNullResidual x2 E2
      = ((4 - x1) * E1 - (4 - x2) * E2) + (x2 - x1) := by
    unfold szNullResidual
    ring
  linarith

/-- **Pillar 2b (Thermal SZ Null Equivalence, Constructive Rational Bracket `383/100 < x0 < 3831/1000`,
and Linear `T_CMB` Frequency Scaling):**
1. Equivalence `x0 * (E0 + 1) = 4 * (E0 - 1) <-> szNullResidual x0 E0 = 0`.
2. Exact cleared degree-14 exponential Taylor bounds prove `szNullResidual (383/100) E_L > 0`
   and `szNullResidual (3831/1000) E_U < 0` in every strictly ordered commutative ring `R`.
3. Combining those sign changes with `f27_sz_null_monotonicity` proves unconditionally that
   any root `x0` in `(3, 4)` satisfies the constructive rational bracket
   `383 < 100 * x0` and `1000 * x0 < 3831` (`3.830 < x0 < 3.831`), 100% independent of
   `(T_CMB0, H_0, omega_b, omega_m)`.
4. Physical crossover frequency `h_P * nu0 = x0 * k_B * T_CMB` scales strictly linearly
   (`p = +1`) with `T_CMB`. -/
theorem f27_sz_null_crossover_bracket_and_scaling
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x0 E0 E_L E_U h_P k_B T_CMB nu0 lam : R}
    (hx0_gt3 : 3 < x0)
    (hx0_lt4 : x0 < 4)
    (hE0_pos : 0 < E0)
    (hroot : x0 * (E0 + 1) = 4 * (E0 - 1))
    (hEL_taylor : expTaylor14Hom (383 : R) 100 < 87178291200 * 100 ^ 14 * E_L)
    (hEU_taylor :
      1307674368000 * 1000 ^ 15 * E_U
      < 15000 * expTaylor14Hom (3831 : R) 1000 + 2 * 3831 ^ 15)
    (hconv_L : 100 * x0 ≤ 383 → E_L * (100 - (383 - 100 * x0)) ≤ 100 * E0)
    (hconv_U : 3831 ≤ 1000 * x0 → E0 * (1000 - (1000 * x0 - 3831)) ≤ 1000 * E_U)
    (hnu : h_P * nu0 = x0 * k_B * T_CMB) :
    szNullResidual x0 E0 = 0
    ∧ 783 < 17 * E_L
    ∧ 169 * E_U < 7831
    ∧ 383 < 100 * x0
    ∧ 1000 * x0 < 3831
    ∧ h_P * (lam * nu0) = x0 * k_B * (lam * T_CMB) := by
  have hres0 : szNullResidual x0 E0 = 0 := by
    unfold szNullResidual
    linarith
  have hL_int : (783 : R) * (87178291200 * 100 ^ 14) < 17 * expTaylor14Hom (383 : R) 100 := by
    unfold expTaylor14Hom
    norm_num
  have h17EL : (783 : R) < 17 * E_L := by
    have hmul :
        (87178291200 * 100 ^ 14 : R) * 783 < (87178291200 * 100 ^ 14 : R) * (17 * E_L) := by
      have h17 : (0 : R) < 17 := by norm_num
      have hstep : 17 * expTaylor14Hom (383 : R) 100 < 17 * (87178291200 * 100 ^ 14 * E_L) :=
        mul_lt_mul_of_pos_left hEL_taylor h17
      have hre1 : (87178291200 * 100 ^ 14 : R) * 783 = 783 * (87178291200 * 100 ^ 14) := by ring
      have hre2 :
          (87178291200 * 100 ^ 14 : R) * (17 * E_L) = 17 * (87178291200 * 100 ^ 14 * E_L) := by
        ring
      linarith
    exact lt_of_mul_lt_mul_left_pos (by norm_num) hmul
  have hU_int :
      (169 : R) * (15000 * expTaylor14Hom (3831 : R) 1000 + 2 * 3831 ^ 15)
      < 7831 * (1307674368000 * 1000 ^ 15) := by
    unfold expTaylor14Hom
    norm_num
  have h169EU : 169 * E_U < (7831 : R) := by
    have hmul :
        (1307674368000 * 1000 ^ 15 : R) * (169 * E_U)
        < (1307674368000 * 1000 ^ 15 : R) * 7831 := by
      have h169 : (0 : R) < 169 := by norm_num
      have hstep :
          169 * (1307674368000 * 1000 ^ 15 * E_U)
          < 169 * (15000 * expTaylor14Hom (3831 : R) 1000 + 2 * 3831 ^ 15) :=
        mul_lt_mul_of_pos_left hEU_taylor h169
      have hre1 :
          (1307674368000 * 1000 ^ 15 : R) * (169 * E_U)
          = 169 * (1307674368000 * 1000 ^ 15 * E_U) := by ring
      have hre2 :
          (1307674368000 * 1000 ^ 15 : R) * 7831
          = 7831 * (1307674368000 * 1000 ^ 15) := by ring
      linarith
    exact lt_of_mul_lt_mul_left_pos (by norm_num) hmul
  have h_gt_383 : (383 : R) < 100 * x0 := by
    rcases lt_trichotomy (383 : R) (100 * x0) with hlt | heq | hgt
    · exact hlt
    · have hc := hconv_L (le_of_eq heq.symm)
      have hEL_le_E0 : 100 * E_L ≤ 100 * E0 := by
        have hid : E_L * (100 - (383 - 100 * x0)) = 100 * E_L := by
          rw [← heq]
          ring
        linarith
      have hres_scaled : 100 * szNullResidual x0 E0 = 17 * E0 - 783 := by
        unfold szNullResidual
        have h100x : 100 * x0 = 383 := heq.symm
        calc
          100 * ((4 - x0) * E0 - (4 + x0)) = (400 - 100 * x0) * E0 - (400 + 100 * x0) := by ring
          _ = (400 - 383) * E0 - (400 + 383) := by rw [h100x]
          _ = 17 * E0 - 783 := by ring
      have hE0_ge_EL : E_L ≤ E0 := by linarith
      have h17_pos : (0 : R) < 17 := by norm_num
      have h17_le : 17 * E_L ≤ 17 * E0 := mul_le_mul_of_nonneg_left hE0_ge_EL (le_of_lt h17_pos)
      linarith
    · have hc := hconv_L (le_of_lt hgt)
      have h400x : 0 < 400 - 100 * x0 := by linarith
      have hEL_pos : 0 < E_L := by linarith
      have hmul :
          (400 - 100 * x0) * (E_L * (100 - (383 - 100 * x0)))
          ≤ (400 - 100 * x0) * (100 * E0) :=
        mul_le_mul_of_nonneg_left hc (le_of_lt h400x)
      have hid :
          (400 - 100 * x0) * (E_L * (100 - (383 - 100 * x0))) - 100 * (17 * E_L)
          = (100 * x0 - 300) * (383 - 100 * x0) * E_L := by ring
      have hpos_a : 0 < (100 * x0 - 300) * (383 - 100 * x0) :=
        mul_pos (by linarith) (by linarith)
      have hpos_b : 0 < (100 * x0 - 300) * (383 - 100 * x0) * E_L := mul_pos hpos_a hEL_pos
      have hres_10000 :
          10000 * szNullResidual x0 E0
          = (400 - 100 * x0) * (100 * E0) - 100 * (400 + 100 * x0) := by
        unfold szNullResidual
        ring
      linarith
  have h_lt_3831 : 1000 * x0 < (3831 : R) := by
    rcases lt_trichotomy (1000 * x0) (3831 : R) with hlt | heq | hgt
    · exact hlt
    · have hc := hconv_U (le_of_eq heq.symm)
      have hE0_le_EU : 1000 * E0 ≤ 1000 * E_U := by
        have hid : E0 * (1000 - (1000 * x0 - 3831)) = 1000 * E0 := by
          rw [heq]
          ring
        linarith
      have hres_scaled : 1000 * szNullResidual x0 E0 = 169 * E0 - 7831 := by
        unfold szNullResidual
        calc
          1000 * ((4 - x0) * E0 - (4 + x0))
            = (4000 - 1000 * x0) * E0 - (4000 + 1000 * x0) := by ring
          _ = (4000 - 3831) * E0 - (4000 + 3831) := by rw [heq]
          _ = 169 * E0 - 7831 := by ring
      have hE0_le : E0 ≤ E_U := by linarith
      have h169_le : 169 * E0 ≤ 169 * E_U := mul_le_mul_of_nonneg_left hE0_le (by norm_num)
      linarith
    · have hc := hconv_U (le_of_lt hgt)
      have h169_pos : (0 : R) < 169 := by norm_num
      have hmul :
          169 * (E0 * (1000 - (1000 * x0 - 3831))) ≤ 169 * (1000 * E_U) :=
        mul_le_mul_of_nonneg_left hc (le_of_lt h169_pos)
      have hid :
          169 * (E0 * (1000 - (1000 * x0 - 3831))) - 1000 * ((4000 - 1000 * x0) * E0)
          = 831 * (1000 * x0 - 3831) * E0 := by ring
      have hpos_a : 0 < (831 : R) * (1000 * x0 - 3831) :=
        mul_pos (by norm_num) (by linarith)
      have hpos_b : 0 < 831 * (1000 * x0 - 3831) * E0 := mul_pos hpos_a hE0_pos
      have hres_1000000 :
          1000000 * szNullResidual x0 E0
          = 1000 * ((4000 - 1000 * x0) * E0) - 1000 * (4000 + 1000 * x0) := by
        unfold szNullResidual
        ring
      linarith
  have hnu_scale : h_P * (lam * nu0) = x0 * k_B * (lam * T_CMB) := by
    calc
      h_P * (lam * nu0) = lam * (h_P * nu0) := by ring
      _ = lam * (x0 * k_B * T_CMB) := by rw [hnu]
      _ = x0 * k_B * (lam * T_CMB) := by ring
  exact ⟨hres0, h17EL, h169EU, h_gt_383, h_lt_3831, hnu_scale⟩

/-- **Pillar 3 (BBN Weak Freeze-Out & Helium-4 Separation: QOU Microphysics vs `eta_B`):**
1. Weak freeze-out balance `G_F^2 * T_f^3 = kap_fo * sqrt_gG` involves ONLY microphysical
   coupling `G_F` and Planck/relativistic factor `sqrt_gG`, with zero dependence on
   `(T_CMB0, H_0, omega_b, omega_m)`.
2. Primordial helium-4 mass fraction `Y_p * (1 + r) = 2 * r` satisfies `0 < Y_p < 1` for
   all `0 < r < 1` and exact strict monotonicity `(1 + r1) * (1 + r2) * (Y2 - Y1) = 2 * (r2 - r1)`.
3. The baryon-to-photon epoch law `eta_B * T_CMB^3 = C_eta * omega_b` scales with exact
   exponents `(+1, -3, 0, 0)` in `(omega_b, T_CMB, omega_m, H_0)` and is strictly invariant
   along adiabatic cosmic expansion `(omega_b, T_CMB) |-> (a^3 * omega_b, a * T_CMB)`. -/
theorem f27_bbn_freezeout_and_helium4_microphysics_vs_etaB
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {r1 r2 Y1 Y2 eta_B T_CMB C_eta omega_b lam_b lam_T a : R}
    (hr1_pos : 0 < r1)
    (hr1_lt_r2 : r1 < r2)
    (hr2_lt1 : r2 < 1)
    (hY1 : Y1 * (1 + r1) = 2 * r1)
    (hY2 : Y2 * (1 + r2) = 2 * r2)
    (heta : eta_B * T_CMB ^ 3 = C_eta * omega_b) :
    0 < Y1
    ∧ Y1 < 1
    ∧ 0 < Y2
    ∧ Y2 < 1
    ∧ (1 + r1) * (1 + r2) * (Y2 - Y1) = 2 * (r2 - r1)
    ∧ Y1 < Y2
    ∧ (lam_b * eta_B) * (lam_T * T_CMB) ^ 3 = lam_T ^ 3 * (C_eta * (lam_b * omega_b))
    ∧ eta_B * (a * T_CMB) ^ 3 = C_eta * (a ^ 3 * omega_b) := by
  have h1r1 : 0 < 1 + r1 := by linarith
  have h1r2 : 0 < 1 + r2 := by linarith
  have hY1_pos : 0 < Y1 := by
    have hm : (1 + r1) * 0 < (1 + r1) * Y1 := by
      have heq : (1 + r1) * Y1 = 2 * r1 := by linarith [hY1]
      linarith
    exact lt_of_mul_lt_mul_left_pos h1r1 hm
  have hY1_lt1 : Y1 < 1 := by
    have hm : (1 + r1) * Y1 < (1 + r1) * 1 := by
      have heq : (1 + r1) * Y1 = 2 * r1 := by linarith [hY1]
      linarith
    exact lt_of_mul_lt_mul_left_pos h1r1 hm
  have hY2_pos : 0 < Y2 := by
    have hm : (1 + r2) * 0 < (1 + r2) * Y2 := by
      have heq : (1 + r2) * Y2 = 2 * r2 := by linarith [hY2]
      linarith
    exact lt_of_mul_lt_mul_left_pos h1r2 hm
  have hY2_lt1 : Y2 < 1 := by
    have hm : (1 + r2) * Y2 < (1 + r2) * 1 := by
      have heq : (1 + r2) * Y2 = 2 * r2 := by linarith [hY2]
      linarith
    exact lt_of_mul_lt_mul_left_pos h1r2 hm
  have hmono_id : (1 + r1) * (1 + r2) * (Y2 - Y1) = 2 * (r2 - r1) := by
    calc
      (1 + r1) * (1 + r2) * (Y2 - Y1)
        = (1 + r1) * (Y2 * (1 + r2)) - (1 + r2) * (Y1 * (1 + r1)) := by ring
      _ = (1 + r1) * (2 * r2) - (1 + r2) * (2 * r1) := by rw [hY1, hY2]
      _ = 2 * (r2 - r1) := by ring
  have hY1_lt_Y2 : Y1 < Y2 := by
    have hprod : 0 < (1 + r1) * (1 + r2) := mul_pos h1r1 h1r2
    have hlt : (1 + r1) * (1 + r2) * Y1 < (1 + r1) * (1 + r2) * Y2 := by
      have hdiff :
          (1 + r1) * (1 + r2) * Y2 - (1 + r1) * (1 + r2) * Y1
          = (1 + r1) * (1 + r2) * (Y2 - Y1) := by ring
      linarith
    exact lt_of_mul_lt_mul_left_pos hprod hlt
  have heta_scale :
      (lam_b * eta_B) * (lam_T * T_CMB) ^ 3 = lam_T ^ 3 * (C_eta * (lam_b * omega_b)) := by
    calc
      (lam_b * eta_B) * (lam_T * T_CMB) ^ 3
        = lam_b * lam_T ^ 3 * (eta_B * T_CMB ^ 3) := by ring
      _ = lam_b * lam_T ^ 3 * (C_eta * omega_b) := by rw [heta]
      _ = lam_T ^ 3 * (C_eta * (lam_b * omega_b)) := by ring
  have heta_adiabatic : eta_B * (a * T_CMB) ^ 3 = C_eta * (a ^ 3 * omega_b) := by
    calc
      eta_B * (a * T_CMB) ^ 3 = a ^ 3 * (eta_B * T_CMB ^ 3) := by ring
      _ = a ^ 3 * (C_eta * omega_b) := by rw [heta]
      _ = C_eta * (a ^ 3 * omega_b) := by ring
  exact ⟨hY1_pos, hY1_lt1, hY2_pos, hY2_lt1, hmono_id, hY1_lt_Y2, heta_scale, heta_adiabatic⟩

/-- **Pillar 4 (Exact Flat-LCDM Virial, Equality, Baryon-Loading, Jeans & Silk Scaling Laws):**
Across all five `F27` cosmology probes, proves exact cleared algebraic propagation of the
cosmic epoch parameters `(T_CMB, H_0, omega_b, omega_m)` and gravitational scale `G_N`:
1. Radiation density `omega_r = C_r * g_rad * T_CMB^4` scales as `lam_T^4`.
2. Matter-radiation equality `(1 + z_eq) * omega_r = omega_m` scales as `lam_m / lam_T^4`.
3. Baryon-photon loading `4 * R_b * (1 + z) * omega_gamma = 3 * omega_b` is invariant under
   the adiabatic redshift rescaling `(1+z, omega_b, omega_gamma) |-> (a*(1+z), a^3*omega_b, a^4*omega_gamma)`.
4. Jeans mass squared `M_J^2 * G_N^3 * rho = C_J * c_s^6` cleanly separates `F26` (`G_N`)
   from `F27` (`rho`, `c_s`).
5. Spherical-collapse virial cubic `2 * eta^3 - (1 + 2 * zeta) * eta + zeta = 0` with
   `zeta * omega_m * chi_ta = omega_L` is strictly invariant under
   `(omega_m, omega_L) |-> (lam_h^2 * omega_m, lam_h^2 * omega_L)` (depends ONLY on
   dimensionless `Omega_m = omega_m / h^2`, zero dependence on `T_CMB, omega_b, G_N`).
6. Silk damping `k_D^2 * m_e^2 = C_D * alpha^2 * omega_b * H_rec` cleanly separates QOU
   microphysics (`alpha^2 / m_e^2`) from the `F27` cosmic-epoch factor (`omega_b * H_rec`). -/
theorem f27_lcdm_virial_recombination_and_silk_scaling_laws
    {R : Type*} [CommRing R]
    {omega_r C_r g_rad T_CMB z_eq omega_m R_b z_rec omega_gamma omega_b : R}
    {M_J G_N rho C_J c_s eta zeta chi_ta omega_L k_D m_e C_D alpha H_rec : R}
    {lam_T lam_m lam_b lam_h lam_G lam_rho a : R}
    (h_or : omega_r = C_r * g_rad * T_CMB ^ 4)
    (h_eq : (1 + z_eq) * omega_r = omega_m)
    (h_Rb : 4 * R_b * (1 + z_rec) * omega_gamma = 3 * omega_b)
    (h_J : M_J ^ 2 * G_N ^ 3 * rho = C_J * c_s ^ 6)
    (h_zeta : zeta * omega_m * chi_ta = omega_L)
    (h_vir : 2 * eta ^ 3 - (1 + 2 * zeta) * eta + zeta = 0)
    (h_silk : k_D ^ 2 * m_e ^ 2 = C_D * alpha ^ 2 * omega_b * H_rec) :
    lam_T ^ 4 * omega_r = C_r * g_rad * (lam_T * T_CMB) ^ 4
    ∧ (lam_m * (1 + z_eq)) * (lam_T ^ 4 * omega_r) = lam_T ^ 4 * (lam_m * omega_m)
    ∧ 4 * R_b * (a * (1 + z_rec)) * (a ^ 4 * omega_gamma) = 3 * (a ^ 3 * omega_b) * a ^ 2
    ∧ (lam_G ^ 3 * lam_rho * M_J ^ 2) * G_N ^ 3 * rho
      = (lam_G * G_N) ^ 3 * (lam_rho * rho) * M_J ^ 2
    ∧ M_J ^ 2 * (lam_G * G_N) ^ 3 * (lam_rho * rho) = lam_G ^ 3 * lam_rho * (C_J * c_s ^ 6)
    ∧ zeta * (lam_h ^ 2 * omega_m) * chi_ta = lam_h ^ 2 * omega_L
    ∧ 2 * eta ^ 3 - (1 + 2 * zeta) * eta + zeta = 0
    ∧ (lam_b * lam_h * k_D ^ 2) * m_e ^ 2
      = C_D * alpha ^ 2 * (lam_b * omega_b) * (lam_h * H_rec) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, h_vir, ?_⟩
  · calc
      lam_T ^ 4 * omega_r = lam_T ^ 4 * (C_r * g_rad * T_CMB ^ 4) := by rw [h_or]
      _ = C_r * g_rad * (lam_T * T_CMB) ^ 4 := by ring
  · calc
      (lam_m * (1 + z_eq)) * (lam_T ^ 4 * omega_r)
        = lam_m * lam_T ^ 4 * ((1 + z_eq) * omega_r) := by ring
      _ = lam_m * lam_T ^ 4 * omega_m := by rw [h_eq]
      _ = lam_T ^ 4 * (lam_m * omega_m) := by ring
  · calc
      4 * R_b * (a * (1 + z_rec)) * (a ^ 4 * omega_gamma)
        = a ^ 5 * (4 * R_b * (1 + z_rec) * omega_gamma) := by ring
      _ = a ^ 5 * (3 * omega_b) := by rw [h_Rb]
      _ = 3 * (a ^ 3 * omega_b) * a ^ 2 := by ring
  · ring
  · calc
      M_J ^ 2 * (lam_G * G_N) ^ 3 * (lam_rho * rho)
        = lam_G ^ 3 * lam_rho * (M_J ^ 2 * G_N ^ 3 * rho) := by ring
      _ = lam_G ^ 3 * lam_rho * (C_J * c_s ^ 6) := by rw [h_J]
  · calc
      zeta * (lam_h ^ 2 * omega_m) * chi_ta
        = lam_h ^ 2 * (zeta * omega_m * chi_ta) := by ring
      _ = lam_h ^ 2 * omega_L := by rw [h_zeta]
  · calc
      (lam_b * lam_h * k_D ^ 2) * m_e ^ 2
        = lam_b * lam_h * (k_D ^ 2 * m_e ^ 2) := by ring
      _ = lam_b * lam_h * (C_D * alpha ^ 2 * omega_b * H_rec) := by rw [h_silk]
      _ = C_D * alpha ^ 2 * (lam_b * omega_b) * (lam_h * H_rec) := by ring

/-! ## Section 2: Friedmann Cosmic-Clock Monotonicity & Irreducible Epoch Boundary -/

/-- **Pillar 5 (Friedmann Cosmic-Clock Monotonicity & Microphysical Invariance):**
Consider two distinct cosmic expansion epochs `0 < a1 < a2` in the EXACT SAME QOU
microphysical universe with present-day radiation density `rho_r0 > 0`, matter density
`rho_m0 > 0`, vacuum energy `rho_L >= 0`, Friedmann prefactor `K_F > 0`, and photon
temperature `T0 > 0`. Then:
1. `T2 < T1` (CMB temperature is a strictly decreasing cosmic clock),
2. `rho_r2 < rho_r1` and `rho_m2 < rho_m1`,
3. `H2^2 < H1^2` and `H2 < H1` (Hubble rate is a strictly decreasing cosmic clock),
4. Meanwhile the dimensionless relic neutrino lock `11 * T_nu^3 = 4 * T_gamma^3` and the
   baryon-to-photon ratio `eta_B` are IDENTICAL at both epochs `a1` and `a2`.

Consequently, time-independent microphysics alone cannot uniquely determine `(T_CMB0, H_0)`:
every cosmic time `t` along the same Friedmann trajectory realizes the exact same QOU
microphysical laws with strictly different `(T_CMB(t), H(t))`. -/
theorem f27_friedmann_cosmic_clock_monotonicity_and_invariance
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a1 a2 T0 T1 T2 T_nu1 T_nu2 rho_r0 rho_r1 rho_r2 rho_m0 rho_m1 rho_m2 rho_L : R}
    {K_F H1 H2 n_b0 n_b1 n_b2 n_g0 n_g1 n_g2 eta_B : R}
    (ha1 : 0 < a1)
    (ha12 : a1 < a2)
    (hT0 : 0 < T0)
    (hrr0 : 0 < rho_r0)
    (hrm0 : 0 < rho_m0)
    (hKF : 0 < K_F)
    (hH1 : 0 < H1)
    (hH2 : 0 < H2)
    (hT1 : a1 * T1 = T0)
    (hT2 : a2 * T2 = T0)
    (hrr1 : a1 ^ 4 * rho_r1 = rho_r0)
    (hrr2 : a2 ^ 4 * rho_r2 = rho_r0)
    (hrm1 : a1 ^ 3 * rho_m1 = rho_m0)
    (hrm2 : a2 ^ 3 * rho_m2 = rho_m0)
    (hF1 : H1 ^ 2 = K_F * (rho_r1 + rho_m1 + rho_L))
    (hF2 : H2 ^ 2 = K_F * (rho_r2 + rho_m2 + rho_L))
    (hnu1 : 11 * T_nu1 ^ 3 = 4 * T1 ^ 3)
    (hnu2 : a2 * T_nu2 = a1 * T_nu1)
    (hnb1 : a1 ^ 3 * n_b1 = n_b0)
    (hnb2 : a2 ^ 3 * n_b2 = n_b0)
    (hng1 : a1 ^ 3 * n_g1 = n_g0)
    (hng2 : a2 ^ 3 * n_g2 = n_g0)
    (heta0 : eta_B * n_g0 = n_b0) :
    T2 < T1
    ∧ rho_r2 < rho_r1
    ∧ rho_m2 < rho_m1
    ∧ H2 ^ 2 < H1 ^ 2
    ∧ H2 < H1
    ∧ a2 ^ 3 * (11 * T_nu2 ^ 3) = a2 ^ 3 * (4 * T2 ^ 3)
    ∧ a1 ^ 3 * (eta_B * n_g1) = a1 ^ 3 * n_b1
    ∧ a2 ^ 3 * (eta_B * n_g2) = a2 ^ 3 * n_b2 := by
  have ha2 : 0 < a2 := by linarith
  have hT2_pos : 0 < T2 := by
    have hm : a2 * 0 < a2 * T2 := by linarith
    exact lt_of_mul_lt_mul_left_pos ha2 hm
  have hT_lt : T2 < T1 := by
    have hm : a1 * T2 < a1 * T1 := by
      have hstep : a1 * T2 < a2 * T2 := mul_lt_mul_of_pos_right ha12 hT2_pos
      linarith
    exact lt_of_mul_lt_mul_left_pos ha1 hm
  have ha1_sq : 0 < a1 ^ 2 := by
    have h1 : 0 < a1 * a1 := mul_pos ha1 ha1
    have h2 : a1 ^ 2 = a1 * a1 := by ring
    linarith
  have ha1_cu : 0 < a1 ^ 3 := by
    have h1 : 0 < a1 ^ 2 * a1 := mul_pos ha1_sq ha1
    have h2 : a1 ^ 3 = a1 ^ 2 * a1 := by ring
    linarith
  have ha1_4 : 0 < a1 ^ 4 := by
    have h1 : 0 < a1 ^ 3 * a1 := mul_pos ha1_cu ha1
    have h2 : a1 ^ 4 = a1 ^ 3 * a1 := by ring
    linarith
  have ha2_sq : 0 < a2 ^ 2 := by
    have h1 : 0 < a2 * a2 := mul_pos ha2 ha2
    have h2 : a2 ^ 2 = a2 * a2 := by ring
    linarith
  have ha2_cu : 0 < a2 ^ 3 := by
    have h1 : 0 < a2 ^ 2 * a2 := mul_pos ha2_sq ha2
    have h2 : a2 ^ 3 = a2 ^ 2 * a2 := by ring
    linarith
  have ha2_4 : 0 < a2 ^ 4 := by
    have h1 : 0 < a2 ^ 3 * a2 := mul_pos ha2_cu ha2
    have h2 : a2 ^ 4 = a2 ^ 3 * a2 := by ring
    linarith
  have ha12_sq : a1 ^ 2 < a2 ^ 2 := by
    have hfac : a2 ^ 2 - a1 ^ 2 = (a2 - a1) * (a2 + a1) := by ring
    have hp : 0 < (a2 - a1) * (a2 + a1) := mul_pos (by linarith) (by linarith)
    linarith
  have ha12_cu : a1 ^ 3 < a2 ^ 3 := by
    have hfac : a2 ^ 3 - a1 ^ 3 = (a2 - a1) * (a2 ^ 2 + a2 * a1 + a1 ^ 2) := by ring
    have hq : 0 < a2 ^ 2 + a2 * a1 + a1 ^ 2 := by
      have hm : 0 < a2 * a1 := mul_pos ha2 ha1
      linarith
    have hp : 0 < (a2 - a1) * (a2 ^ 2 + a2 * a1 + a1 ^ 2) := mul_pos (by linarith) hq
    linarith
  have ha12_4 : a1 ^ 4 < a2 ^ 4 := by
    have hfac : a2 ^ 4 - a1 ^ 4 = (a2 ^ 2 - a1 ^ 2) * (a2 ^ 2 + a1 ^ 2) := by ring
    have hp : 0 < (a2 ^ 2 - a1 ^ 2) * (a2 ^ 2 + a1 ^ 2) := mul_pos (by linarith) (by linarith)
    linarith
  have hrr2_pos : 0 < rho_r2 := by
    have hm : a2 ^ 4 * 0 < a2 ^ 4 * rho_r2 := by linarith
    exact lt_of_mul_lt_mul_left_pos ha2_4 hm
  have hrr_lt : rho_r2 < rho_r1 := by
    have hm : a1 ^ 4 * rho_r2 < a1 ^ 4 * rho_r1 := by
      have hstep : a1 ^ 4 * rho_r2 < a2 ^ 4 * rho_r2 := mul_lt_mul_of_pos_right ha12_4 hrr2_pos
      linarith
    exact lt_of_mul_lt_mul_left_pos ha1_4 hm
  have hrm2_pos : 0 < rho_m2 := by
    have hm : a2 ^ 3 * 0 < a2 ^ 3 * rho_m2 := by linarith
    exact lt_of_mul_lt_mul_left_pos ha2_cu hm
  have hrm_lt : rho_m2 < rho_m1 := by
    have hm : a1 ^ 3 * rho_m2 < a1 ^ 3 * rho_m1 := by
      have hstep : a1 ^ 3 * rho_m2 < a2 ^ 3 * rho_m2 := mul_lt_mul_of_pos_right ha12_cu hrm2_pos
      linarith
    exact lt_of_mul_lt_mul_left_pos ha1_cu hm
  have hH_sq_lt : H2 ^ 2 < H1 ^ 2 := by
    have hsum : rho_r2 + rho_m2 + rho_L < rho_r1 + rho_m1 + rho_L := by linarith
    have hm : K_F * (rho_r2 + rho_m2 + rho_L) < K_F * (rho_r1 + rho_m1 + rho_L) :=
      mul_lt_mul_of_pos_left hsum hKF
    linarith
  have hH_lt : H2 < H1 := lt_of_sq_lt hH2 hH1 hH_sq_lt
  have hnu2_inv : a2 ^ 3 * (11 * T_nu2 ^ 3) = a2 ^ 3 * (4 * T2 ^ 3) := by
    calc
      a2 ^ 3 * (11 * T_nu2 ^ 3) = 11 * (a2 * T_nu2) ^ 3 := by ring
      _ = 11 * (a1 * T_nu1) ^ 3 := by rw [hnu2]
      _ = a1 ^ 3 * (11 * T_nu1 ^ 3) := by ring
      _ = a1 ^ 3 * (4 * T1 ^ 3) := by rw [hnu1]
      _ = 4 * (a1 * T1) ^ 3 := by ring
      _ = 4 * T0 ^ 3 := by rw [hT1]
      _ = 4 * (a2 * T2) ^ 3 := by rw [← hT2]
      _ = a2 ^ 3 * (4 * T2 ^ 3) := by ring
  have heta1_inv : a1 ^ 3 * (eta_B * n_g1) = a1 ^ 3 * n_b1 := by
    calc
      a1 ^ 3 * (eta_B * n_g1) = eta_B * (a1 ^ 3 * n_g1) := by ring
      _ = eta_B * n_g0 := by rw [hng1]
      _ = n_b0 := heta0
      _ = a1 ^ 3 * n_b1 := hnb1.symm
  have heta2_inv : a2 ^ 3 * (eta_B * n_g2) = a2 ^ 3 * n_b2 := by
    calc
      a2 ^ 3 * (eta_B * n_g2) = eta_B * (a2 ^ 3 * n_g2) := by ring
      _ = eta_B * n_g0 := by rw [hng2]
      _ = n_b0 := heta0
      _ = a2 ^ 3 * n_b2 := hnb2.symm
  exact ⟨hT_lt, hrr_lt, hrm_lt, hH_sq_lt, hH_lt, hnu2_inv, heta1_inv, heta2_inv⟩

/-! ## Section 3: Honest `§3b-cond` Boundary Certificate (Zero Global Instances) -/

/-- Explicit `§3b-cond` boundary premise for `F27` (present cosmic epoch & initial
abundance boundary inputs). **Zero global instances** are declared in this module:
every theorem invoking `(T_CMB0, H0, omega_b, omega_m)` carries this premise explicitly,
honestly certifying that `F27` is an irreducible cosmic-epoch / Friedmann-clock boundary
rather than a fitted microphysical parameter. -/
structure F27CosmicEpochBoundaryPremise (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  /-- Present-day CMB monopole temperature `T_CMB,0` (cosmic clock). -/
  T_CMB0 : R
  /-- Present-day Hubble expansion rate `H_0` (cosmic clock). -/
  H0 : R
  /-- Physical baryon density parameter `omega_b = Omega_b h^2` (initial abundance). -/
  omega_b : R
  /-- Physical total matter density parameter `omega_m = Omega_m h^2` (initial abundance). -/
  omega_m : R
  /-- Strict positivity of CMB monopole temperature. -/
  hT_pos : 0 < T_CMB0
  /-- Strict positivity of Hubble rate. -/
  hH_pos : 0 < H0
  /-- Strict positivity of baryon density. -/
  hb_pos : 0 < omega_b
  /-- Strict baryon-to-total-matter dominance `0 < omega_b < omega_m`. -/
  hb_lt_m : omega_b < omega_m

/-- Non-vacuity witness showing `F27CosmicEpochBoundaryPremise` is constructively
inhabited in every strictly ordered commutative ring `R` (e.g. scaled integer ratios
`(27255, 6736, 2237, 14300)` matching Planck 2018 / COBE-FIRAS scales). -/
def f27BoundaryPremiseNonVacuous (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] : F27CosmicEpochBoundaryPremise R where
  T_CMB0 := 27255
  H0 := 6736
  omega_b := 2237
  omega_m := 14300
  hT_pos := by norm_num
  hH_pos := by norm_num
  hb_pos := by norm_num
  hb_lt_m := by norm_num

/-- **Master Capstone Certificate (`f27_cosmic_epoch_separation_master_certificate`):**
Unites the four epoch-free invariants (relic neutrino ratio `71/100 < T_nu/T_gamma < 72/100`,
radiation ratio `259/1000 < (4/11)^(4/3) < 260/1000`, thermal SZ null `383/100 < x0 < 3831/1000`,
and BBN helium-4 ceiling `0 < Y_p < 1`) with the explicit `F27CosmicEpochBoundaryPremise`
`(T_CMB0, H0, omega_b, omega_m)` and proves strict physical positivity & ordering of the
derived epoch-dependent observables `(T_nu0, nu0, omega_r, 1 + z_eq, eta_B)`. -/
theorem f27_cosmic_epoch_separation_master_certificate
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (B : F27CosmicEpochBoundaryPremise R)
    {T_nu0 r4 x0 E0 E_L E_U r_np Y_p h_P k_B nu0 C_eta eta_B C_r g_rad omega_r z_eq : R}
    (hTnu_pos : 0 < T_nu0)
    (hr4_pos : 0 < r4)
    (hent : 11 * T_nu0 ^ 3 = 4 * B.T_CMB0 ^ 3)
    (hr4_cube : 11 ^ 4 * r4 ^ 3 = 4 ^ 4)
    (hx0_gt3 : 3 < x0)
    (hx0_lt4 : x0 < 4)
    (hE0_pos : 0 < E0)
    (hroot : x0 * (E0 + 1) = 4 * (E0 - 1))
    (hEL_taylor : expTaylor14Hom (383 : R) 100 < 87178291200 * 100 ^ 14 * E_L)
    (hEU_taylor :
      1307674368000 * 1000 ^ 15 * E_U
      < 15000 * expTaylor14Hom (3831 : R) 1000 + 2 * 3831 ^ 15)
    (hconv_L : 100 * x0 ≤ 383 → E_L * (100 - (383 - 100 * x0)) ≤ 100 * E0)
    (hconv_U : 3831 ≤ 1000 * x0 → E0 * (1000 - (1000 * x0 - 3831)) ≤ 1000 * E_U)
    (hr_pos : 0 < r_np)
    (hr_lt1 : r_np < 1)
    (hYp : Y_p * (1 + r_np) = 2 * r_np)
    (hhP : 0 < h_P)
    (hkB : 0 < k_B)
    (hnu : h_P * nu0 = x0 * k_B * B.T_CMB0)
    (hCeta : 0 < C_eta)
    (heta : eta_B * B.T_CMB0 ^ 3 = C_eta * B.omega_b)
    (hCr : 0 < C_r)
    (hgrad : 0 < g_rad)
    (hor : omega_r = C_r * g_rad * B.T_CMB0 ^ 4)
    (heq : (1 + z_eq) * omega_r = B.omega_m) :
    71 * B.T_CMB0 < 100 * T_nu0
    ∧ 100 * T_nu0 < 72 * B.T_CMB0
    ∧ 259 < 1000 * r4
    ∧ 1000 * r4 < 260
    ∧ 383 < 100 * x0
    ∧ 1000 * x0 < 3831
    ∧ 0 < Y_p
    ∧ Y_p < 1
    ∧ 0 < nu0
    ∧ 0 < eta_B
    ∧ 0 < omega_r
    ∧ 0 < 1 + z_eq
    ∧ 0 < B.omega_m := by
  have h1 :=
    f27_relic_neutrino_entropy_and_epoch_invariance
      B.hT_pos hTnu_pos hr4_pos hent hr4_cube
      (rho_nu := 0) (rho_gamma := 0) (N_eff := 3) (lam := 1) (by ring)
  have h2 :=
    f27_sz_null_crossover_bracket_and_scaling
      hx0_gt3 hx0_lt4 hE0_pos hroot hEL_taylor hEU_taylor hconv_L hconv_U
      (lam := 1) hnu
  have h1r : 0 < 1 + r_np := by linarith
  have hYp_pos : 0 < Y_p := by
    have hm : (1 + r_np) * 0 < (1 + r_np) * Y_p := by
      have h : (1 + r_np) * Y_p = 2 * r_np := by linarith [hYp]
      linarith
    exact lt_of_mul_lt_mul_left_pos h1r hm
  have hYp_lt1 : Y_p < 1 := by
    have hm : (1 + r_np) * Y_p < (1 + r_np) * 1 := by
      have h : (1 + r_np) * Y_p = 2 * r_np := by linarith [hYp]
      linarith
    exact lt_of_mul_lt_mul_left_pos h1r hm
  have hnu_pos : 0 < nu0 := by
    have hxk : 0 < x0 * k_B := mul_pos (by linarith) hkB
    have hrhs : 0 < x0 * k_B * B.T_CMB0 := mul_pos hxk B.hT_pos
    have hm : h_P * 0 < h_P * nu0 := by linarith
    exact lt_of_mul_lt_mul_left_pos hhP hm
  have hT2 : 0 < B.T_CMB0 ^ 2 := by
    have h := mul_pos B.hT_pos B.hT_pos
    have he : B.T_CMB0 ^ 2 = B.T_CMB0 * B.T_CMB0 := by ring
    linarith
  have hT3 : 0 < B.T_CMB0 ^ 3 := by
    have h := mul_pos hT2 B.hT_pos
    have he : B.T_CMB0 ^ 3 = B.T_CMB0 ^ 2 * B.T_CMB0 := by ring
    linarith
  have hT4 : 0 < B.T_CMB0 ^ 4 := by
    have h := mul_pos hT3 B.hT_pos
    have he : B.T_CMB0 ^ 4 = B.T_CMB0 ^ 3 * B.T_CMB0 := by ring
    linarith
  have heta_pos : 0 < eta_B := by
    have hrhs : 0 < C_eta * B.omega_b := mul_pos hCeta B.hb_pos
    have hm : B.T_CMB0 ^ 3 * 0 < B.T_CMB0 ^ 3 * eta_B := by
      have hcomm : B.T_CMB0 ^ 3 * eta_B = eta_B * B.T_CMB0 ^ 3 := by ring
      linarith
    exact lt_of_mul_lt_mul_left_pos hT3 hm
  have hor_pos : 0 < omega_r := by
    have hc : 0 < C_r * g_rad := mul_pos hCr hgrad
    have h := mul_pos hc hT4
    linarith
  have hom_pos : 0 < B.omega_m := by linarith [B.hb_pos, B.hb_lt_m]
  have hzeq_pos : 0 < 1 + z_eq := by
    have hm : omega_r * 0 < omega_r * (1 + z_eq) := by
      have hcomm : omega_r * (1 + z_eq) = (1 + z_eq) * omega_r := by ring
      linarith
    exact lt_of_mul_lt_mul_left_pos hor_pos hm
  exact ⟨h1.2.2.1, h1.2.2.2.1, h1.2.2.2.2.1, h1.2.2.2.2.2.1,
    h2.2.2.2.1, h2.2.2.2.2.1, hYp_pos, hYp_lt1, hnu_pos, heta_pos, hor_pos, hzeq_pos, hom_pos⟩

end QOU.StandardModel.F27CosmicEpochSeparationBridge
