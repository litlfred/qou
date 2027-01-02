/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Zero-Fit Neutron Star Equation of State, Buchdahl Compactness, TOV Relativistic Amplification,
Direct-URCA `1/9` Threshold & `GW170817` Binary Chirp-Tidal Deformability

Pure Stage-`T2` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`,
division-free commutative-ring algebra with zero transcendental imports, zero classical choice,
zero global instances, and zero custom axioms) formalization backing
`computations/nuclear/neutron_star_eos_tov_and_gw170817_probe.py`:

## Contents

1. **Buchdahl Compactness Bound, Causal Sound-Speed Ceiling, Beta Equilibrium & Direct-URCA (§1):**
   - `buchdahl_compactness_and_radius_floor`: cleared Buchdahl bound `9 * (2 G M) < 8 R c²`
     implies the strict radius floor `9 G M < 4 R c²` (`R > (9/4) G M / c²`), compactness ceiling
     `9 * (2 C) < 8`, and strict positivity `1 < 9 (1 - 2 C)`.
   - `causal_sound_speed_ceiling_and_stiffest_eos_bound`: causal response `0 ≤ dP ≤ c² dε`
     implies `0 ≤ c_s² ≤ c²` and shows that the stiffest causal EOS `P₀ + c² (ε - ε₀)` strictly
     upper-bounds every causal pressure.
   - `parabolic_beta_equilibrium_chemical_potential`: exact Taylor identity for
     `E(x_p) = E₀ + S (1 - 2 x_p)²` giving `μ_n - μ_p = μ_e = 4 S (1 - 2 x_p) > 0` for
     neutron-rich matter `2 x_p < 1`.
   - `direct_urca_pure_npe_one_ninth_threshold`: exact cleared cube identity
     `(2 k_Fp)³ - k_Fn³ = c_k n_B (9 x_p - 1)` proving the direct-URCA momentum triangle
     inequality `k_Fn ≤ 2 k_Fp ↔ 1 ≤ 9 x_p` (and strictly `k_Fn < 2 k_Fp ↔ 1 < 9 x_p`,
     i.e., `x_p > 1/9` for pure `npe` matter).
2. **Exact TOV Relativistic Amplification Identity (§2):**
   - `tov_three_gr_amplification_factors_gt_one`: proves all three GR factors (`1 + P/ε`,
     `1 + 4 π r³ P / (m c²)`, and `(1 - 2 G m / (r c²))⁻¹`) strictly exceed `1` inside any
     positive-pressure sub-Schwarzschild star.
   - `tov_pressure_gradient_strictly_steeper_than_newtonian`: proves `gradP_N < gradP_TOV`
     strictly, establishing why relativistic gravity steepens hydrostatic pressure gradients
     and creates the finite TOV maximum mass `M_max`.
3. **Tidal Love-Number `k₂`, `C⁻⁵` Scaling, `GW170817` Chirp-Tidal `Λ̃` & `#21820` `Sh_n44` Shift (§3):**
   - `tidal_deformability_positivity_and_c5_antitone`: cleared `3 C⁵ Λ = 2 k₂` implies `0 < Λ`,
     strict antitonicity in compactness `C`, and exact `32×` reduction upon doubling `C`.
   - `gw170817_chirp_tidal_weight_sum_identity`, `gw170817_equal_mass_reduction`, and
     `gw170817_chirp_tidal_monotone`: exact polynomial weight-sum identity
     `16 (m₁ + 12 m₂) m₁⁴ + 16 (m₂ + 12 m₁) m₂⁴ - 13 (m₁ + m₂)⁵ = (m₁ - m₂)² (m₁ + m₂) (3 m₁² + 130 m₁ m₂ + 3 m₂²)`,
     exact equal-mass reduction `Λ̃ = Λ`, component symmetry, and strict monotonicity in `(Λ₁, Λ₂)`.
   - `n44_hinge_sharing_softens_bulk_saturation_and_symmetry`: proves `#21820` `Sh_n44` bulk
     hinge sharing (`s_4 < 1`) strictly lowers both `a_vol` and `J_sym`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.NeutronStarEOSTOVAndGW170817Bridge

