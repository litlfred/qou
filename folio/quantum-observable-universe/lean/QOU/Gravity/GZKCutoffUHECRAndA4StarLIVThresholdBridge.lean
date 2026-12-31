import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# Ultra-High-Energy Cosmic-Ray `GZK` Cutoff, Exact `O(E^4 / M_Pl^2)` `LIV` Threshold, & 4D `A_4^*` Continuum Protection Bridge

Stage-`T2` algebraic formalization over any `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`
(zero global instances, zero analytic postulates, `F26` explicitly **OPEN**):

1. **Relativistic `GZK` Photopion & `Δ(1232)` Threshold Identities:**
   From head-on Mandelstam invariant `s = m_p² + 4 E_p ε_γ`, proves exact cleared thresholds
   `4 ε_γ E_th^π = m_π (2 m_p + m_π)` and `4 ε_γ E_th^Δ = (m_Δ - m_p)(m_Δ + m_p)`, strict ordering
   `E_th^π < E_th^Δ` whenever `m_p + m_π < m_Δ`, strict Wien-tail antitone threshold lowering, and
   the exact collinear momentum-fraction minimization identity
   `m_p² x² + m_pi² (1 - x) - x (1 - x) m_pi (2 m_p + m_pi) = ((m_p + m_pi) x - m_pi)²`.
2. **Exact Universal `O(E^4 / M_Pl^2)` `LIV` Non-Cancellation & Supercritical `GZK` Destruction:**
   Proves the universal species-independent quartic non-cancellation identity
   `1 - (1 - x)³ - x³ = 3 x (1 - x)` (`> 0` for `0 < x < 1`), exact recovery of the `GZK` cutoff
   at `ξ = 0`, the pure quartic AM-GM polynomial identity
   `27 (u + v)⁴ - 256 u v³ = (3 u - v)² (3 u² + 14 u v + 27 v²)`, and unconditional kinematic
   destruction of photopion production at ALL energies whenever `27 (4 ε_γ)⁴ < 256 C_liv A_th³`.
3. **Exact `A_4^*` Quartic-Dispersion Planck-Sensitivity Lever:**
   Proves `L_Pl * (m_p² M_Pl²) = E_p⁴` crosses unity at `E_p² = m_p M_Pl` (`~3.38 × 10¹⁸ eV`,
   the cosmic-ray ankle), scales quartically (`k⁴`) with energy, and exceeds `10⁴–10⁷` across
   `Pierre Auger` (`5.3 × 10¹⁹ eV`) and `Telescope Array Amaterasu` (`2.44 × 10²⁰ eV`).
4. **Tier-2 Quarantine Premises (`fake_retirements = 0`):**
   Empirical UHECR benchmarks (`Pierre Auger 2020/2022`, `Telescope Array 2023`,
   `Maccione–Liberati–Mattingly 2009`), continuum 4D Lorentz protection of `A_4^*`, and `F26`
   (`G_N / M_Pl`, explicitly **OPEN**) remain quarantined in the dual-engine witness.
-/

namespace QOU.Gravity.GZKCutoffUHECRAndA4StarLIVThresholdBridge

/-! ### Section 1: Exact Relativistic `GZK` Threshold Identities -/

/-- Cleared right-hand side `m_π (2 m_p + m_π)` of the `p + γ → p + π` threshold equation
    `4 ε_γ E_th^π = m_π (2 m_p + m_π)`. -/
def gzkPionThresholdRHS {R : Type*} [CommRing R] (m_p m_pi : R) : R :=
  m_pi * (2 * m_p + m_pi)

/-- Cleared right-hand side `(m_Δ - m_p)(m_Δ + m_p)` of the `p + γ → Δ(1232)` resonance equation
    `4 ε_γ E_th^Δ = (m_Δ - m_p)(m_Δ + m_p)`. -/
def gzkDeltaThresholdRHS {R : Type*} [CommRing R] (m_p m_Delta : R) : R :=
  (m_Delta - m_p) * (m_Delta + m_p)

