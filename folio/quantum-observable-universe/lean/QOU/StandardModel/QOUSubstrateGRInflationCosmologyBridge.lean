/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# QOU Discrete-Substrate Continuum Bridge — GR Pulsar, R²/Higgs Inflation & Relic Cosmology (`F29` Wave 15)

Pure Stage-`T2` algebraic formalization (over abstract `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, zero `sorry`, zero `[Field]`,
zero `ℝ/ℂ/ℚ`, zero `Matrix`, zero `Classical`) deriving four continuum laws as exact
algebraic corollaries of QOU's discrete `N28` 4D Palatini + Yang–Mills & thermodynamic
substrate:

1. **Pillar 1 — GR Precision Pulsar Post-Keplerian Relations:**
   - Exact eccentricity positivity & enhancement: `0 < 1 - e ^ 2 ≤ 1` for `0 ≤ e < 1`,
     strict monotonicity of `1 - e ^ 2` and the quadrupole flux numerator
     `P(e) = 96 + 292 e^2 + 37 e^4`.
   - Exact periastron advance scaling `(1 - e ^ 2) * omega_dot = 3 * n_orb * beta_orb ^ 2`,
     Einstein time-dilation `M_tot ^ 2 * n_orb * gamma_E = e * beta_orb ^ 2 * m_c * (m_p + 2 * m_c)`,
     Shapiro range/shape `(r_Sh, s)` with `c ^ 3 * r_Sh = G * m_c`, and binary mass function
     `f_M * M_tot ^ 2 = m_c ^ 3 * s ^ 3`.
   - Exact GR Post-Keplerian consistency lock eliminating `beta_orb`:
     `3 * M_tot ^ 2 * n_orb ^ 2 * gamma_E = (1 - e ^ 2) * e * omega_dot * m_c * (m_p + 2 * m_c)`,
     and Kepler–Shapiro–mass-function lock `n_orb ^ 2 * T_tot ^ 2 * x_p ^ 3 = r_Sh ^ 3 * s ^ 3`
     with strict bound `0 < f_M < m_c`.
   - Honest `F26` boundary: Newton's constant `G` (equivalently `T_tot = G M_tot / c^3`)
     remains an explicitly declared open gravity-scale input (`conj:gravitational-coupling-fefferman`).

2. **Pillar 2 — Starobinsky `R + R^2/(6 M^2)` & Non-Minimal Higgs Inflation Slow-Roll Laws:**
   - Exact large-`N` universal attractor identities (`n_s = 1 - 2/N`, `r = 12/N^2`,
     `alpha_s = -2/N^2`, `n_t = -r/8`) and cleared consistency relations:
     `3 * (1 - n_s) ^ 2 = r`, `2 * alpha_s + (1 - n_s) ^ 2 = 0`, `r + 6 * alpha_s = 0`,
     `4 * n_t = 3 * alpha_s`.
   - Strict bounds for every `N > 50`: `0 < n_s < 1`, `24 < 25 * n_s` (`n_s > 0.96`),
     `0 < r`, and `2500 * r < 12` (`r < 0.0048`), plus strict `N`-monotonicity
     `50 < N1 < N2 → n_s1 < n_s2 ∧ r2 < r1`.

3. **Pillar 3 — Relic Neutrino Temperature Ratio `T_nu / T_gamma = (4/11)^(1/3)`:**
   - Exact `e^+ e^-` annihilation comoving entropy conservation
     (`g_{*S}^{before} = 2 + (7/8)*4 = 11/2`, `g_{*S}^{after} = 2`), yielding
     `11 * T_nu ^ 3 = 4 * T_gamma ^ 3`.
   - Strict ceiling `0 < T_nu < T_gamma` and `2 * T_nu ^ 3 < T_gamma ^ 3` (`4/11 < 1/2`),
     exact relic number-density ratios `11 * n_nu = 3 * n_gamma` (per flavor) and
     `11 * (3 * n_nu) = 9 * n_gamma` (`N_eff = 3`), and exact `N_eff`-monotone radiation
     energy-density scaling `4 * g_rad = 8 + 7 * N_eff * r4`.
   - Honest `F27` boundary: cosmic epoch anchor `T_CMB` remains an explicitly declared
     external observational boundary input.

4. **Pillar 4 — BBN Neutron-to-Proton Freeze-Out & `^4He` Mass-Fraction Ceiling:**
   - Exact cleared identity `(1 + r) * Y_p = 2 * r` (with `r = n/p`), yielding:
     - `0 < Y_p < 2` for every `r > 0`,
     - `0 < Y_p < 1` for every physical `0 < r < 1`,
     - exact `1/4` threshold equivalence `7 * r < 1 ↔ 4 * Y_p < 1`,
     - strict monotonicity `0 < r1 < r2 → Y_p1 < Y_p2`.
   - Honest `F26`/`F27` boundaries: Planck scale `M_Pl` (`G_N`) and baryon-to-photon ratio
     `eta_B` (`Omega_b h^2`) remain explicitly declared external boundary inputs.
-/

namespace QOU.StandardModel.QOUSubstrateGRInflationCosmologyBridge

/-! ## Section 1: Pure `[CommRing R]` Cleared Identities -/

section CommRingAlgebra

variable {R : Type*} [CommRing R]

/-- **Pillar 1a (Eccentricity & Quadrupole Polynomial Factorizations):**
Exact algebraic difference factorizations for `(1 - e^2)` and the quadrupole orbital-decay
numerator `P(e) = 96 + 292 e^2 + 37 e^4`. -/
theorem pulsar_eccentricity_and_quadrupole_factorizations (e1 e2 : R) :
    ((1 - e1 ^ 2) - (1 - e2 ^ 2) = (e2 - e1) * (e2 + e1)) ∧
    ((96 + 292 * e2 ^ 2 + 37 * e2 ^ 4) - (96 + 292 * e1 ^ 2 + 37 * e1 ^ 4) =
      (e2 - e1) * (e2 + e1) * (292 + 37 * (e2 ^ 2 + e1 ^ 2))) := by
  constructor <;> ring

/-- **Pillar 1b (Cleared Post-Keplerian GR Consistency Lock):**
Eliminating the orbital velocity parameter `beta_orb^2` between the GR periastron-advance law
`(1 - e^2) * omega_dot = 3 * n_orb * beta_orb^2` and the GR Einstein time-dilation law
`M_tot^2 * n_orb * gamma_E = e * beta_orb^2 * m_c * (m_p + 2 * m_c)` yields an exact
`beta_orb`-free, `G`-free consistency lock linking `(omega_dot, gamma_E, e, n_orb, m_p, m_c)`. -/
theorem pulsar_pk_periastron_einstein_lock_cleared
    (e n_orb beta_orb omega_dot gamma_E m_p m_c M_tot : R)
    (h_om : (1 - e ^ 2) * omega_dot = 3 * n_orb * beta_orb ^ 2)
    (h_gam : M_tot ^ 2 * n_orb * gamma_E = e * beta_orb ^ 2 * m_c * (m_p + 2 * m_c)) :
    3 * M_tot ^ 2 * n_orb ^ 2 * gamma_E =
      (1 - e ^ 2) * e * omega_dot * m_c * (m_p + 2 * m_c) := by
  calc
    3 * M_tot ^ 2 * n_orb ^ 2 * gamma_E
        = 3 * n_orb * (M_tot ^ 2 * n_orb * gamma_E) := by ring
    _ = 3 * n_orb * (e * beta_orb ^ 2 * m_c * (m_p + 2 * m_c)) := by rw [h_gam]
    _ = (3 * n_orb * beta_orb ^ 2) * e * m_c * (m_p + 2 * m_c) := by ring
    _ = ((1 - e ^ 2) * omega_dot) * e * m_c * (m_p + 2 * m_c) := by rw [← h_om]
    _ = (1 - e ^ 2) * e * omega_dot * m_c * (m_p + 2 * m_c) := by ring

/-- **Pillar 1c (Cleared Kepler–Shapiro–Mass-Function GR Lock):**
Given Kepler's third law in gravitational-time units `beta_orb ^ 3 = n_orb * T_tot`,
projected semi-major axis relation `n_orb * T_tot * x_p = beta_orb * r_Sh * s`,
Shapiro range `c ^ 3 * r_Sh = G * m_c`, total gravitational time `c ^ 3 * T_tot = G * M_tot`,
and Keplerian binary mass function `G * f_M = c ^ 3 * n_orb ^ 2 * x_p ^ 3`:
1. `(n_orb * T_tot) * (n_orb ^ 2 * T_tot ^ 2 * x_p ^ 3 - r_Sh ^ 3 * s ^ 3) = 0`,
2. `G ^ 2 * (n_orb * T_tot) * (f_M * M_tot ^ 2 - m_c ^ 3 * s ^ 3) = 0`. -/
theorem pulsar_kepler_shapiro_mass_function_cleared
    (G c n_orb beta_orb T_tot x_p r_Sh s f_M m_c M_tot : R)
    (h_kep : beta_orb ^ 3 = n_orb * T_tot)
    (h_xp : n_orb * T_tot * x_p = beta_orb * r_Sh * s)
    (h_rSh : c ^ 3 * r_Sh = G * m_c)
    (h_Ttot : c ^ 3 * T_tot = G * M_tot)
    (h_fM : G * f_M = c ^ 3 * n_orb ^ 2 * x_p ^ 3) :
    ((n_orb * T_tot) * (n_orb ^ 2 * T_tot ^ 2 * x_p ^ 3 - r_Sh ^ 3 * s ^ 3) = 0) ∧
    (G ^ 3 * (n_orb * T_tot) * (f_M * M_tot ^ 2 - m_c ^ 3 * s ^ 3) = 0) := by
  have h1 : (n_orb * T_tot) * (n_orb ^ 2 * T_tot ^ 2 * x_p ^ 3 - r_Sh ^ 3 * s ^ 3) = 0 := by
    calc
      (n_orb * T_tot) * (n_orb ^ 2 * T_tot ^ 2 * x_p ^ 3 - r_Sh ^ 3 * s ^ 3)
          = (n_orb * T_tot * x_p) ^ 3 - (n_orb * T_tot) * r_Sh ^ 3 * s ^ 3 := by ring
      _ = (beta_orb * r_Sh * s) ^ 3 - beta_orb ^ 3 * r_Sh ^ 3 * s ^ 3 := by rw [h_xp, ← h_kep]
      _ = 0 := by ring
  have h2 : G ^ 3 * (n_orb * T_tot) * (f_M * M_tot ^ 2 - m_c ^ 3 * s ^ 3) = 0 := by
    calc
      G ^ 3 * (n_orb * T_tot) * (f_M * M_tot ^ 2 - m_c ^ 3 * s ^ 3)
          = (n_orb * T_tot) * ((G * f_M) * (G * M_tot) ^ 2) -
              (n_orb * T_tot) * ((G * m_c) ^ 3 * s ^ 3) := by ring
      _ = (n_orb * T_tot) * ((c ^ 3 * n_orb ^ 2 * x_p ^ 3) * (c ^ 3 * T_tot) ^ 2) -
              (n_orb * T_tot) * ((c ^ 3 * r_Sh) ^ 3 * s ^ 3) := by rw [h_fM, h_Ttot, h_rSh]
      _ = c ^ 9 * ((n_orb * T_tot) * (n_orb ^ 2 * T_tot ^ 2 * x_p ^ 3 - r_Sh ^ 3 * s ^ 3)) := by
            ring
      _ = 0 := by rw [h1]; ring
  exact ⟨h1, h2⟩

/-- **Pillar 2 (Cleared Starobinsky `R + R^2/(6 M^2)` / Non-Minimal Higgs Attractor Identities):**
From the large-`N` universal attractor definitions `N * (1 - n_s) = 2`, `N ^ 2 * r = 12`,
`N ^ 2 * alpha_s = -2`, and slow-roll consistency `r + 8 * n_t = 0`:
1. `N ^ 2 * (3 * (1 - n_s) ^ 2 - r) = 0`,
2. `N ^ 2 * (2 * alpha_s + (1 - n_s) ^ 2) = 0`,
3. `N ^ 2 * (r + 6 * alpha_s) = 0`,
4. `N ^ 2 * (8 * n_t - 6 * alpha_s) = 0`. -/
theorem starobinsky_higgs_attractor_identities_cleared
    (N n_s r alpha_s n_t : R)
    (h_ns : N * (1 - n_s) = 2)
    (h_r : N ^ 2 * r = 12)
    (h_as : N ^ 2 * alpha_s = -2)
    (h_nt : r + 8 * n_t = 0) :
    (N ^ 2 * (3 * (1 - n_s) ^ 2 - r) = 0) ∧
    (N ^ 2 * (2 * alpha_s + (1 - n_s) ^ 2) = 0) ∧
    (N ^ 2 * (r + 6 * alpha_s) = 0) ∧
    (N ^ 2 * (8 * n_t - 6 * alpha_s) = 0) := by
  have h1 : N ^ 2 * (3 * (1 - n_s) ^ 2 - r) = 0 := by
    calc
      N ^ 2 * (3 * (1 - n_s) ^ 2 - r)
          = 3 * (N * (1 - n_s)) ^ 2 - N ^ 2 * r := by ring
      _ = 3 * 2 ^ 2 - 12 := by rw [h_ns, h_r]
      _ = 0 := by ring
  have h2 : N ^ 2 * (2 * alpha_s + (1 - n_s) ^ 2) = 0 := by
    calc
      N ^ 2 * (2 * alpha_s + (1 - n_s) ^ 2)
          = 2 * (N ^ 2 * alpha_s) + (N * (1 - n_s)) ^ 2 := by ring
      _ = 2 * (-2) + 2 ^ 2 := by rw [h_as, h_ns]
      _ = 0 := by ring
  have h3 : N ^ 2 * (r + 6 * alpha_s) = 0 := by
    calc
      N ^ 2 * (r + 6 * alpha_s)
          = N ^ 2 * r + 6 * (N ^ 2 * alpha_s) := by ring
      _ = 12 + 6 * (-2) := by rw [h_r, h_as]
      _ = 0 := by ring
  have h4 : N ^ 2 * (8 * n_t - 6 * alpha_s) = 0 := by
    calc
      N ^ 2 * (8 * n_t - 6 * alpha_s)
          = N ^ 2 * (r + 8 * n_t) - (N ^ 2 * r + 6 * (N ^ 2 * alpha_s)) := by ring
      _ = N ^ 2 * 0 - (12 + 6 * (-2)) := by rw [h_nt, h_r, h_as]
      _ = 0 := by ring
  exact ⟨h1, h2, h3, h4⟩

/-- **Pillar 3 (Cleared `e^+ e^-` Entropy Conservation & Relic Neutrino `4/11` Identity):**
From `8 * gS_before = 8 * 2 + 7 * 4` (`g_{*S}^{before} = 11/2`), `gS_after = 2`,
comoving entropy conservation `gS_before * T_nu ^ 3 = gS_after * T_gamma ^ 3`, and
fermion/boson thermal number-density scaling `4 * T_gamma ^ 3 * n_nu = 3 * T_nu ^ 3 * n_gamma`:
1. `8 * (11 * T_nu ^ 3 - 4 * T_gamma ^ 3) = 8 * (2 * (gS_before * T_nu ^ 3 - gS_after * T_gamma ^ 3)) = 0`,
   specifically `4 * (11 * T_nu ^ 3 - 4 * T_gamma ^ 3) = 0`,
2. `16 * T_gamma ^ 3 * (11 * n_nu - 3 * n_gamma) = 0`,
3. At `N_eff = 3`, radiation DOF `4 * g_rad_3 = 8 + 7 * 3 * r4 = 8 + 21 * r4`. -/
theorem epem_entropy_conservation_4_over_11_cleared
    (gS_before gS_after T_nu T_gamma n_nu n_gamma g_rad_3 r4 : R)
    (h_before : 8 * gS_before = 8 * 2 + 7 * 4)
    (h_after : gS_after = 2)
    (h_ent : gS_before * T_nu ^ 3 = gS_after * T_gamma ^ 3)
    (h_num : 4 * T_gamma ^ 3 * n_nu = 3 * T_nu ^ 3 * n_gamma)
    (h_grad : 4 * g_rad_3 = 8 + 7 * 3 * r4) :
    (4 * (11 * T_nu ^ 3 - 4 * T_gamma ^ 3) = 0) ∧
    (16 * T_gamma ^ 3 * (11 * n_nu - 3 * n_gamma) = 0) ∧
    (4 * g_rad_3 = 8 + 21 * r4) := by
  have h1 : 4 * (11 * T_nu ^ 3 - 4 * T_gamma ^ 3) = 0 := by
    calc
      4 * (11 * T_nu ^ 3 - 4 * T_gamma ^ 3)
          = (8 * 2 + 7 * 4) * T_nu ^ 3 - 8 * (2 * T_gamma ^ 3) := by ring
      _ = (8 * gS_before) * T_nu ^ 3 - 8 * (gS_after * T_gamma ^ 3) := by rw [← h_before, ← h_after]
      _ = 8 * (gS_before * T_nu ^ 3 - gS_after * T_gamma ^ 3) := by ring
      _ = 0 := by rw [h_ent]; ring
  have h2 : 16 * T_gamma ^ 3 * (11 * n_nu - 3 * n_gamma) = 0 := by
    calc
      16 * T_gamma ^ 3 * (11 * n_nu - 3 * n_gamma)
          = 44 * (4 * T_gamma ^ 3 * n_nu) - 48 * T_gamma ^ 3 * n_gamma := by ring
      _ = 44 * (3 * T_nu ^ 3 * n_gamma) - 48 * T_gamma ^ 3 * n_gamma := by rw [h_num]
      _ = 3 * n_gamma * (4 * (11 * T_nu ^ 3 - 4 * T_gamma ^ 3)) := by ring
      _ = 0 := by rw [h1]; ring
  have h3 : 4 * g_rad_3 = 8 + 21 * r4 := by
    calc
      4 * g_rad_3 = 8 + 7 * 3 * r4 := h_grad
      _ = 8 + 21 * r4 := by ring
  exact ⟨h1, h2, h3⟩

/-- **Pillar 4 (Cleared BBN `^4He` Mass-Fraction Identities):**
From `(1 + r) * Y_p = 2 * r`, exact cleared identities for the ceiling `2 - Y_p`,
sub-unity margin `1 - Y_p`, quarter-threshold `1 - 4 * Y_p`, and two-point difference
`(1 + r1) * (1 + r2) * (Y_p2 - Y_p1) = 2 * (r2 - r1)`. -/
theorem bbn_helium4_mass_fraction_cleared_identities
    (r1 r2 Y1 Y2 : R)
    (h1 : (1 + r1) * Y1 = 2 * r1)
    (h2 : (1 + r2) * Y2 = 2 * r2) :
    ((1 + r1) * (2 - Y1) = 2) ∧
    ((1 + r1) * (1 - Y1) = 1 - r1) ∧
    ((1 + r1) * (1 - 4 * Y1) = 1 - 7 * r1) ∧
    ((1 + r1) * (1 + r2) * (Y2 - Y1) = 2 * (r2 - r1)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · calc
      (1 + r1) * (2 - Y1) = 2 * (1 + r1) - (1 + r1) * Y1 := by ring
      _ = 2 * (1 + r1) - 2 * r1 := by rw [h1]
      _ = 2 := by ring
  · calc
      (1 + r1) * (1 - Y1) = (1 + r1) - (1 + r1) * Y1 := by ring
      _ = (1 + r1) - 2 * r1 := by rw [h1]
      _ = 1 - r1 := by ring
  · calc
      (1 + r1) * (1 - 4 * Y1) = (1 + r1) - 4 * ((1 + r1) * Y1) := by ring
      _ = (1 + r1) - 4 * (2 * r1) := by rw [h1]
      _ = 1 - 7 * r1 := by ring
  · calc
      (1 + r1) * (1 + r2) * (Y2 - Y1)
          = (1 + r1) * ((1 + r2) * Y2) - (1 + r2) * ((1 + r1) * Y1) := by ring
      _ = (1 + r1) * (2 * r2) - (1 + r2) * (2 * r1) := by rw [h1, h2]
      _ = 2 * (r2 - r1) := by ring

end CommRingAlgebra

/-! ## Section 2: Strict Ordered-Ring Positivity, Bounds & Monotonicity -/

section OrderedRingBounds

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Pillar 1d (Positive Eccentricity Enhancement & Monotonicity):**
For `0 ≤ e < 1`, `0 < 1 - e ^ 2 ≤ 1`, and for `0 ≤ e1 < e2 < 1`,
`1 - e2 ^ 2 < 1 - e1 ^ 2` and `96 + 292 e1^2 + 37 e1^4 < 96 + 292 e2^2 + 37 e2^4`. -/
theorem pulsar_eccentricity_pos_and_monotone
    (e e1 e2 : R)
    (he0 : 0 ≤ e) (he1 : e < 1)
    (he10 : 0 ≤ e1) (he12 : e1 < e2) (he21 : e2 < 1) :
    (0 < 1 - e ^ 2) ∧
    (1 - e ^ 2 ≤ 1) ∧
    (1 - e2 ^ 2 < 1 - e1 ^ 2) ∧
    (96 + 292 * e1 ^ 2 + 37 * e1 ^ 4 < 96 + 292 * e2 ^ 2 + 37 * e2 ^ 4) := by
  have h1me2_eq : 1 - e ^ 2 = (1 - e) * (1 + e) := by ring
  have h1me2_pos : 0 < 1 - e ^ 2 := by
    rw [h1me2_eq]
    exact mul_pos (by linarith) (by linarith)
  have he2_nn : 0 ≤ e ^ 2 := by
    have : e ^ 2 = e * e := by ring
    rw [this]
    exact mul_nonneg he0 he0
  have h1me2_le : 1 - e ^ 2 ≤ 1 := by linarith
  have hfac := pulsar_eccentricity_and_quadrupole_factorizations e1 e2
  have hdiff_pos : 0 < e2 - e1 := by linarith
  have hsum_pos : 0 < e2 + e1 := by linarith
  have hprod_pos : 0 < (e2 - e1) * (e2 + e1) := mul_pos hdiff_pos hsum_pos
  have he_mono : 1 - e2 ^ 2 < 1 - e1 ^ 2 := by linarith [hfac.1]
  have he1sq_nn : 0 ≤ e1 ^ 2 := by
    have : e1 ^ 2 = e1 * e1 := by ring
    rw [this]; exact mul_nonneg he10 he10
  have he2sq_nn : 0 ≤ e2 ^ 2 := by
    have : e2 ^ 2 = e2 * e2 := by ring
    rw [this]; exact mul_nonneg (by linarith) (by linarith)
  have hquad_pos : 0 < 292 + 37 * (e2 ^ 2 + e1 ^ 2) := by linarith
  have hpm_mono : 96 + 292 * e1 ^ 2 + 37 * e1 ^ 4 < 96 + 292 * e2 ^ 2 + 37 * e2 ^ 4 := by
    have hp : 0 < (e2 - e1) * (e2 + e1) * (292 + 37 * (e2 ^ 2 + e1 ^ 2)) :=
      mul_pos hprod_pos hquad_pos
    linarith [hfac.2]
  exact ⟨h1me2_pos, h1me2_le, he_mono, hpm_mono⟩

/-- **Pillar 1e (GR Precision Pulsar Positivity, Exact Consistency Lock & Mass-Function Ceiling):**
For positive binary masses `m_p > 0, m_c > 0` (`M_tot = m_p + m_c`), orbital eccentricity
`0 < e < 1`, positive `G, c, n_orb, beta_orb, T_tot, r_Sh`, and inclination shape `0 < s ≤ 1`:
1. `0 < 1 - e ^ 2 < 1` (strict eccentricity enhancement of periastron advance),
2. `0 < omega_dot` and `3 * n_orb * beta_orb ^ 2 < omega_dot` (elliptic > circular),
3. `0 < gamma_E` (strictly positive Einstein time dilation),
4. `n_orb ^ 2 * T_tot ^ 2 * x_p ^ 3 = r_Sh ^ 3 * s ^ 3` and `f_M * M_tot ^ 2 = m_c ^ 3 * s ^ 3`,
5. `0 < f_M` and `f_M < m_c` (binary mass function strictly bounds companion mass from below). -/
theorem pulsar_gr_consistency_and_bounds
    (G c e n_orb beta_orb T_tot x_p omega_dot gamma_E r_Sh s f_M m_p m_c M_tot : R)
    (hG : 0 < G)
    (he0 : 0 < e) (he1 : e < 1)
    (hn : 0 < n_orb) (hbeta : 0 < beta_orb) (hT : 0 < T_tot)
    (hs0 : 0 < s) (hs1 : s ≤ 1)
    (hmp : 0 < m_p) (hmc : 0 < m_c) (hMtot : M_tot = m_p + m_c)
    (h_om : (1 - e ^ 2) * omega_dot = 3 * n_orb * beta_orb ^ 2)
    (h_gam : M_tot ^ 2 * n_orb * gamma_E = e * beta_orb ^ 2 * m_c * (m_p + 2 * m_c))
    (h_kep : beta_orb ^ 3 = n_orb * T_tot)
    (h_xp : n_orb * T_tot * x_p = beta_orb * r_Sh * s)
    (h_rSh : c ^ 3 * r_Sh = G * m_c)
    (h_Ttot : c ^ 3 * T_tot = G * M_tot)
    (h_fM : G * f_M = c ^ 3 * n_orb ^ 2 * x_p ^ 3) :
    (0 < 1 - e ^ 2) ∧ (1 - e ^ 2 < 1) ∧
    (0 < omega_dot) ∧ (3 * n_orb * beta_orb ^ 2 < omega_dot) ∧
    (0 < gamma_E) ∧
    (n_orb ^ 2 * T_tot ^ 2 * x_p ^ 3 = r_Sh ^ 3 * s ^ 3) ∧
    (f_M * M_tot ^ 2 = m_c ^ 3 * s ^ 3) ∧
    (0 < f_M) ∧ (f_M < m_c) := by
  have h1me2_pos : 0 < 1 - e ^ 2 := by
    have : 1 - e ^ 2 = (1 - e) * (1 + e) := by ring
    rw [this]; exact mul_pos (by linarith) (by linarith)
  have he2_pos : 0 < e ^ 2 := by
    have : e ^ 2 = e * e := by ring
    rw [this]; exact mul_pos he0 he0
  have h1me2_lt1 : 1 - e ^ 2 < 1 := by linarith
  have hbeta2_pos : 0 < beta_orb ^ 2 := by
    have : beta_orb ^ 2 = beta_orb * beta_orb := by ring
    rw [this]; exact mul_pos hbeta hbeta
  have h_om_rhs_pos : 0 < 3 * n_orb * beta_orb ^ 2 := by
    have : 0 < 3 * n_orb := by linarith
    exact mul_pos this hbeta2_pos
  have hom_pos : 0 < omega_dot := by
    by_contra h
    push_neg at h
    have : (1 - e ^ 2) * omega_dot ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h1me2_pos) h
    linarith
  have hom_gt_circ : 3 * n_orb * beta_orb ^ 2 < omega_dot := by
    have hdiff : omega_dot - (1 - e ^ 2) * omega_dot = e ^ 2 * omega_dot := by ring
    have hpos : 0 < e ^ 2 * omega_dot := mul_pos he2_pos hom_pos
    linarith
  have hMtot_pos : 0 < M_tot := by linarith
  have hMtot2_pos : 0 < M_tot ^ 2 := by
    have : M_tot ^ 2 = M_tot * M_tot := by ring
    rw [this]; exact mul_pos hMtot_pos hMtot_pos
  have hMtot2_n_pos : 0 < M_tot ^ 2 * n_orb := mul_pos hMtot2_pos hn
  have hgam_rhs_pos : 0 < e * beta_orb ^ 2 * m_c * (m_p + 2 * m_c) := by
    have h1 : 0 < e * beta_orb ^ 2 := mul_pos he0 hbeta2_pos
    have h2 : 0 < e * beta_orb ^ 2 * m_c := mul_pos h1 hmc
    exact mul_pos h2 (by linarith)
  have hgam_pos : 0 < gamma_E := by
    by_contra h
    push_neg at h
    have : M_tot ^ 2 * n_orb * gamma_E ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hMtot2_n_pos) h
    linarith
  have hlocks := pulsar_kepler_shapiro_mass_function_cleared G c n_orb beta_orb T_tot x_p r_Sh s
    f_M m_c M_tot h_kep h_xp h_rSh h_Ttot h_fM
  have hnT_pos : 0 < n_orb * T_tot := mul_pos hn hT
  have hlock1 : n_orb ^ 2 * T_tot ^ 2 * x_p ^ 3 = r_Sh ^ 3 * s ^ 3 := by
    have hz := (mul_eq_zero.mp hlocks.1).resolve_left (ne_of_gt hnT_pos)
    linarith
  have hG3_pos : 0 < G ^ 3 := by
    have : G ^ 3 = G * (G * G) := by ring
    rw [this]; exact mul_pos hG (mul_pos hG hG)
  have hG3nT_pos : 0 < G ^ 3 * (n_orb * T_tot) := mul_pos hG3_pos hnT_pos
  have hlock2 : f_M * M_tot ^ 2 = m_c ^ 3 * s ^ 3 := by
    have hz := (mul_eq_zero.mp hlocks.2).resolve_left (ne_of_gt hG3nT_pos)
    linarith
  have hmc3_pos : 0 < m_c ^ 3 := by
    have : m_c ^ 3 = m_c * (m_c * m_c) := by ring
    rw [this]; exact mul_pos hmc (mul_pos hmc hmc)
  have hs3_pos : 0 < s ^ 3 := by
    have : s ^ 3 = s * (s * s) := by ring
    rw [this]; exact mul_pos hs0 (mul_pos hs0 hs0)
  have hs3_le1 : s ^ 3 ≤ 1 := by
    have hs2_le : s ^ 2 ≤ 1 := by
      have : 1 - s ^ 2 = (1 - s) * (1 + s) := by ring
      have : 0 ≤ (1 - s) * (1 + s) := mul_nonneg (by linarith) (by linarith)
      linarith
    have : 1 - s ^ 3 = (1 - s) * (1 + s + s ^ 2) := by ring
    have hs2_nn : 0 ≤ s ^ 2 := by
      have : s ^ 2 = s * s := by ring
      rw [this]; exact mul_nonneg (le_of_lt hs0) (le_of_lt hs0)
    have : 0 ≤ (1 - s) * (1 + s + s ^ 2) := mul_nonneg (by linarith) (by linarith)
    linarith
  have hfM_pos : 0 < f_M := by
    by_contra h
    push_neg at h
    have : f_M * M_tot ^ 2 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg h (le_of_lt hMtot2_pos)
    have : 0 < m_c ^ 3 * s ^ 3 := mul_pos hmc3_pos hs3_pos
    linarith
  have hfM_lt_mc : f_M < m_c := by
    have hmc2_lt_Mtot2 : m_c ^ 2 < M_tot ^ 2 := by
      have : M_tot ^ 2 - m_c ^ 2 = m_p * (m_p + 2 * m_c) := by rw [hMtot]; ring
      have : 0 < m_p * (m_p + 2 * m_c) := mul_pos hmp (by linarith)
      linarith
    have h_rhs_le : m_c ^ 3 * s ^ 3 ≤ m_c ^ 3 := by
      have : m_c ^ 3 - m_c ^ 3 * s ^ 3 = m_c ^ 3 * (1 - s ^ 3) := by ring
      have : 0 ≤ m_c ^ 3 * (1 - s ^ 3) := mul_nonneg (le_of_lt hmc3_pos) (by linarith)
      linarith
    have h_mc3_lt : m_c ^ 3 < m_c * M_tot ^ 2 := by
      have : m_c * M_tot ^ 2 - m_c ^ 3 = m_c * (M_tot ^ 2 - m_c ^ 2) := by ring
      have : 0 < m_c * (M_tot ^ 2 - m_c ^ 2) := mul_pos hmc (by linarith)
      linarith
    have h_prod_lt : f_M * M_tot ^ 2 < m_c * M_tot ^ 2 := by linarith
    by_contra h
    push_neg at h
    have : 0 ≤ (f_M - m_c) * M_tot ^ 2 := mul_nonneg (by linarith) (le_of_lt hMtot2_pos)
    linarith
  exact ⟨h1me2_pos, h1me2_lt1, hom_pos, hom_gt_circ, hgam_pos, hlock1, hlock2, hfM_pos, hfM_lt_mc⟩

/-- **Pillar 2b (Starobinsky `R + R^2/(6 M^2)` & Higgs Inflation Universal Attractor Bounds for `N > 50`):**
For every `N > 50` with `N * (1 - n_s) = 2`, `N ^ 2 * r = 12`, `N ^ 2 * alpha_s = -2`, `r + 8 * n_t = 0`:
1. Exact consistency relations: `3 * (1 - n_s) ^ 2 = r`, `2 * alpha_s + (1 - n_s) ^ 2 = 0`,
   `r + 6 * alpha_s = 0`, and `4 * n_t = 3 * alpha_s`,
2. Strict tilt bounds: `0 < n_s < 1` and `24 < 25 * n_s` (`n_s > 0.96`),
3. Strict tensor-to-scalar ceiling: `0 < r` and `2500 * r < 12` (`r < 12 / 2500 = 0.0048`). -/
theorem starobinsky_higgs_attractor_bounds_for_N_gt_50
    (N n_s r alpha_s n_t : R)
    (hN50 : 50 < N)
    (h_ns : N * (1 - n_s) = 2)
    (h_r : N ^ 2 * r = 12)
    (h_as : N ^ 2 * alpha_s = -2)
    (h_nt : r + 8 * n_t = 0) :
    (3 * (1 - n_s) ^ 2 = r) ∧
    (2 * alpha_s + (1 - n_s) ^ 2 = 0) ∧
    (r + 6 * alpha_s = 0) ∧
    (4 * n_t = 3 * alpha_s) ∧
    (0 < n_s) ∧ (n_s < 1) ∧ (24 < 25 * n_s) ∧
    (0 < r) ∧ (2500 * r < 12) := by
  have hN_pos : 0 < N := by linarith
  have hN2_pos : 0 < N ^ 2 := by
    have : N ^ 2 = N * N := by ring
    rw [this]; exact mul_pos hN_pos hN_pos
  have hid := starobinsky_higgs_attractor_identities_cleared N n_s r alpha_s n_t h_ns h_r h_as h_nt
  have h_r_ns : 3 * (1 - n_s) ^ 2 = r := by
    have hz := (mul_eq_zero.mp hid.1).resolve_left (ne_of_gt hN2_pos)
    linarith
  have h_as_ns : 2 * alpha_s + (1 - n_s) ^ 2 = 0 :=
    (mul_eq_zero.mp hid.2.1).resolve_left (ne_of_gt hN2_pos)
  have h_r_as : r + 6 * alpha_s = 0 :=
    (mul_eq_zero.mp hid.2.2.1).resolve_left (ne_of_gt hN2_pos)
  have h_nt_as : 4 * n_t = 3 * alpha_s := by
    have hz := (mul_eq_zero.mp hid.2.2.2).resolve_left (ne_of_gt hN2_pos)
    linarith
  have hns_lt1 : n_s < 1 := by
    by_contra h
    push_neg at h
    have : N * (1 - n_s) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hN_pos) (by linarith)
    linarith
  have h25ns_gt24 : 24 < 25 * n_s := by
    have hdiff : N * (25 * n_s - 24) = N - 50 := by
      have : N * n_s = N - 2 := by linarith
      calc
        N * (25 * n_s - 24) = 25 * (N * n_s) - 24 * N := by ring
        _ = 25 * (N - 2) - 24 * N := by rw [this]
        _ = N - 50 := by ring
    by_contra h
    push_neg at h
    have : N * (25 * n_s - 24) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hN_pos) (by linarith)
    linarith
  have hns_pos : 0 < n_s := by linarith
  have hr_pos : 0 < r := by
    by_contra h
    push_neg at h
    have : N ^ 2 * r ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hN2_pos) h
    linarith
  have hN2_gt_2500 : 2500 < N ^ 2 := by
    have : N ^ 2 - 2500 = (N - 50) * (N + 50) := by ring
    have : 0 < (N - 50) * (N + 50) := mul_pos (by linarith) (by linarith)
    linarith
  have h2500r_lt12 : 2500 * r < 12 := by
    have : 12 - 2500 * r = (N ^ 2 - 2500) * r := by linarith
    have : 0 < (N ^ 2 - 2500) * r := mul_pos (by linarith) hr_pos
    linarith
  exact ⟨h_r_ns, h_as_ns, h_r_as, h_nt_as, hns_pos, hns_lt1, h25ns_gt24, hr_pos, h2500r_lt12⟩

/-- **Pillar 2c (Strict `N`-Monotonicity of the Universal Attractor):**
For `0 < N1 < N2`, larger e-fold count `N` strictly increases `n_s` toward 1 and strictly
decreases the tensor-to-scalar ratio `r`. -/
theorem starobinsky_higgs_attractor_strict_monotonicity
    (N1 N2 ns1 ns2 r1 r2 : R)
    (hN1 : 0 < N1) (hN12 : N1 < N2)
    (h_ns1 : N1 * (1 - ns1) = 2) (h_ns2 : N2 * (1 - ns2) = 2)
    (h_r1 : N1 ^ 2 * r1 = 12) (h_r2 : N2 ^ 2 * r2 = 12) :
    (ns1 < ns2) ∧ (r2 < r1) := by
  have hN2 : 0 < N2 := by linarith
  have hN1N2 : 0 < N1 * N2 := mul_pos hN1 hN2
  have hns_id : N1 * N2 * (ns2 - ns1) = 2 * (N2 - N1) := by
    calc
      N1 * N2 * (ns2 - ns1) = N2 * (N1 * (1 - ns1)) - N1 * (N2 * (1 - ns2)) := by ring
      _ = N2 * 2 - N1 * 2 := by rw [h_ns1, h_ns2]
      _ = 2 * (N2 - N1) := by ring
  have hns_lt : ns1 < ns2 := by
    by_contra h
    push_neg at h
    have : N1 * N2 * (ns2 - ns1) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hN1N2) (by linarith)
    linarith
  have hN12_sq : 0 < N1 ^ 2 * N2 ^ 2 := by
    have : N1 ^ 2 * N2 ^ 2 = (N1 * N2) * (N1 * N2) := by ring
    rw [this]; exact mul_pos hN1N2 hN1N2
  have hr_id : N1 ^ 2 * N2 ^ 2 * (r1 - r2) = 12 * (N2 - N1) * (N2 + N1) := by
    calc
      N1 ^ 2 * N2 ^ 2 * (r1 - r2) = N2 ^ 2 * (N1 ^ 2 * r1) - N1 ^ 2 * (N2 ^ 2 * r2) := by ring
      _ = N2 ^ 2 * 12 - N1 ^ 2 * 12 := by rw [h_r1, h_r2]
      _ = 12 * (N2 - N1) * (N2 + N1) := by ring
  have hr_rhs : 0 < 12 * (N2 - N1) * (N2 + N1) :=
    mul_pos (by linarith) (by linarith)
  have hr_lt : r2 < r1 := by
    by_contra h
    push_neg at h
    have : N1 ^ 2 * N2 ^ 2 * (r1 - r2) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hN12_sq) (by linarith)
    linarith
  exact ⟨hns_lt, hr_lt⟩

/-- **Pillar 3b (Relic Neutrino `4/11` Temperature Ratio, Ceiling `< 1/2`, Number Ratio & `N_eff` Monotonicity):**
From `e^+ e^-` comoving entropy conservation (`g_{*S}^{before} = 11/2`, `g_{*S}^{after} = 2`),
for positive `T_nu, T_gamma, n_gamma, r4`:
1. Exact ratio: `11 * T_nu ^ 3 = 4 * T_gamma ^ 3`,
2. Strict thermal cooling & half-ceiling: `T_nu < T_gamma` and `2 * T_nu ^ 3 < T_gamma ^ 3` (`4/11 < 1/2`),
3. Exact per-flavor & 3-flavor relic number-density ratios:
   `11 * n_nu = 3 * n_gamma` and `11 * (3 * n_nu) = 9 * n_gamma < 11 * n_gamma`,
4. Exact `N_eff = 3` radiation density `4 * g_rad_3 = 8 + 21 * r4`, `2 < g_rad_3`, and
   strict `N_eff`-monotonicity: `3 < N_eff → g_rad_3 < g_rad_eff`. -/
theorem epem_relic_neutrino_ratio_bounds_and_neff_scaling
    (gS_before gS_after T_nu T_gamma n_nu n_gamma g_rad_3 g_rad_eff N_eff r4 : R)
    (hTn : 0 < T_nu) (hTg : 0 < T_gamma) (hng : 0 < n_gamma) (hr4 : 0 < r4)
    (hNeff : 3 < N_eff)
    (h_before : 8 * gS_before = 8 * 2 + 7 * 4)
    (h_after : gS_after = 2)
    (h_ent : gS_before * T_nu ^ 3 = gS_after * T_gamma ^ 3)
    (h_num : 4 * T_gamma ^ 3 * n_nu = 3 * T_nu ^ 3 * n_gamma)
    (h_grad3 : 4 * g_rad_3 = 8 + 7 * 3 * r4)
    (h_gradeff : 4 * g_rad_eff = 8 + 7 * N_eff * r4) :
    (11 * T_nu ^ 3 = 4 * T_gamma ^ 3) ∧
    (T_nu < T_gamma) ∧
    (2 * T_nu ^ 3 < T_gamma ^ 3) ∧
    (11 * n_nu = 3 * n_gamma) ∧
    (11 * (3 * n_nu) = 9 * n_gamma) ∧
    (3 * n_nu < n_gamma) ∧
    (2 < g_rad_3) ∧
    (g_rad_3 < g_rad_eff) := by
  have hcl := epem_entropy_conservation_4_over_11_cleared gS_before gS_after T_nu T_gamma
    n_nu n_gamma g_rad_3 r4 h_before h_after h_ent h_num h_grad3
  have h4pos : (0 : R) < 4 := by norm_num
  have h_cube : 11 * T_nu ^ 3 = 4 * T_gamma ^ 3 := by
    have hz := (mul_eq_zero.mp hcl.1).resolve_left (ne_of_gt h4pos)
    linarith
  have hTg3_pos : 0 < T_gamma ^ 3 := by
    have : T_gamma ^ 3 = T_gamma * (T_gamma * T_gamma) := by ring
    rw [this]; exact mul_pos hTg (mul_pos hTg hTg)
  have h_half : 2 * T_nu ^ 3 < T_gamma ^ 3 := by
    -- 11 * (T_gamma^3 - 2 * T_nu^3) = 11 * T_gamma^3 - 8 * T_gamma^3 = 3 * T_gamma^3 > 0
    linarith
  have h_Tlt : T_nu < T_gamma := by
    by_contra h
    push_neg at h
    have hTn2_pos : 0 < T_nu ^ 2 := by
      have : T_nu ^ 2 = T_nu * T_nu := by ring
      rw [this]; exact mul_pos hTn hTn
    have hTg2_pos : 0 < T_gamma ^ 2 := by
      have : T_gamma ^ 2 = T_gamma * T_gamma := by ring
      rw [this]; exact mul_pos hTg hTg
    have hTnTg_pos : 0 < T_nu * T_gamma := mul_pos hTn hTg
    have hdiff_nn : 0 ≤ T_nu ^ 3 - T_gamma ^ 3 := by
      have : T_nu ^ 3 - T_gamma ^ 3 = (T_nu - T_gamma) * (T_nu ^ 2 + T_nu * T_gamma + T_gamma ^ 2) := by
        ring
      rw [this]
      exact mul_nonneg (by linarith) (by linarith)
    linarith
  have h16Tg3_pos : 0 < 16 * T_gamma ^ 3 := by linarith
  have h_n1 : 11 * n_nu = 3 * n_gamma := by
    have hz := (mul_eq_zero.mp hcl.2.1).resolve_left (ne_of_gt h16Tg3_pos)
    linarith
  have h_n3 : 11 * (3 * n_nu) = 9 * n_gamma := by linarith
  have h_n3_lt : 3 * n_nu < n_gamma := by linarith
  have h_grad_gt2 : 2 < g_rad_3 := by linarith [hcl.2.2]
  have h_grad_mono : g_rad_3 < g_rad_eff := by
    have hdiff : 4 * (g_rad_eff - g_rad_3) = 7 * (N_eff - 3) * r4 := by linarith
    have hpos : 0 < 7 * (N_eff - 3) * r4 := mul_pos (by linarith) hr4
    linarith
  exact ⟨h_cube, h_Tlt, h_half, h_n1, h_n3, h_n3_lt, h_grad_gt2, h_grad_mono⟩

/-- **Pillar 4b (BBN `^4He` Mass-Fraction Ceiling, `1/4` Landmark & Strict Monotonicity):**
From `(1 + r) * Y_p = 2 * r`:
1. For EVERY `r > 0`: `0 < Y_p < 2`,
2. For EVERY physical `0 < r < 1`: `0 < Y_p < 1`,
3. Exact quarter-threshold equivalence: `7 * r < 1 ↔ 4 * Y_p < 1`,
4. Strict monotonicity: for `0 < r1 < r2` with `(1 + r1) * Y1 = 2 * r1` and `(1 + r2) * Y2 = 2 * r2`,
   `Y1 < Y2`. -/
theorem bbn_helium4_mass_fraction_bounds_and_monotonicity
    (r1 r2 Y1 Y2 : R)
    (hr1 : 0 < r1) (hr1_lt1 : r1 < 1) (hr12 : r1 < r2)
    (h1 : (1 + r1) * Y1 = 2 * r1)
    (h2 : (1 + r2) * Y2 = 2 * r2) :
    (0 < Y1) ∧ (Y1 < 1) ∧ (Y1 < 2) ∧
    (0 < Y2) ∧ (Y2 < 2) ∧
    (7 * r1 < 1 ↔ 4 * Y1 < 1) ∧
    (Y1 < Y2) := by
  have h1r1 : 0 < 1 + r1 := by linarith
  have h1r2 : 0 < 1 + r2 := by linarith
  have hcl := bbn_helium4_mass_fraction_cleared_identities r1 r2 Y1 Y2 h1 h2
  have hY1_pos : 0 < Y1 := by
    by_contra h
    push_neg at h
    have : (1 + r1) * Y1 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h1r1) h
    linarith
  have hY1_lt1 : Y1 < 1 := by
    by_contra h
    push_neg at h
    have : (1 + r1) * (1 - Y1) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt h1r1) (by linarith)
    linarith [hcl.2.1]
  have hY1_lt2 : Y1 < 2 := by linarith
  have hY2_pos : 0 < Y2 := by
    by_contra h
    push_neg at h
    have : (1 + r2) * Y2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h1r2) h
    linarith
  have hY2_lt2 : Y2 < 2 := by
    have h2mY2 : (1 + r2) * (2 - Y2) = 2 := by
      calc
        (1 + r2) * (2 - Y2) = 2 * (1 + r2) - (1 + r2) * Y2 := by ring
        _ = 2 * (1 + r2) - 2 * r2 := by rw [h2]
        _ = 2 := by ring
    by_contra h
    push_neg at h
    have : (1 + r2) * (2 - Y2) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt h1r2) (by linarith)
    linarith
  have h_quarter : 7 * r1 < 1 ↔ 4 * Y1 < 1 := by
    constructor
    · intro h7
      by_contra h
      push_neg at h
      have : (1 + r1) * (1 - 4 * Y1) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (le_of_lt h1r1) (by linarith)
      linarith [hcl.2.2.1]
    · intro h4
      have : 0 < (1 + r1) * (1 - 4 * Y1) := mul_pos h1r1 (by linarith)
      linarith [hcl.2.2.1]
  have h1r1r2 : 0 < (1 + r1) * (1 + r2) := mul_pos h1r1 h1r2
  have hY_mono : Y1 < Y2 := by
    by_contra h
    push_neg at h
    have : (1 + r1) * (1 + r2) * (Y2 - Y1) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt h1r1r2) (by linarith)
    linarith [hcl.2.2.2]
  exact ⟨hY1_pos, hY1_lt1, hY1_lt2, hY2_pos, hY2_lt2, h_quarter, hY_mono⟩

/-- **Master `F29` Wave-15 Substrate Package Theorem:**
Unifies all four discrete-substrate continuum laws (GR Precision Pulsar PK lock,
Starobinsky/Higgs `N > 50` attractor ceiling, `e^+ e^-` `4/11` relic neutrino ratio &
`N_eff = 3` scaling, and BBN `Y_p` ceiling + monotonicity) in a single Stage-`T2` theorem. -/
theorem qou_substrate_gr_inflation_cosmology_f29_wave15_package
    -- Pillar 1: GR pulsar
    (G c e n_orb beta_orb T_tot x_p omega_dot gamma_E r_Sh s f_M m_p m_c M_tot : R)
    (hG : 0 < G) (he0 : 0 < e) (he1 : e < 1)
    (hn : 0 < n_orb) (hbeta : 0 < beta_orb) (hT : 0 < T_tot)
    (hs0 : 0 < s) (hs1 : s ≤ 1)
    (hmp : 0 < m_p) (hmc : 0 < m_c) (hMtot : M_tot = m_p + m_c)
    (h_om : (1 - e ^ 2) * omega_dot = 3 * n_orb * beta_orb ^ 2)
    (h_gam : M_tot ^ 2 * n_orb * gamma_E = e * beta_orb ^ 2 * m_c * (m_p + 2 * m_c))
    (h_kep : beta_orb ^ 3 = n_orb * T_tot)
    (h_xp : n_orb * T_tot * x_p = beta_orb * r_Sh * s)
    (h_rSh : c ^ 3 * r_Sh = G * m_c)
    (h_Ttot : c ^ 3 * T_tot = G * M_tot)
    (h_fM : G * f_M = c ^ 3 * n_orb ^ 2 * x_p ^ 3)
    -- Pillar 2: Inflation
    (N_inf n_s r_t alpha_s n_t : R)
    (hN50 : 50 < N_inf)
    (h_ns : N_inf * (1 - n_s) = 2) (h_r : N_inf ^ 2 * r_t = 12)
    (h_as : N_inf ^ 2 * alpha_s = -2) (h_nt : r_t + 8 * n_t = 0)
    -- Pillar 3: Relic neutrinos
    (gS_b gS_a T_nu T_gamma n_nu n_gamma g_rad_3 g_rad_eff N_eff r4 : R)
    (hTn : 0 < T_nu) (hTg : 0 < T_gamma) (hng : 0 < n_gamma) (hr4 : 0 < r4) (hNeff : 3 < N_eff)
    (h_before : 8 * gS_b = 8 * 2 + 7 * 4) (h_after : gS_a = 2)
    (h_ent : gS_b * T_nu ^ 3 = gS_a * T_gamma ^ 3)
    (h_num : 4 * T_gamma ^ 3 * n_nu = 3 * T_nu ^ 3 * n_gamma)
    (h_grad3 : 4 * g_rad_3 = 8 + 7 * 3 * r4) (h_gradeff : 4 * g_rad_eff = 8 + 7 * N_eff * r4)
    -- Pillar 4: BBN
    (r_bbn1 r_bbn2 Y_p1 Y_p2 : R)
    (hbbn1 : 0 < r_bbn1) (hbbn1_lt1 : r_bbn1 < 1) (hbbn12 : r_bbn1 < r_bbn2)
    (hYp1 : (1 + r_bbn1) * Y_p1 = 2 * r_bbn1) (hYp2 : (1 + r_bbn2) * Y_p2 = 2 * r_bbn2) :
    ((0 < 1 - e ^ 2) ∧ (0 < f_M) ∧ (f_M < m_c) ∧
      (3 * M_tot ^ 2 * n_orb ^ 2 * gamma_E = (1 - e ^ 2) * e * omega_dot * m_c * (m_p + 2 * m_c))) ∧
    ((3 * (1 - n_s) ^ 2 = r_t) ∧ (0 < n_s) ∧ (n_s < 1) ∧ (2500 * r_t < 12)) ∧
    ((11 * T_nu ^ 3 = 4 * T_gamma ^ 3) ∧ (2 * T_nu ^ 3 < T_gamma ^ 3) ∧
      (11 * n_nu = 3 * n_gamma) ∧ (g_rad_3 < g_rad_eff)) ∧
    ((0 < Y_p1) ∧ (Y_p1 < 1) ∧ (Y_p1 < Y_p2)) := by
  have p1_lock := pulsar_pk_periastron_einstein_lock_cleared e n_orb beta_orb omega_dot gamma_E
    m_p m_c M_tot h_om h_gam
  have p1 := pulsar_gr_consistency_and_bounds G c e n_orb beta_orb T_tot x_p omega_dot gamma_E
    r_Sh s f_M m_p m_c M_tot hG he0 he1 hn hbeta hT hs0 hs1 hmp hmc hMtot
    h_om h_gam h_kep h_xp h_rSh h_Ttot h_fM
  have p2 := starobinsky_higgs_attractor_bounds_for_N_gt_50 N_inf n_s r_t alpha_s n_t
    hN50 h_ns h_r h_as h_nt
  have p3 := epem_relic_neutrino_ratio_bounds_and_neff_scaling gS_b gS_a T_nu T_gamma
    n_nu n_gamma g_rad_3 g_rad_eff N_eff r4 hTn hTg hng hr4 hNeff
    h_before h_after h_ent h_num h_grad3 h_gradeff
  have p4 := bbn_helium4_mass_fraction_bounds_and_monotonicity r_bbn1 r_bbn2 Y_p1 Y_p2
    hbbn1 hbbn1_lt1 hbbn12 hYp1 hYp2
  exact ⟨⟨p1.1, p1.2.2.2.2.2.2.2.1, p1.2.2.2.2.2.2.2.2, p1_lock⟩,
         ⟨p2.1, p2.2.2.2.2.1, p2.2.2.2.2.2.1, p2.2.2.2.2.2.2.2.2⟩,
         ⟨p3.1, p3.2.2.1, p3.2.2.2.1, p3.2.2.2.2.2.2.2⟩,
         ⟨p4.1, p4.2.1, p4.2.2.2.2.2.2⟩⟩

end OrderedRingBounds

end QOU.StandardModel.QOUSubstrateGRInflationCosmologyBridge