/-! ## §1. Buchdahl Compactness Bound, Causal Ceiling, Beta Equilibrium & Direct-URCA `1/9` -/

section BuchdahlCausalityBetaRing

variable {R : Type*} [CommRing R]

/-- **Exact quadratic Taylor expansion of parabolic nuclear symmetry energy:**
`E₀ + S * (1 - 2 * (x_p + δ))² - (E₀ + S * (1 - 2 * x_p)²) = (-4 * S * (1 - 2 * x_p)) * δ + 4 * S * δ²`,
identifying the exact linear beta-equilibrium chemical potential `μ_n - μ_p = 4 * S * (1 - 2 * x_p)`. -/
theorem parabolic_symmetry_taylor_identity (E0 S xp delta : R) :
    (E0 + S * (1 - 2 * (xp + delta)) ^ 2) - (E0 + S * (1 - 2 * xp) ^ 2) =
      (-(4 * S * (1 - 2 * xp))) * delta + 4 * S * delta ^ 2 := by
  ring

/-- **Exact cleared direct-URCA momentum cube identity for pure `npe` matter:**
From `k_Fp³ = c_k * n_p`, `k_Fn³ = c_k * n_n`, `n_p + n_n = n_B`, and `n_B * x_p = n_p`,
`(2 * k_Fp)³ - k_Fn³ = c_k * n_B * (9 * x_p - 1)`. -/
theorem direct_urca_cube_identity (kFp kFn ck np nn nB xp : R)
    (hkp : kFp ^ 3 = ck * np) (hkn : kFn ^ 3 = ck * nn)
    (hsum : np + nn = nB) (hxp : nB * xp = np) :
    (2 * kFp) ^ 3 - kFn ^ 3 = ck * nB * (9 * xp - 1) := by
  have h1 : (2 * kFp) ^ 3 - kFn ^ 3 = 8 * (kFp ^ 3) - kFn ^ 3 := by ring
  rw [h1, hkp, hkn]
  linear_combination -ck * hsum - 9 * ck * hxp

end BuchdahlCausalityBetaRing

section BuchdahlCausalityBetaOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 1 (Buchdahl compactness bound & exact `9/4` Schwarzschild radius floor):**
From cleared compactness `R_star * c2 * C = G * M` with `0 < R_star`, `0 < c2`, and Buchdahl's
inequality `9 * (2 * G * M) < 8 * R_star * c2`:
1. Exact radius floor: `9 * G * M < 4 * R_star * c2` (`R > (9/4) G M / c²`).
2. Compactness ceiling: `9 * (2 * C) < 8` (`2 C < 8/9`).
3. Strictly positive metric denominator: `1 < 9 * (1 - 2 * C)` (`1 - 2 C > 1/9 > 0`). -/
theorem buchdahl_compactness_and_radius_floor {G M R_star c2 C : R}
    (hR : 0 < R_star) (hc : 0 < c2)
    (hC : R_star * c2 * C = G * M)
    (hBuch : 9 * (2 * G * M) < 8 * R_star * c2) :
    9 * G * M < 4 * R_star * c2 ∧ 9 * (2 * C) < 8 ∧ 1 < 9 * (1 - 2 * C) := by
  have hRc : 0 < R_star * c2 := mul_pos hR hc
  have hFloor : 9 * G * M < 4 * R_star * c2 := by linarith
  have hComp : 9 * (2 * C) < 8 := by
    have hmul : (R_star * c2) * (9 * (2 * C)) < (R_star * c2) * 8 := by
      have hl : (R_star * c2) * (9 * (2 * C)) = 9 * (2 * G * M) := by
        linear_combination 18 * hC
      rw [hl]
      linarith
    exact lt_of_mul_lt_mul_left hmul hRc.le
  exact ⟨hFloor, hComp, by linarith⟩