/-- Exact equivalence between the head-on Mandelstam photopion threshold
    `m_p² + 4 E_p ε_γ = (m_p + m_π)²` and `4 ε_γ E_p = m_π (2 m_p + m_π)`. -/
theorem mandelstam_pion_threshold_equivalence {R : Type*} [CommRing R]
    (m_p m_pi E_p eps_g : R) :
    m_p ^ 2 + 4 * E_p * eps_g = (m_p + m_pi) ^ 2 ↔
      4 * eps_g * E_p = gzkPionThresholdRHS m_p m_pi := by
  unfold gzkPionThresholdRHS
  constructor
  · intro h; linear_combination h
  · intro h; linear_combination h

/-- Exact equivalence between the head-on Mandelstam `Δ(1232)` resonance condition
    `m_p² + 4 E_p ε_γ = m_Δ²` and `4 ε_γ E_p = (m_Δ - m_p)(m_Δ + m_p)`. -/
theorem mandelstam_delta_threshold_equivalence {R : Type*} [CommRing R]
    (m_p m_Delta E_p eps_g : R) :
    m_p ^ 2 + 4 * E_p * eps_g = m_Delta ^ 2 ↔
      4 * eps_g * E_p = gzkDeltaThresholdRHS m_p m_Delta := by
  unfold gzkDeltaThresholdRHS
  constructor
  · intro h; linear_combination h
  · intro h; linear_combination h

/-- Exact difference between `Δ(1232)` resonance and pion-production threshold invariants:
    `gzkDeltaThresholdRHS m_p m_Δ - gzkPionThresholdRHS m_p m_π = (m_Δ - (m_p + m_π))(m_Δ + m_p + m_π)`. -/
theorem gzk_delta_minus_pion_rhs {R : Type*} [CommRing R] (m_p m_pi m_Delta : R) :
    gzkDeltaThresholdRHS m_p m_Delta - gzkPionThresholdRHS m_p m_pi =
      (m_Delta - (m_p + m_pi)) * (m_Delta + (m_p + m_pi)) := by
  unfold gzkDeltaThresholdRHS gzkPionThresholdRHS
  ring

/-- Strict ordering `E_th^π < E_th^Δ`: whenever `m_p + m_π < m_Δ` (as for `938.27 + 134.98 < 1232.0 MeV`)
    at any fixed positive photon energy `ε_γ > 0`, the pion onset lies strictly below the `Δ(1232)` peak. -/
