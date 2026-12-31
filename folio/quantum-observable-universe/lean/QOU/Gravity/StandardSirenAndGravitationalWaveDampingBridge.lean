import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Bright Standard Sirens (`GW170817` / `NGC 4993`), 4D `A₄*` Luminosity-Distance Damping, Running Planck Mass (`α_M`), and Polarization-Inclination Bridge (Stage `T2`)

Pure Stage-`T2` algebraic formalization (over `[CommRing R]` and
`[LinearOrder R] [IsStrictOrderedRing R]`, field-free, proof-complete,
zero global instances) uniting four standard-siren and modified-GW-propagation pillars:

1. **4D Spacetime Flux Conservation vs Extra-Dimension Leakage (`Section 1`):**
   - Exact cleared integer-power law `(d_GW)² R_c^k = (d_EM)² d_EM^k` (`k = D - 4 : ℕ`):
     - At `D = 4` (`k = 0`, 4D `A₄*` aether), `d_GW = d_EM` identically at all distances,
     - For any `D > 4` (`k ≥ 1`) with `0 < R_c < d_EM`, strict excess GW damping `d_EM < d_GW`.
2. **Running Planck-Mass Friction Law (`α_M`, `Section 2`):**
   - Exact cleared law `M_z * d_GW = M_0 * d_EM` proving `d_GW = d_EM ↔ M_z = M_0`,
   - Exact sign trichotomy (`M_z < M_0 ⇒ d_EM < d_GW`, `M_0 < M_z ⇒ d_GW < d_EM`),
   - Constant-`q₀` zero-friction lock (`H_0 * α_M = 2 κ_M (q̇/q₀)` ⇒ `α_M = 0` when `q̇/q₀ = 0`),
   - Cleared optical-clock bound transfer `-(2 κ_α ε_α) ≤ H_0 α_M ≤ 2 κ_α ε_α`.
3. **Standard-Siren Chirp-Mass & Polarization-Inclination Identities (`Section 3`):**
   - Cleared chirp-mass law `M_c⁵ (m₁ + m₂) = (m₁ m₂)³` with equal-mass reduction `2 M_c⁵ = m⁵`,
   - Symmetric mass-ratio ceiling `4 η ≤ 1` with exact equality `4 η = 1 ↔ m₁ = m₂`,
   - Polarization-inclination ratio `(1 + c²) h_× = 2 c h_+` (`c = cos ι`) proving
     `(1 + c²)² (h_+² - h_×²) = (1 - c²)² h_+²`, hence `h_×² ≤ h_+²` (`|h_×| ≤ |h_+|`),
     with exact equality `h_×² = h_+² ↔ c = 1 ∨ c = -1` (face-on binary) whenever `h_+ ≠ 0`.
4. **Bundled Zero-Global-Instance Tier-2 Bridge Structure & Non-Vacuous `ℤ` Model (`Section 4`):**
   - Explicit quarantine boundary: astrophysical data (`GW170817` / `NGC 4993`, `Hotokezaka 2019`
     VLBI inclination, `GWTC-3` graviton-mass dispersion bound) live strictly in the companion
     120/85-dps dual-engine witness, and `F26` (`G_N / M_Pl`) remains explicitly OPEN.

Note on Reeb clock / continuum bridge: this module certifies only exact Stage-`T2` cleared
polynomial and order identities; no empirical fitting or global instances are introduced.
-/

namespace QOU.Gravity.StandardSirenAndGravitationalWaveDampingBridge

/-! ### Section 1: 4D Spacetime Flux Conservation & Extra-Dimension Leakage -/

/-- Exact 4D spacetime flux conservation (`D = 4`, i.e., `k = D - 4 = 0`):
    from `d_GW² * R_c ^ 0 = d_EM² * d_EM ^ 0` with `0 < d_GW` and `0 < d_EM`,
    the gravitational-wave and electromagnetic luminosity distances coincide identically:
    `d_GW = d_EM`. -/