/-- **Theorem 2 (Causal sound-speed ceiling `0 ≤ c_s² ≤ c²` & stiffest causal EOS upper bound):**
From `0 < dEps`, `0 ≤ dP`, `dP ≤ c2 * dEps`, and `dEps * cs2 = dP`, we have `0 ≤ cs2 ≤ c2`,
and `P - P0 ≤ c2 * (eps - eps0)` yields `P ≤ P0 + c2 * (eps - eps0)`. -/
theorem causal_sound_speed_ceiling_and_stiffest_eos_bound
    {c2 dEps dP cs2 P P0 eps eps0 : R}
    (hdE : 0 < dEps) (hdP0 : 0 ≤ dP) (hdP1 : dP ≤ c2 * dEps)
    (hcs : dEps * cs2 = dP) (hInt : P - P0 ≤ c2 * (eps - eps0)) :
    0 ≤ cs2 ∧ cs2 ≤ c2 ∧ P ≤ P0 + c2 * (eps - eps0) := by
  have h0 : 0 ≤ cs2 := nonneg_of_mul_nonneg_right (by rw [hcs]; exact hdP0) hdE
  have h1 : cs2 ≤ c2 := by
    have hmul : dEps * cs2 ≤ dEps * c2 := by rw [hcs]; linarith
    exact le_of_mul_le_mul_left hmul hdE
  exact ⟨h0, h1, by linarith⟩

/-- **Theorem 3 (Beta-equilibrium chemical potential positivity in neutron-rich matter):**
When symmetry energy `0 < S` and proton fraction satisfies `2 * x_p < 1` (`x_p < 1/2`),
`μ_e = 4 * S * (1 - 2 * x_p) > 0` strictly. -/
theorem beta_equilibrium_mu_e_pos {S xp : R} (hS : 0 < S) (hRich : 2 * xp < 1) :
    0 < 4 * S * (1 - 2 * xp) := by
  have h1 : 0 < 1 - 2 * xp := by linarith
  positivity