theorem gzk_pion_lt_delta_threshold {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {m_p m_pi m_Delta eps_g E_pi E_Delta : R}
    (heps : 0 < eps_g) (hmp : 0 ≤ m_p) (hmpi : 0 < m_pi)
    (hmD : m_p + m_pi < m_Delta)
    (h_pi : 4 * eps_g * E_pi = gzkPionThresholdRHS m_p m_pi)
    (h_D : 4 * eps_g * E_Delta = gzkDeltaThresholdRHS m_p m_Delta) :
    E_pi < E_Delta := by
  have hdiff : 0 < gzkDeltaThresholdRHS m_p m_Delta - gzkPionThresholdRHS m_p m_pi := by
    rw [gzk_delta_minus_pion_rhs]
    exact mul_pos (by linarith) (by linarith)
  have h4 : 0 < 4 * eps_g := by linarith
  have hprod : 4 * eps_g * E_pi < 4 * eps_g * E_Delta := by linarith
  by_contra hle
  push Not at hle
  have hge : 4 * eps_g * E_Delta ≤ 4 * eps_g * E_pi :=
    mul_le_mul_of_nonneg_left hle (le_of_lt h4)
  linarith

/-- Strict antitone Wien-tail scaling: higher-energy CMB tail photons (`0 < ε_1 < ε_2`)
    strictly lower the required cosmic-ray threshold energy (`E_2 < E_1`). -/
theorem gzk_threshold_antitone_in_photon_energy {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {eps_1 eps_2 E_1 E_2 A_th : R}
    (heps1 : 0 < eps_1) (heps_lt : eps_1 < eps_2) (hA : 0 < A_th)
    (h1 : 4 * eps_1 * E_1 = A_th)
    (h2 : 4 * eps_2 * E_2 = A_th) :
    E_2 < E_1 := by
  have hE2_pos : 0 < E_2 := by
    have h4e2 : 0 < 4 * eps_2 := by linarith
    by_contra hle
    push Not at hle
    have hnp : 4 * eps_2 * E_2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h4e2) hle
    linarith
  have hprod : 4 * eps_1 * E_2 < 4 * eps_1 * E_1 := by
    have hsub : 4 * eps_1 * E_2 < 4 * eps_2 * E_2 :=
      mul_lt_mul_of_pos_right (by linarith) hE2_pos
    linarith
  by_contra hle
  push Not at hle
  have hge : 4 * eps_1 * E_1 ≤ 4 * eps_1 * E_2 :=
    mul_le_mul_of_nonneg_left hle (by linarith)
  linarith

/-- Exact cleared collinear pion-fraction minimization identity over `[CommRing R]`:
    for any pion momentum fraction `x`, the cleared invariant excess over `m_π (2 m_p + m_π)`
    equals the exact square `((m_p + m_π) x - m_π)² ≥ 0`, vanishing uniquely at `x = m_π / (m_p + m_π)`. -/
theorem collinear_mass_shell_minimum_identity {R : Type*} [CommRing R]
    (m_p m_pi x : R) :
    m_p ^ 2 * x ^ 2 + m_pi ^ 2 * (1 - x) - x * (1 - x) * gzkPionThresholdRHS m_p m_pi =
      ((m_p + m_pi) * x - m_pi) ^ 2 := by
  unfold gzkPionThresholdRHS
  ring

/-! ### Section 2: Exact Universal `O(E^4 / M_Pl^2)` `LIV` Non-Cancellation & `GZK` Destruction -/

/-- Universal species-independent quartic `LIV` kinematic factor `3 x (1 - x)` arising from
    collinear splitting `p_p → (1 - x) p_p + x p_p`. -/
def quarticLIVKinematicFactor {R : Type*} [CommRing R] (x : R) : R :=
  3 * x * (1 - x)

/-- Exact universal quartic `LIV` non-cancellation identity over `[CommRing R]`:
    even when protons and pions share the EXACT SAME subluminal `O(p⁴ / M_Pl²)` dispersion coefficient,
    `1 - (1 - x)³ - x³ = 3 x (1 - x) > 0` for all `0 < x < 1`. -/
theorem universal_quartic_liv_noncancellation {R : Type*} [CommRing R] (x : R) :
    1 - (1 - x) ^ 3 - x ^ 3 = quarticLIVKinematicFactor x := by
  unfold quarticLIVKinematicFactor
  ring

/-- Strict positivity of the subluminal quartic `LIV` energy barrier for every physical
    momentum fraction `0 < x < 1`, `ξ > 0`, and `E_p > 0`. -/
theorem quartic_liv_barrier_positive {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {x xi E_p : R} (hx0 : 0 < x) (hx1 : x < 1) (hxi : 0 < xi) (hE : 0 < E_p) :
    0 < quarticLIVKinematicFactor x * xi * E_p ^ 4 := by
  have hk : 0 < quarticLIVKinematicFactor x := by
    unfold quarticLIVKinematicFactor
    exact mul_pos (by linarith) (by linarith)
  have hE4 : 0 < E_p ^ 4 := pow_pos hE 4
  exact mul_pos (mul_pos hk hxi) hE4

/-- Exact `LIV = 0` recovery: when `ξ = 0`, the cleared `LIV`-modified threshold equation
    reduces identically to the relativistic `GZK` threshold. -/
theorem quartic_liv_zero_preserves_gzk {R : Type*} [CommRing R]
    (eps_g E_p A_th B_kin M_Pl : R) :
    (4 * eps_g * E_p * M_Pl ^ 2 = A_th * M_Pl ^ 2 + B_kin * (0 : R) * E_p ^ 4) ↔
      4 * eps_g * E_p * M_Pl ^ 2 = A_th * M_Pl ^ 2 := by
  simp

/-- Pure `[CommRing R]` quartic AM-GM polynomial identity (1:3 weighting):
    `27 (u + v)⁴ - 256 u v³ = (3 u - v)² (3 u² + 14 u v + 27 v²)`. -/
theorem am_gm_quartic_polynomial_identity {R : Type*} [CommRing R] (u v : R) :
    27 * (u + v) ^ 4 - 256 * u * v ^ 3 =
      (3 * u - v) ^ 2 * (3 * u ^ 2 + 14 * u * v + 27 * v ^ 2) := by
  ring

/-- Non-negativity of the quartic AM-GM defect for all `u ≥ 0, v ≥ 0`. -/
theorem am_gm_quartic_inequality {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {u v : R} (hu : 0 ≤ u) (hv : 0 ≤ v) :
    256 * u * v ^ 3 ≤ 27 * (u + v) ^ 4 := by
  have hsq : 0 ≤ (3 * u - v) ^ 2 := sq_nonneg (3 * u - v)
  have hq : 0 ≤ 3 * u ^ 2 + 14 * u * v + 27 * v ^ 2 := by
    have h1 : 0 ≤ u ^ 2 := sq_nonneg u
    have h2 : 0 ≤ u * v := mul_nonneg hu hv
    have h3 : 0 ≤ v ^ 2 := sq_nonneg v
    linarith
  have hprod : 0 ≤ (3 * u - v) ^ 2 * (3 * u ^ 2 + 14 * u * v + 27 * v ^ 2) :=
    mul_nonneg hsq hq
  rw [← am_gm_quartic_polynomial_identity] at hprod
  linarith

/-- Unconditional supercritical `LIV` `GZK`-destruction theorem over `[LinearOrder R] [IsStrictOrderedRing R]`:
    if the subluminal quartic `LIV` coupling `C_liv` exceeds the critical barrier
    `27 * (4 ε_γ)⁴ < 256 * C_liv * A_th³`, then `4 ε_γ E_p < C_liv E_p⁴ + A_th` holds for
    **EVERY** positive proton energy `E_p > 0` — kinematically eliminating photopion production
    and destroying the `GZK` cutoff. -/
theorem quartic_liv_eliminates_gzk_above_critical {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {C_liv A_th eps_g E_p : R}
    (hC : 0 < C_liv) (hA : 0 < A_th) (hE : 0 < E_p)
    (hcrit : 27 * (4 * eps_g) ^ 4 < 256 * C_liv * A_th ^ 3) :
    4 * eps_g * E_p < C_liv * E_p ^ 4 + A_th := by
  have hE4 : 0 < E_p ^ 4 := pow_pos hE 4
  have hu : 0 ≤ C_liv * E_p ^ 4 := le_of_lt (mul_pos hC hE4)
  have hv : 0 ≤ A_th := le_of_lt hA
  have hamgm : 256 * (C_liv * E_p ^ 4) * A_th ^ 3 ≤ 27 * (C_liv * E_p ^ 4 + A_th) ^ 4 :=
    am_gm_quartic_inequality hu hv
  have hstrict : 27 * (4 * eps_g * E_p) ^ 4 < 256 * (C_liv * E_p ^ 4) * A_th ^ 3 := by
    have hmul : 27 * (4 * eps_g) ^ 4 * E_p ^ 4 < 256 * C_liv * A_th ^ 3 * E_p ^ 4 :=
      mul_lt_mul_of_pos_right hcrit hE4
    have hlhs : 27 * (4 * eps_g * E_p) ^ 4 = 27 * (4 * eps_g) ^ 4 * E_p ^ 4 := by ring
    have hrhs : 256 * (C_liv * E_p ^ 4) * A_th ^ 3 = 256 * C_liv * A_th ^ 3 * E_p ^ 4 := by ring
    linarith
  have hpow4 : (4 * eps_g * E_p) ^ 4 < (C_liv * E_p ^ 4 + A_th) ^ 4 := by linarith
  by_contra hle
  push Not at hle
  have hpos_rhs : 0 ≤ C_liv * E_p ^ 4 + A_th := by linarith
  have h2 : (C_liv * E_p ^ 4 + A_th) ^ 2 ≤ (4 * eps_g * E_p) ^ 2 := by
    nlinarith
  have h4 : (C_liv * E_p ^ 4 + A_th) ^ 4 ≤ (4 * eps_g * E_p) ^ 4 := by
    have hsq_nn : 0 ≤ (C_liv * E_p ^ 4 + A_th) ^ 2 := sq_nonneg _
    nlinarith
  linarith

/-! ### Section 3: Exact `A_4^*` Quartic-Dispersion Planck-Sensitivity Lever -/

/-- Exact cosmic-ray ankle crossover theorem: for cleared Planck-sensitivity lever
    `L_Pl * (m_p² M_Pl²) = E_p⁴`, `L_Pl > 1` holds if and only if `E_p² > m_p M_Pl`
    (`E_p > √(m_p M_Pl) ≈ 3.385 × 10¹⁸ eV`). -/
theorem planck_sensitivity_lever_crossover {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {m_p M_Pl E_p L_Pl : R}
    (hmp : 0 < m_p) (hMPl : 0 < M_Pl) (hE : 0 < E_p)
    (hL : L_Pl * (m_p ^ 2 * M_Pl ^ 2) = E_p ^ 4) :
    1 < L_Pl ↔ m_p * M_Pl < E_p ^ 2 := by
  have hden : 0 < m_p ^ 2 * M_Pl ^ 2 := mul_pos (pow_pos hmp 2) (pow_pos hMPl 2)
  have hmpM : 0 < m_p * M_Pl := mul_pos hmp hMPl
  have hE2 : 0 < E_p ^ 2 := pow_pos hE 2
  constructor
  · intro h1
    have hgt : m_p ^ 2 * M_Pl ^ 2 < E_p ^ 4 := by
      have hm := mul_lt_mul_of_pos_right h1 hden
      linarith
    by_contra hle
    push Not at hle
    have hsq : E_p ^ 4 ≤ m_p ^ 2 * M_Pl ^ 2 := by nlinarith
    linarith
  · intro hgt
    have h4 : m_p ^ 2 * M_Pl ^ 2 < E_p ^ 4 := by nlinarith
    by_contra hle
    push Not at hle
    have hm : L_Pl * (m_p ^ 2 * M_Pl ^ 2) ≤ 1 * (m_p ^ 2 * M_Pl ^ 2) :=
      mul_le_mul_of_nonneg_right hle (le_of_lt hden)
    linarith

/-- Exact cleared amplification bound: whenever `K * (m_p² M_Pl²) < E_p⁴`, the Planck-sensitivity
    lever satisfies `K < L_Pl` (`~6 × 10⁴` at `Pierre Auger E_{1/2}`, `~2.7 × 10⁷` at `Amaterasu`). -/
theorem planck_lever_exceeds_factor_threshold {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {m_p M_Pl E_p L_Pl K : R}
    (hmp : 0 < m_p) (hMPl : 0 < M_Pl)
    (hL : L_Pl * (m_p ^ 2 * M_Pl ^ 2) = E_p ^ 4)
    (hK : K * (m_p ^ 2 * M_Pl ^ 2) < E_p ^ 4) :
    K < L_Pl := by
  have hden : 0 < m_p ^ 2 * M_Pl ^ 2 := mul_pos (pow_pos hmp 2) (pow_pos hMPl 2)
  by_contra hle
  push Not at hle
  have hm : L_Pl * (m_p ^ 2 * M_Pl ^ 2) ≤ K * (m_p ^ 2 * M_Pl ^ 2) :=
    mul_le_mul_of_nonneg_right hle (le_of_lt hden)
  linarith

/-- Exact quartic scaling of the Planck-sensitivity lever under energy rescaling `E_2 = k * E_1`:
    `L_2 * (m_p² M_Pl²) = k⁴ * (L_1 * (m_p² M_Pl²))`. -/
theorem planck_lever_quartic_scaling {R : Type*} [CommRing R]
    {m_p M_Pl E_1 E_2 k L_1 L_2 : R}
    (hscale : E_2 = k * E_1)
    (h1 : L_1 * (m_p ^ 2 * M_Pl ^ 2) = E_1 ^ 4)
    (h2 : L_2 * (m_p ^ 2 * M_Pl ^ 2) = E_2 ^ 4) :
    L_2 * (m_p ^ 2 * M_Pl ^ 2) = k ^ 4 * (L_1 * (m_p ^ 2 * M_Pl ^ 2)) := by
  rw [h2, hscale, h1]
  ring

/-! ### Section 4: Bundled Zero-Global-Instance Tier-2 Bridge Structure & Non-Vacuous `ℤ` Model -/

/-- Bundled Stage-`T2` algebraic bridge uniting relativistic `GZK` pion & `Δ(1232)` thresholds,
    universal quartic `LIV` non-cancellation, and the Planck-sensitivity lever
    (zero global instances; `F26` explicitly remains OPEN). -/
structure GZKCutoffA4StarLIVBridge (R : Type*) [CommRing R] where
  m_p : R
  m_pi : R
  m_Delta : R
  eps_g : R
  E_pi : R
  E_Delta : R
  M_Pl : R
  L_Pl : R
  x_pi : R
  h_pion_th : 4 * eps_g * E_pi = gzkPionThresholdRHS m_p m_pi
  h_delta_th : 4 * eps_g * E_Delta = gzkDeltaThresholdRHS m_p m_Delta
  h_lever : L_Pl * (m_p ^ 2 * M_Pl ^ 2) = E_pi ^ 4

/-- Derived bundled consequence: every `GZKCutoffA4StarLIVBridge` satisfies both the exact
    `Δ - π` threshold gap factorization and universal quartic `LIV` non-cancellation. -/
theorem GZKCutoffA4StarLIVBridge.thresholds_and_noncancellation
    {R : Type*} [CommRing R] (B : GZKCutoffA4StarLIVBridge R) :
    4 * B.eps_g * (B.E_Delta - B.E_pi) =
      (B.m_Delta - (B.m_p + B.m_pi)) * (B.m_Delta + (B.m_p + B.m_pi)) ∧
    1 - (1 - B.x_pi) ^ 3 - B.x_pi ^ 3 = quarticLIVKinematicFactor B.x_pi := by
  constructor
  · have hsub : 4 * B.eps_g * (B.E_Delta - B.E_pi) =
        gzkDeltaThresholdRHS B.m_p B.m_Delta - gzkPionThresholdRHS B.m_p B.m_pi := by
      linear_combination B.h_delta_th - B.h_pion_th
    rw [hsub, gzk_delta_minus_pion_rhs]
  · exact universal_quartic_liv_noncancellation B.x_pi

/-- Concrete non-vacuous `ℤ` model realizing `GZKCutoffA4StarLIVBridge ℤ`
    (`m_p = 1, m_π = 2, m_Δ = 5, ε_γ = 1, E_π = 2, E_Δ = 6, M_Pl = 2, L_Pl = 4`). -/
def gzkCutoffA4StarLIV_int_model : GZKCutoffA4StarLIVBridge ℤ where
  m_p := 1
  m_pi := 2
  m_Delta := 5
  eps_g := 1
  E_pi := 2
  E_Delta := 6
  M_Pl := 2
  L_Pl := 4
  x_pi := 1
  h_pion_th := by unfold gzkPionThresholdRHS; norm_num
  h_delta_th := by unfold gzkDeltaThresholdRHS; norm_num
  h_lever := by norm_num

end QOU.Gravity.GZKCutoffUHECRAndA4StarLIVThresholdBridge