theorem gw_flux_conservation_4d {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {d_GW d_EM R_c : R}
    (hGW : 0 < d_GW) (hEM : 0 < d_EM)
    (hflux : d_GW ^ 2 * R_c ^ (0 : ℕ) = d_EM ^ 2 * d_EM ^ (0 : ℕ)) :
    d_GW = d_EM := by
  simp only [pow_zero, mul_one] at hflux
  have hfac : (d_GW - d_EM) * (d_GW + d_EM) = 0 := by linear_combination hflux
  rcases mul_eq_zero.mp hfac with hsub | hadd
  · linarith
  · linarith

/-- Strict extra-dimension GW leakage damping (`D = 4 + k > 4`, i.e., `k ≥ 1`):
    whenever `0 < R_c < d_EM`, `0 < d_GW`, and `d_GW² * R_c ^ k = d_EM² * d_EM ^ k`,
    gravitational waves suffer strict excess luminosity-distance damping `d_EM < d_GW`. -/
theorem gw_extra_dim_strict_damping {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {d_GW d_EM R_c : R} {k : ℕ}
    (hk : 1 ≤ k) (hRc : 0 < R_c) (hRc_lt : R_c < d_EM) (hGW : 0 < d_GW)
    (hflux : d_GW ^ 2 * R_c ^ k = d_EM ^ 2 * d_EM ^ k) :
    d_EM < d_GW := by
  have hEM : 0 < d_EM := lt_trans hRc hRc_lt
  have hpow_lt : R_c ^ k < d_EM ^ k := by
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hk
    clear hk hflux
    induction m with
    | zero => simpa using hRc_lt
    | succ j ih =>
      have hpos_j : (0 : R) < R_c ^ (1 + j) := pow_pos hRc (1 + j)
      have hpos_e : (0 : R) < d_EM ^ (1 + j) := pow_pos hEM (1 + j)
      have h1 : R_c ^ (1 + j) * R_c < d_EM ^ (1 + j) * R_c :=
        mul_lt_mul_of_pos_right ih hRc
      have h2 : d_EM ^ (1 + j) * R_c < d_EM ^ (1 + j) * d_EM :=
        mul_lt_mul_of_pos_left hRc_lt hpos_e
      have h3 : R_c ^ (1 + (j + 1)) = R_c ^ (1 + j) * R_c := by ring
      have h4 : d_EM ^ (1 + (j + 1)) = d_EM ^ (1 + j) * d_EM := by ring
      rw [h3, h4]
      exact lt_trans h1 h2
  have hEM2 : (0 : R) < d_EM ^ 2 := sq_pos_of_pos hEM
  have hRck : (0 : R) < R_c ^ k := pow_pos hRc k
  have hprod_lt : d_EM ^ 2 * R_c ^ k < d_EM ^ 2 * d_EM ^ k :=
    mul_lt_mul_of_pos_left hpow_lt hEM2
  have hGW2_gt : d_EM ^ 2 < d_GW ^ 2 := by
    by_contra hle
    push Not at hle
    have hmul : d_GW ^ 2 * R_c ^ k ≤ d_EM ^ 2 * R_c ^ k :=
      mul_le_mul_of_nonneg_right hle (le_of_lt hRck)
    linarith
  by_contra hle
  push Not at hle
  have hsq : d_GW ^ 2 ≤ d_EM ^ 2 := by nlinarith
  linarith

/-- Exact `D = 5` (`k = 1`) and `D = 6` (`k = 2`) cleared leakage specializations. -/
theorem gw_extra_dim_d5_d6_cleared {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {d_GW5 d_GW6 d_EM R_c : R}
    (hRc : 0 < R_c) (hEM : 0 < d_EM) (hGW6 : 0 < d_GW6)
    (h5 : d_GW5 ^ 2 * R_c ^ (1 : ℕ) = d_EM ^ 2 * d_EM ^ (1 : ℕ))
    (h6 : d_GW6 ^ 2 * R_c ^ (2 : ℕ) = d_EM ^ 2 * d_EM ^ (2 : ℕ)) :
    d_GW5 ^ 2 * R_c = d_EM ^ 3 ∧ d_GW6 * R_c = d_EM ^ 2 := by
  have hd5 : d_GW5 ^ 2 * R_c = d_EM ^ 3 := by
    simp only [pow_one] at h5
    linear_combination h5
  have hd6_fac : (d_GW6 * R_c - d_EM ^ 2) * (d_GW6 * R_c + d_EM ^ 2) = 0 := by
    linear_combination h6
  have hpos : (0 : R) < d_GW6 * R_c + d_EM ^ 2 :=
    add_pos (mul_pos hGW6 hRc) (sq_pos_of_pos hEM)
  have hd6 : d_GW6 * R_c = d_EM ^ 2 := by
    rcases mul_eq_zero.mp hd6_fac with hsub | hadd
    · linarith
    · linarith
  exact ⟨hd5, hd6⟩

/-! ### Section 2: Running Planck-Mass Friction Law (`α_M`) -/

/-- Exact running Planck-mass friction equivalence: from `M_z * d_GW = M_0 * d_EM`
    with `0 < M_z` and `0 < d_EM`, equality of GW and EM luminosity distances holds
    if and only if the effective Planck mass is constant (`M_z = M_0`). -/
theorem planck_mass_friction_damping_iff {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {M_z M_0 d_GW d_EM : R}
    (hMz : 0 < M_z) (hEM : 0 < d_EM)
    (hfric : M_z * d_GW = M_0 * d_EM) :
    d_GW = d_EM ↔ M_z = M_0 := by
  constructor
  · intro hd
    rw [hd] at hfric
    have hfac : (M_z - M_0) * d_EM = 0 := by linear_combination hfric
    rcases mul_eq_zero.mp hfac with hsub | h0
    · linarith
    · linarith
  · intro hM
    rw [hM] at hfric
    have hfac : M_0 * (d_GW - d_EM) = 0 := by linear_combination hfric
    rcases mul_eq_zero.mp hfac with h0 | hsub
    · linarith
    · linarith

/-- Exact sign trichotomy for running Planck-mass friction (`M_z * d_GW = M_0 * d_EM`):
    if `M_z < M_0` (`α_M > 0`), GW amplitudes suffer excess damping (`d_EM < d_GW`);
    if `M_0 < M_z` (`α_M < 0`), GW amplitudes are anti-damped (`d_GW < d_EM`). -/
theorem planck_mass_friction_sign_ordering {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {M_z M_0 d_GW d_EM : R}
    (hMz : 0 < M_z) (hEM : 0 < d_EM)
    (hfric : M_z * d_GW = M_0 * d_EM) :
    (M_z < M_0 → d_EM < d_GW) ∧ (M_0 < M_z → d_GW < d_EM) := by
  constructor
  · intro hlt
    have hdiff : M_z * (d_GW - d_EM) = (M_0 - M_z) * d_EM := by linear_combination hfric
    have hrhs : (0 : R) < (M_0 - M_z) * d_EM := mul_pos (by linarith) hEM
    by_contra hle
    push Not at hle
    have hlhs : M_z * (d_GW - d_EM) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hMz) (by linarith)
    linarith
  · intro hgt
    have hdiff : M_z * (d_EM - d_GW) = (M_z - M_0) * d_EM := by linear_combination -hfric
    have hrhs : (0 : R) < (M_z - M_0) * d_EM := mul_pos (by linarith) hEM
    by_contra hle
    push Not at hle
    have hlhs : M_z * (d_EM - d_GW) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hMz) (by linarith)
    linarith

/-- Constant-`q₀` zero-friction lock: from `H_0 * α_M = 2 κ_M q_dot_over_q` with `0 < H_0`,
    vanishing `q₀` drift (`q_dot_over_q = 0`) forces `α_M = 0` identically. -/
theorem qou_constant_q0_zero_friction {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {H_0 alpha_M kappa_M q_drift : R}
    (hH : 0 < H_0)
    (hdef : H_0 * alpha_M = 2 * kappa_M * q_drift)
    (hq : q_drift = 0) :
    alpha_M = 0 := by
  rw [hq, mul_zero] at hdef
  rcases mul_eq_zero.mp hdef with h0 | h1
  · linarith
  · exact h1

/-- Cleared optical-clock bound transfer to running Planck-mass friction `α_M`:
    from `H_0 * α_M = 2 κ_α a_drift` (`0 ≤ κ_α`) and `-ε_α ≤ a_drift ≤ ε_α`,
    we obtain `-(2 κ_α ε_α) ≤ H_0 * α_M ≤ 2 κ_α ε_α`. -/
theorem qou_optical_clock_friction_bound {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {H_0 alpha_M kappa_alpha a_drift eps_alpha : R}
    (hk : 0 ≤ kappa_alpha)
    (hdef : H_0 * alpha_M = 2 * kappa_alpha * a_drift)
    (hlo : -eps_alpha ≤ a_drift)
    (hhi : a_drift ≤ eps_alpha) :
    -(2 * kappa_alpha * eps_alpha) ≤ H_0 * alpha_M ∧
    H_0 * alpha_M ≤ 2 * kappa_alpha * eps_alpha := by
  have h2k : (0 : R) ≤ 2 * kappa_alpha := by linarith
  rw [hdef]
  constructor
  · have h := mul_le_mul_of_nonneg_left hlo h2k
    linarith
  · exact mul_le_mul_of_nonneg_left hhi h2k

/-! ### Section 3: Standard-Siren Chirp-Mass & Polarization-Inclination Identities -/

/-- Exact equal-mass reduction of the cleared chirp-mass law
    `M_c⁵ (m₁ + m₂) = (m₁ m₂)³`: at `m₁ = m₂ = m > 0`, `2 M_c⁵ = m⁵`. -/
theorem chirp_mass_equal_mass_cleared {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {M_c m : R} (hm : 0 < m)
    (hchirp : M_c ^ 5 * (m + m) = (m * m) ^ 3) :
    (2 : R) * M_c ^ 5 = m ^ 5 := by
  have hfac : m * (2 * M_c ^ 5 - m ^ 5) = 0 := by linear_combination hchirp
  rcases mul_eq_zero.mp hfac with h0 | h1
  · linarith
  · linarith

/-- Exact symmetric mass-ratio bound `4 η ≤ 1` with equality iff equal-mass (`m₁ = m₂`):
    from `(m₁ + m₂)² η = m₁ m₂` (`0 < m₁ + m₂`), `(m₁ + m₂)² (1 - 4 η) = (m₁ - m₂)²`. -/
theorem symmetric_mass_ratio_ceiling_iff {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {m1 m2 eta : R} (hm : 0 < m1 + m2)
    (heta : (m1 + m2) ^ 2 * eta = m1 * m2) :
    (4 : R) * eta ≤ 1 ∧ ((4 : R) * eta = 1 ↔ m1 = m2) := by
  have hid : (m1 + m2) ^ 2 * (1 - 4 * eta) = (m1 - m2) ^ 2 := by
    linear_combination -4 * heta
  have hm2 : (0 : R) < (m1 + m2) ^ 2 := sq_pos_of_pos hm
  have hle : (4 : R) * eta ≤ 1 := by
    by_contra hgt
    push Not at hgt
    have hlhs : (m1 + m2) ^ 2 * (1 - 4 * eta) < 0 := mul_neg_of_pos_of_neg hm2 (by linarith)
    have hrhs : (0 : R) ≤ (m1 - m2) ^ 2 := sq_nonneg (m1 - m2)
    linarith
  have hiff : (4 : R) * eta = 1 ↔ m1 = m2 := by
    constructor
    · intro h4
      have h0 : (m1 - m2) ^ 2 = 0 := by
        rw [← hid, h4]
        ring
      have hsub : m1 - m2 = 0 := sq_eq_zero_iff.mp h0
      linarith
    · intro heq
      have h0 : (m1 + m2) ^ 2 * (1 - 4 * eta) = 0 := by
        rw [hid, heq]
        ring
      rcases mul_eq_zero.mp h0 with hm0 | h1
      · linarith
      · linarith
  exact ⟨hle, hiff⟩

/-- Pure `[CommRing R]` polarization-inclination algebraic identities:
    from `(1 + c²) h_× = 2 c h_+` (`c = cos ι`), we obtain exact cleared
    difference/sum factorizations and squared amplitude defect
    `(1 + c²)² (h_+² - h_×²) = (1 - c²)² h_+²`. -/
theorem polarization_inclination_identities {R : Type*} [CommRing R]
    {c h_plus h_cross : R}
    (hpol : (1 + c ^ 2) * h_cross = 2 * c * h_plus) :
    (1 + c ^ 2) * (h_plus - h_cross) = (1 - c) ^ 2 * h_plus ∧
    (1 + c ^ 2) * (h_plus + h_cross) = (1 + c) ^ 2 * h_plus ∧
    (1 + c ^ 2) ^ 2 * (h_plus ^ 2 - h_cross ^ 2) = (1 - c ^ 2) ^ 2 * h_plus ^ 2 := by
  have h1 : (1 + c ^ 2) * (h_plus - h_cross) = (1 - c) ^ 2 * h_plus := by
    linear_combination -hpol
  have h2 : (1 + c ^ 2) * (h_plus + h_cross) = (1 + c) ^ 2 * h_plus := by
    linear_combination hpol
  have h3 : (1 + c ^ 2) ^ 2 * (h_plus ^ 2 - h_cross ^ 2) = (1 - c ^ 2) ^ 2 * h_plus ^ 2 := by
    have hsq := congrArg (· ^ 2) hpol
    linear_combination -hsq
  exact ⟨h1, h2, h3⟩

/-- Strict polarization amplitude dominance `h_×² ≤ h_+²` (`|h_×| ≤ |h_+|`) for every
    binary inclination `c = cos ι`, with exact circular-polarization equality
    `h_×² = h_+² ↔ c = 1 ∨ c = -1` (face-on binary) whenever `h_+ ≠ 0`. -/
theorem polarization_amplitude_bound_iff_face_on {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {c h_plus h_cross : R}
    (hhp : h_plus ≠ 0)
    (hpol : (1 + c ^ 2) * h_cross = 2 * c * h_plus) :
    h_cross ^ 2 ≤ h_plus ^ 2 ∧ (h_cross ^ 2 = h_plus ^ 2 ↔ c = 1 ∨ c = -1) := by
  rcases polarization_inclination_identities hpol with ⟨_, _, h3⟩
  have h1c2 : (0 : R) < 1 + c ^ 2 := by
    have hc2 : (0 : R) ≤ c ^ 2 := sq_nonneg c
    linarith
  have h1c2_sq : (0 : R) < (1 + c ^ 2) ^ 2 := sq_pos_of_pos h1c2
  have hrhs_nn : (0 : R) ≤ (1 - c ^ 2) ^ 2 * h_plus ^ 2 :=
    mul_nonneg (sq_nonneg (1 - c ^ 2)) (sq_nonneg h_plus)
  have hle : h_cross ^ 2 ≤ h_plus ^ 2 := by
    by_contra hgt
    push Not at hgt
    have hlhs : (1 + c ^ 2) ^ 2 * (h_plus ^ 2 - h_cross ^ 2) < 0 :=
      mul_neg_of_pos_of_neg h1c2_sq (by linarith)
    linarith
  have hiff : h_cross ^ 2 = h_plus ^ 2 ↔ c = 1 ∨ c = -1 := by
    constructor
    · intro heq
      rw [heq, sub_self, mul_zero] at h3
      have hp2 : (0 : R) < h_plus ^ 2 := sq_pos_of_ne_zero hhp
      rcases mul_eq_zero.mp h3.symm with h0 | hhp0
      · have h1m : 1 - c ^ 2 = 0 := sq_eq_zero_iff.mp h0
        have hfac : (1 - c) * (1 + c) = 0 := by linear_combination h1m
        rcases mul_eq_zero.mp hfac with hpos | hneg
        · left; linarith
        · right; linarith
      · linarith
    · intro hc
      have h1m : 1 - c ^ 2 = 0 := by
        rcases hc with rfl | rfl <;> ring
      rw [h1m, zero_pow (by norm_num), zero_mul] at h3
      rcases mul_eq_zero.mp h3 with h0 | hsub
      · linarith
      · linarith
  exact ⟨hle, hiff⟩

/-! ### Section 4: Bundled Tier-2 Quarantine Bridge Structure & Non-Vacuous `ℤ` Model -/

/-- Bundled Stage-`T2` algebraic bridge uniting 4D spacetime flux conservation,
    running Planck-mass friction, chirp-mass & symmetric mass-ratio identities,
    and GW polarization-inclination dominance (zero global instances).
    Empirical parameters (`GW170817` / `NGC 4993`, `Hotokezaka 2019` VLBI jet,
    `GWTC-3` graviton mass) are quarantined strictly in the companion witness,
    and `F26` (`G_N / M_Pl`) remains explicitly OPEN. -/
structure StandardSirenGWDampingBridge (R : Type*) [CommRing R] where
  d_GW : R
  d_EM : R
  R_c : R
  h_flux_4d : d_GW ^ 2 * R_c ^ (0 : ℕ) = d_EM ^ 2 * d_EM ^ (0 : ℕ)
  M_z : R
  M_0 : R
  h_friction : M_z * d_GW = M_0 * d_EM
  m1 : R
  m2 : R
  M_c : R
  eta : R
  h_chirp : M_c ^ 5 * (m1 + m2) = (m1 * m2) ^ 3
  h_eta : (m1 + m2) ^ 2 * eta = m1 * m2
  cos_iota : R
  h_plus : R
  h_cross : R
  h_pol : (1 + cos_iota ^ 2) * h_cross = 2 * cos_iota * h_plus

/-- Derived bundled consequence: every `StandardSirenGWDampingBridge` satisfies the
    exact polarization squared-amplitude defect identity alongside the cleared
    symmetric mass-ratio identity `(m₁ + m₂)² (1 - 4 η) = (m₁ - m₂)²`. -/
theorem StandardSirenGWDampingBridge.mass_and_polarization_identities
    {R : Type*} [CommRing R] (B : StandardSirenGWDampingBridge R) :
    (B.m1 + B.m2) ^ 2 * (1 - 4 * B.eta) = (B.m1 - B.m2) ^ 2 ∧
    (1 + B.cos_iota ^ 2) ^ 2 * (B.h_plus ^ 2 - B.h_cross ^ 2) =
      (1 - B.cos_iota ^ 2) ^ 2 * B.h_plus ^ 2 :=
  ⟨by linear_combination -4 * B.h_eta,
   (polarization_inclination_identities B.h_pol).2.2⟩

/-- Concrete non-vacuous `ℤ` model realizing `StandardSirenGWDampingBridge ℤ`
    at 4D constant-Planck-mass face-on GR (`d_GW = d_EM = 1`, `M_z = M_0 = 1`, `cos ι = 1`). -/
def standardSirenGWDamping_int_model : StandardSirenGWDampingBridge ℤ where
  d_GW := 1
  d_EM := 1
  R_c := 1
  h_flux_4d := by norm_num
  M_z := 1
  M_0 := 1
  h_friction := by norm_num
  m1 := 0
  m2 := 0
  M_c := 0
  eta := 0
  h_chirp := by norm_num
  h_eta := by norm_num
  cos_iota := 1
  h_plus := 1
  h_cross := 1
  h_pol := by norm_num

end QOU.Gravity.StandardSirenAndGravitationalWaveDampingBridge