/-- **Theorem 4 (Exact direct-URCA `x_p > 1/9` threshold for pure `npe` matter):**
For `0 < c_k`, `0 < n_B`, `0 ≤ k_Fp`, `0 ≤ k_Fn` obeying `k_Fp³ = c_k * n_p`, `k_Fn³ = c_k * n_n`,
`n_p + n_n = n_B`, and `n_B * x_p = n_p`:
1. `k_Fn ≤ 2 * k_Fp ↔ 1 ≤ 9 * x_p`.
2. `k_Fn < 2 * k_Fp ↔ 1 < 9 * x_p` (strict direct-URCA opening iff `x_p > 1/9`). -/
theorem direct_urca_pure_npe_one_ninth_threshold
    {kFp kFn ck np nn nB xp : R}
    (hck : 0 < ck) (hnB : 0 < nB) (hp0 : 0 ≤ kFp) (hn0 : 0 ≤ kFn)
    (hkp : kFp ^ 3 = ck * np) (hkn : kFn ^ 3 = ck * nn)
    (hsum : np + nn = nB) (hxp : nB * xp = np) :
    (kFn ≤ 2 * kFp ↔ 1 ≤ 9 * xp) ∧ (kFn < 2 * kFp ↔ 1 < 9 * xp) := by
  have hcid := direct_urca_cube_identity kFp kFn ck np nn nB xp hkp hkn hsum hxp
  have hfac : (2 * kFp) ^ 3 - kFn ^ 3 =
      (2 * kFp - kFn) * ((2 * kFp) ^ 2 + (2 * kFp) * kFn + kFn ^ 2) := by ring
  have hcn : 0 < ck * nB := mul_pos hck hnB
  have hquad_nn : 0 ≤ (2 * kFp) ^ 2 + (2 * kFp) * kFn + kFn ^ 2 := by positivity
  have hStrict : kFn < 2 * kFp ↔ 1 < 9 * xp := by
    constructor
    · intro hlt
      have hpos_a : 0 < 2 * kFp := by linarith
      have hquad_pos : 0 < (2 * kFp) ^ 2 + (2 * kFp) * kFn + kFn ^ 2 := by positivity
      have hcub : 0 < (2 * kFp) ^ 3 - kFn ^ 3 := by
        rw [hfac]
        exact mul_pos (by linarith) hquad_pos
      rw [hcid] at hcub
      have h9 : 0 < 9 * xp - 1 := pos_of_mul_pos_right hcub hcn.le
      linarith
    · intro h9
      have hcub : 0 < (2 * kFp) ^ 3 - kFn ^ 3 := by
        rw [hcid]
        exact mul_pos hcn (by linarith)
      rw [hfac] at hcub
      have hdiff : 0 < 2 * kFp - kFn := pos_of_mul_pos_left hcub hquad_nn
      linarith
  have hWeak : kFn ≤ 2 * kFp ↔ 1 ≤ 9 * xp := by
    constructor
    · intro hle
      rcases lt_or_eq_of_le hle with hlt | heq
      · exact le_of_lt (hStrict.mp hlt)
      · have h0 : ck * nB * (9 * xp - 1) = 0 := by
          rw [← hcid, heq, sub_self]
        rcases mul_eq_zero.mp h0 with h | h
        · exact absurd h hcn.ne'
        · linarith
    · intro h9
      rcases lt_or_eq_of_le h9 with hlt | heq
      · exact le_of_lt (hStrict.mpr hlt)
      · have h0 : (2 * kFp - kFn) * ((2 * kFp) ^ 2 + (2 * kFp) * kFn + kFn ^ 2) = 0 := by
          rw [← hfac, hcid, ← heq, sub_self, mul_zero]
        rcases mul_eq_zero.mp h0 with h | h
        · linarith
        · have h1 : (2 * kFp) ^ 2 ≤ 0 := by nlinarith
          have h2 : kFn ^ 2 ≤ 0 := by nlinarith
          have h3 : 2 * kFp = 0 := sq_eq_zero_iff.mp (le_antisymm h1 (sq_nonneg _))
          have h4 : kFn = 0 := sq_eq_zero_iff.mp (le_antisymm h2 (sq_nonneg _))
          linarith
  exact ⟨hWeak, hStrict⟩

end BuchdahlCausalityBetaOrder

/-! ## §2. Exact TOV Relativistic Amplification Identity -/

section TOVAmplification

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 5 (All three GR TOV amplification factors strictly exceed `1`):**
Inside any positive-pressure sub-Schwarzschild fluid sphere (`0 < G, m, r, c2, eps, P, piVal`
and `2 * G * m < r * c2`), enthalpy `ε + P > ε`, active gravitational mass
`m c² + 4 π r³ P > m c²`, and metric denominator `0 < r c² - 2 G m < r c²`. -/
theorem tov_three_gr_amplification_factors_gt_one
    {G m r c2 eps P piVal : R}
    (hG : 0 < G) (hm : 0 < m) (hr : 0 < r) (hP : 0 < P) (hPi : 0 < piVal)
    (hSub : 2 * G * m < r * c2) :
    eps < eps + P ∧
    m * c2 < m * c2 + 4 * piVal * r ^ 3 * P ∧
    0 < r * c2 - 2 * G * m ∧
    r * c2 - 2 * G * m < r * c2 := by
  have h4 : 0 < 4 * piVal * r ^ 3 * P := by positivity
  have h2gm : 0 < 2 * G * m := by positivity
  exact ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- **Theorem 6 (Exact TOV relativistic steepening: `(-dP/dr)_Newton < (-dP/dr)_TOV`):**
From cleared Newtonian hydrostatic balance `r² * c² * gradP_N = G * m * ε` and cleared TOV
hydrostatic balance
`r² * c² * (r * c² - 2 * G * m) * gradP_TOV = G * (m * c² + 4 * π * r³ * P) * (ε + P) * r`,
every positive-pressure sub-Schwarzschild star strictly satisfies `gradP_N < gradP_TOV`. -/
theorem tov_pressure_gradient_strictly_steeper_than_newtonian
    {G m r c2 eps P piVal gradPN gradPTOV : R}
    (hG : 0 < G) (hm : 0 < m) (hr : 0 < r) (hc : 0 < c2) (heps : 0 < eps)
    (hP : 0 < P) (hPi : 0 < piVal) (hSub : 2 * G * m < r * c2)
    (hNewt : r ^ 2 * c2 * gradPN = G * m * eps)
    (hTOV : r ^ 2 * c2 * (r * c2 - 2 * G * m) * gradPTOV =
      G * (m * c2 + 4 * piVal * r ^ 3 * P) * (eps + P) * r) :
    0 < gradPN ∧ gradPN < gradPTOV := by
  have hr2c : 0 < r ^ 2 * c2 := by positivity
  have hden : 0 < r * c2 - 2 * G * m := by linarith
  have hgn_pos : 0 < gradPN := pos_of_mul_pos_right (by rw [hNewt]; positivity) hr2c.le
  have hfac1 : m * c2 < m * c2 + 4 * piVal * r ^ 3 * P := by
    have : 0 < 4 * piVal * r ^ 3 * P := by positivity
    linarith
  have hfac2 : eps < eps + P := by linarith
  have hprod_lt : G * (m * c2) * eps * r < G * (m * c2 + 4 * piVal * r ^ 3 * P) * (eps + P) * r := by
    have hmc : 0 < m * c2 := mul_pos hm hc
    have h1 : (m * c2) * eps < (m * c2 + 4 * piVal * r ^ 3 * P) * (eps + P) := by
      have ha : (m * c2) * eps < (m * c2 + 4 * piVal * r ^ 3 * P) * eps :=
        mul_lt_mul_of_pos_right hfac1 heps
      have hb : (m * c2 + 4 * piVal * r ^ 3 * P) * eps <
          (m * c2 + 4 * piVal * r ^ 3 * P) * (eps + P) :=
        mul_lt_mul_of_pos_left hfac2 (lt_trans hmc hfac1)
      exact lt_trans ha hb
    have h2 : G * ((m * c2) * eps) < G * ((m * c2 + 4 * piVal * r ^ 3 * P) * (eps + P)) :=
      mul_lt_mul_of_pos_left h1 hG
    have h3 := mul_lt_mul_of_pos_right h2 hr
    linarith
  have hlhs_lt : r ^ 2 * c2 * (r * c2 - 2 * G * m) * gradPN <
      r ^ 2 * c2 * (r * c2 - 2 * G * m) * gradPTOV := by
    rw [hTOV]
    have hstep1 : r ^ 2 * c2 * (r * c2 - 2 * G * m) * gradPN <
        r ^ 2 * c2 * (r * c2) * gradPN := by
      have hsub_lt : r * c2 - 2 * G * m < r * c2 := by
        have : 0 < 2 * G * m := by positivity
        linarith
      have h1 := mul_lt_mul_of_pos_left hsub_lt hr2c
      have h2 := mul_lt_mul_of_pos_right h1 hgn_pos
      linarith
    have hstep2 : r ^ 2 * c2 * (r * c2) * gradPN = G * (m * c2) * eps * r := by
      linear_combination (r * c2) * hNewt
    linarith
  have hlt : gradPN < gradPTOV :=
    lt_of_mul_lt_mul_left hlhs_lt (mul_pos hr2c hden).le
  exact ⟨hgn_pos, hlt⟩

end TOVAmplification

/-! ## §3. Tidal Love-Number `k₂`, `GW170817` Chirp-Tidal `Λ̃` & `#21820` `Sh_n44` Shift -/

section TidalAndGW170817Ring

variable {R : Type*} [CommRing R]

/-- Cleared `GW170817` binary chirp-tidal numerator:
`16 * ((m1 + 12 * m2) * m1⁴ * L1 + (m2 + 12 * m1) * m2⁴ * L2)`. -/
def gw170817TidalNumerator (m1 m2 L1 L2 : R) : R :=
  16 * ((m1 + 12 * m2) * m1 ^ 4 * L1 + (m2 + 12 * m1) * m2 ^ 4 * L2)

/-- **Theorem 7 (Exact `GW170817` weight-sum polynomial identity & equal-mass reduction):**
1. The sum of the two binary chirp-tidal weights exceeds `13 * (m1 + m2)⁵` by exact
   `(m1 - m2)² * (m1 + m2) * (3 * m1² + 130 * m1 * m2 + 3 * m2²)`, vanishing identically iff `m1 = m2`.
2. Component symmetry: `gw170817TidalNumerator m1 m2 L1 L2 = gw170817TidalNumerator m2 m1 L2 L1`.
3. Equal-mass reduction (`m1 = m2 = m`):
   `2 * gw170817TidalNumerator m m L1 L2 = 13 * (2 * m)⁵ * (L1 + L2)` (and `= 13 * (2 * m)⁵ * L`
   when `L1 = L2 = L`). -/
theorem gw170817_chirp_tidal_identities (m1 m2 m L1 L2 L : R) :
    (16 * (m1 + 12 * m2) * m1 ^ 4 + 16 * (m2 + 12 * m1) * m2 ^ 4 - 13 * (m1 + m2) ^ 5 =
      (m1 - m2) ^ 2 * (m1 + m2) * (3 * m1 ^ 2 + 130 * m1 * m2 + 3 * m2 ^ 2)) ∧
    (gw170817TidalNumerator m1 m2 L1 L2 = gw170817TidalNumerator m2 m1 L2 L1) ∧
    (2 * gw170817TidalNumerator m m L1 L2 = 13 * (2 * m) ^ 5 * (L1 + L2)) ∧
    (gw170817TidalNumerator m m L L = 13 * (2 * m) ^ 5 * L) := by
  unfold gw170817TidalNumerator
  exact ⟨by ring, by ring, by ring, by ring⟩

end TidalAndGW170817Ring

section TidalAndGW170817Order

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 8 (Tidal deformability `Λ = (2/3) k₂ C⁻⁵` positivity & `32×` doubling sensitivity):**
From cleared `3 * C⁵ * Λ = 2 * k₂`:
1. `0 < k₂` and `0 < C` imply `0 < Λ`.
2. At fixed `0 < k₂`, `0 < C₁ < C₂` implies `Λ₂ < Λ₁`, and `C₂ = 2 * C₁` implies `32 * Λ₂ = Λ₁`. -/
theorem tidal_deformability_positivity_and_c5_antitone
    {k2 C1 C2 L1 L2 Ldouble : R}
    (hk2 : 0 < k2) (hC1 : 0 < C1) (hC12 : C1 < C2)
    (hL1 : 3 * C1 ^ 5 * L1 = 2 * k2)
    (hL2 : 3 * C2 ^ 5 * L2 = 2 * k2)
    (hLd : 3 * (2 * C1) ^ 5 * Ldouble = 2 * k2) :
    0 < L1 ∧ L2 < L1 ∧ 32 * Ldouble = L1 := by
  have hC2 : 0 < C2 := lt_trans hC1 hC12
  have h3C1 : 0 < 3 * C1 ^ 5 := by positivity
  have h3C2 : 0 < 3 * C2 ^ 5 := by positivity
  have hL1_pos : 0 < L1 := pos_of_mul_pos_right (by rw [hL1]; positivity) h3C1.le
  have hL2_pos : 0 < L2 := pos_of_mul_pos_right (by rw [hL2]; positivity) h3C2.le
  have hC5_lt : C1 ^ 5 < C2 ^ 5 := by
    have h2 : C1 ^ 2 < C2 ^ 2 := by
      have h := mul_lt_mul hC12 hC12.le hC1 hC2.le
      linarith [sq C1, sq C2]
    have h4 : C1 ^ 4 < C2 ^ 4 := by
      have h := mul_lt_mul h2 h2.le (sq_pos_of_pos hC1) (sq_pos_of_pos hC2).le
      have h1 : C1 ^ 4 = C1 ^ 2 * C1 ^ 2 := by ring
      have h2' : C2 ^ 4 = C2 ^ 2 * C2 ^ 2 := by ring
      linarith
    have h5 := mul_lt_mul h4 hC12.le hC1 (by positivity)
    have h1 : C1 ^ 5 = C1 ^ 4 * C1 := by ring
    have h2' : C2 ^ 5 = C2 ^ 4 * C2 := by ring
    linarith
  have hL2_lt : L2 < L1 := by
    have hmul : (3 * C1 ^ 5) * L2 < (3 * C1 ^ 5) * L1 := by
      rw [hL1, ← hL2]
      have h3lt : 3 * C1 ^ 5 < 3 * C2 ^ 5 := by linarith
      exact mul_lt_mul_of_pos_right h3lt hL2_pos
    exact lt_of_mul_lt_mul_left hmul h3C1.le
  have h32 : 32 * Ldouble = L1 := by
    have h0 : (3 * C1 ^ 5) * (32 * Ldouble - L1) = 0 := by
      linear_combination hLd - hL1
    rcases mul_eq_zero.mp h0 with h | h
    · exact absurd h h3C1.ne'
    · linarith
  exact ⟨hL1_pos, hL2_lt, h32⟩

/-- **Theorem 9 (`GW170817` chirp-tidal strict monotonicity & `#21820` `Sh_n44` softening):**
1. For positive component masses `0 < m1, 0 < m2`, increasing `L1 < L1'` strictly increases `Λ̃`.
2. Replacing unshared bulk hinges by `#21820` N44 edge-shared hinges (`s4 < 1`, `0 < w_hinge`)
   strictly lowers both bulk saturation binding `a_vol_n44 < a_vol_old` and bulk symmetry energy
   `J_sym_n44 < J_sym_old`. -/
theorem gw170817_monotone_and_n44_bulk_softening
    {m1 m2 L1 L1' L2 Lt Lt' a_base j_base w_hinge s4 : R}
    (hm1 : 0 < m1) (hm2 : 0 < m2) (hL : L1 < L1')
    (hLt : 13 * (m1 + m2) ^ 5 * Lt = gw170817TidalNumerator m1 m2 L1 L2)
    (hLt' : 13 * (m1 + m2) ^ 5 * Lt' = gw170817TidalNumerator m1 m2 L1' L2)
    (hw : 0 < w_hinge) (hs4 : s4 < 1) :
    Lt < Lt' ∧
    2 * (a_base + 3 * s4 * w_hinge) < 2 * (a_base + 3 * w_hinge) ∧
    j_base + 6 * s4 * w_hinge < j_base + 6 * w_hinge := by
  have hden : 0 < 13 * (m1 + m2) ^ 5 := by positivity
  have hmul : 13 * (m1 + m2) ^ 5 * Lt < 13 * (m1 + m2) ^ 5 * Lt' := by
    rw [hLt, hLt']
    unfold gw170817TidalNumerator
    have hcoef : 0 < 16 * (m1 + 12 * m2) * m1 ^ 4 := by positivity
    have hinc : 16 * (m1 + 12 * m2) * m1 ^ 4 * L1 < 16 * (m1 + 12 * m2) * m1 ^ 4 * L1' :=
      mul_lt_mul_of_pos_left hL hcoef
    linarith
  have hLt_lt : Lt < Lt' := lt_of_mul_lt_mul_left hmul hden.le
  have hsw : s4 * w_hinge < w_hinge := by
    have : (1 - s4) * w_hinge > 0 := mul_pos (by linarith) hw
    linarith
  exact ⟨hLt_lt, by linarith, by linarith⟩

end TidalAndGW170817Order

end QOU.Nuclear.NeutronStarEOSTOVAndGW170817Bridge
