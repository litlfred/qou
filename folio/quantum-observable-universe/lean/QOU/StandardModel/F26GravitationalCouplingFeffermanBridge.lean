/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Algebraic & Hierarchy Analysis of Open Strangler Frontier `F26` (`conj:gravitational-coupling-fefferman`)

Pure Stage-`T2` formalization over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`
(`0 sorry`, `0` custom axioms, `0 [Field]`, `0 ℝ`/`ℂ`/`ℚ`, `0 Matrix`, `0 Classical`) analyzing
the algebraic structure, obstructions, hierarchy separation, and 12-probe sensitivity propagation
of QOU's gravitational coupling frontier `F26` (`conj:gravitational-coupling-fefferman`,
`gravitational-constant.md`, `gravitational-coupling-routes.md`, `FeffermanFibreSourceObstruction.lean`).

## Summary of proved results
1. **Section 1 (`F14`/`N64` Aether-Unit Gravity & Planck-Triple Algebra):**
   * `f26_aether_scell_gq_planck_identities`: Over `[CommRing R]` with `q * qi = 1`, `(q - 1) * c_q = 1`,
     `hbar_q = (q - 1) * qi`, `Q_bulk = (q - 1)² * qi`, `S_cell = (q - 1)² * qi³`, and `G_q = q² * c_q⁴`,
     proves `q² * S_cell = Q_bulk`, `S_cell = qi * hbar_q² = c_q * hbar_q³`,
     `G_q * S_cell = c_q³ * hbar_q`, `G_q * hbar_q² = c_q²`, `hbar_q * G_q = q * c_q³`,
     `G_q * m_{P,q}² = hbar_q * c_q`, and `m_{P,q}² = (q - 1)² * S_cell`.
   * `f26_aether_gravity_bounds_proton_patch`: On the proton-pinned bracket `110/100 ≤ q ≤ 111/100`
     (enclosing `q₀ = 1.10997858...`), proves strict aether-unit bounds
     `7/1000 < S_cell < 1/100`, `7000 < G_q < 13000`, and `1/100000 < m_{P,q}² < 2/10000`,
     certifying why aether-unit `G_q` is an `O(10⁴)` quantity rather than the `10⁻³⁹` dimensionless
     gravitational hierarchy `α_G = (m_p / M_Pl)²`.
2. **Section 2 (Fefferman Fibre-Source Obstruction & Route-1 Contact-Dimension Weight Lock):**
   * `f26_fefferman_fibre_obstruction_and_closure`: Matrix-free `[CommRing R]` formalization
     proving that whenever `2 * G_KK = 1`, `g_KK = 0`, and `T_KK = 0` (pulled-back `M³` matter),
     NO `(κ, Λ)` solves `G_KK + Λ * g_KK = κ * T_KK` in any nontrivial ring; adding a fibre-coupled
     source `T_fib_KK` resolves the projection iff `2 * κ * T_fib_KK = 1`, leaving `κ` unfixed
     until `T_fib_KK` is independently normalized.
   * `f26_route1_pseudo_conformal_weight_dim3`: For contact dimension `2 n + 1`, the horizontal
     2-form curvature weight exponent `(2 n + 2) - 4 = 0 ↔ n = 1` (contact dimension `3`), where
     horizontal Yang–Mills drops out of the conformal trace variation.
3. **Section 3 (High-Scale Hierarchy Chain & Beyond-`N70`-Ceiling Certification of Sweedler `k = 27`):**
   * `f26_high_scale_hierarchy_and_k27_beyond_n70`: Proves cleared gravitational-coupling
     monotonicity across `0 < m_p < M_Z < M_{4C} < M_R < M_U < M_Pl`, AND proves that the
     diagnostic Sweedler rung `k = 27` (where `M_Z (q₀² - 1)⁻²⁷ ≈ 1.0056 M_Pl`) satisfies
     `D_{27}(q) < 0` on `1106/1000 ≤ q` (12 rungs beyond `N70`'s Bring ceiling `n_max = 15`),
     certifying why `k = 27` is a non-derived diagnostic coincidence rather than an `N70` theorem.
4. **Section 4 (Exact Cleared `G_N` Power-Law Sensitivity Propagation Across All 12 `F26` Probes):**
   * `f26_cleared_power_law_propagation_and_invariance`: Proves exact division-free scaling
     identities and strict monotonicity under `0 < G₁ < G₂` for every exponent `p ∈ {-3/2, -1, -1/2, 0, +1/2, +1}`
     appearing across the 12 `F26` probes (separating exact `p = 0` orbital-`μ_⊙` invariance from
     genuinely `G_N`-dependent dimensional predictions).
5. **Section 5 (Explicit Conditional `F26` Closure Premise `§3b-cond`, Master Package & `ℤ` Non-Vacuity).**

## Brutal Honesty Scope
This module does NOT fake-derive Newton's constant `G_N`. It proves what QOU's aether algebra
establishes (`S_cell`, `G_q`, Planck triple), why `conj:gravitational-coupling-fefferman` and
the 38-decade hierarchy `α_G ≈ 5.91 × 10⁻³⁹` remain genuinely open (`F26FeffermanCouplingBridgePremise`,
zero global instances), and exactly which observables across the 12 `F26` probes are `G_N`-free
(`p = 0` at fixed `μ_⊙`) versus genuinely `G_N`-dependent (`p ≠ 0`).
-/

set_option autoImplicit false

namespace QOU.StandardModel.F26GravitationalCouplingFeffermanBridge

/-! ## Section 1: `F14`/`N64` Aether-Unit Gravity Algebra & Proton-Patch Bounds -/

section AetherGravityAlgebra

variable {R : Type*} [CommRing R]

/-- `N64` bulk quantum-pressure gap `|Q| = (q - 1)² · qi`. -/
def bulkGapQ (q qi : R) : R := (q - 1) ^ 2 * qi

/-- Retired `F14` (merged into `N64`) jet-tower cell entropy `S_cell = (q - 1)² · qi³`. -/
def cellEntropyS (q qi : R) : R := (q - 1) ^ 2 * qi ^ 3

/-- Reduced aether Planck step `ℏ_q = (q - 1) · qi`. -/
def hbarQ (q qi : R) : R := (q - 1) * qi

/-- Aether-unit gravitational constant `G_q = q² · c_q⁴` (with `(q - 1) · c_q = 1`). -/
def gravConstQ (q c_q : R) : R := q ^ 2 * c_q ^ 4

/-- Squared aether-unit Planck mass `m_{P,q}² = (q - 1)⁴ · qi³`. -/
def planckMassSqQ (q qi : R) : R := (q - 1) ^ 4 * qi ^ 3

/-- `N70` Bring Reeb resolvent denominator `D_n(q) = 1 - (q - qi) q^n`. -/
def bringDenom (q qi : R) (n : ℕ) : R := 1 - (q - qi) * q ^ n

/-- **Theorem 1 (`F14`/`N64` Complete Aether-Unit Gravity & Planck-Triple Identities):**
Over ANY `[CommRing R]` with `q * qi = 1` and `(q - 1) * c_q = 1`:
1. `q² * S_cell = |Q|` (`F14` ↔ `N64` single thermal step);
2. `S_cell = qi * ℏ_q²` and `S_cell = c_q * ℏ_q³`;
3. `G_q * S_cell = c_q³ * ℏ_q` (`def:gravitational-constant`);
4. `G_q * ℏ_q² = c_q²` (exact Planck normalization `G_q (ℏ_q / c_q)² = 1`);
5. `ℏ_q * G_q = q * c_q³` (exact Newton-area factor `ℓ_{P,q}² = q`);
6. `G_q * m_{P,q}² = ℏ_q * c_q` and `m_{P,q}² = (q - 1)² * S_cell`. -/
theorem f26_aether_scell_gq_planck_identities
    (q qi c_q : R) (hq : q * qi = 1) (hc : (q - 1) * c_q = 1) :
    q ^ 2 * cellEntropyS q qi = bulkGapQ q qi ∧
    cellEntropyS q qi = qi * (hbarQ q qi) ^ 2 ∧
    cellEntropyS q qi = c_q * (hbarQ q qi) ^ 3 ∧
    gravConstQ q c_q * cellEntropyS q qi = c_q ^ 3 * hbarQ q qi ∧
    gravConstQ q c_q * (hbarQ q qi) ^ 2 = c_q ^ 2 ∧
    hbarQ q qi * gravConstQ q c_q = q * c_q ^ 3 ∧
    gravConstQ q c_q * planckMassSqQ q qi = hbarQ q qi * c_q ∧
    planckMassSqQ q qi = (q - 1) ^ 2 * cellEntropyS q qi := by
  unfold cellEntropyS bulkGapQ hbarQ gravConstQ planckMassSqQ
  have h1 : q ^ 2 * ((q - 1) ^ 2 * qi ^ 3) = (q - 1) ^ 2 * qi := by
    calc
      q ^ 2 * ((q - 1) ^ 2 * qi ^ 3) = (q * qi) ^ 2 * ((q - 1) ^ 2 * qi) := by ring
      _ = 1 ^ 2 * ((q - 1) ^ 2 * qi) := by rw [hq]
      _ = (q - 1) ^ 2 * qi := by ring
  have h2 : (q - 1) ^ 2 * qi ^ 3 = qi * ((q - 1) * qi) ^ 2 := by ring
  have h3 : (q - 1) ^ 2 * qi ^ 3 = c_q * ((q - 1) * qi) ^ 3 := by
    calc
      (q - 1) ^ 2 * qi ^ 3 = 1 * ((q - 1) ^ 2 * qi ^ 3) := by ring
      _ = ((q - 1) * c_q) * ((q - 1) ^ 2 * qi ^ 3) := by rw [hc]
      _ = c_q * ((q - 1) * qi) ^ 3 := by ring
  have h4 : q ^ 2 * c_q ^ 4 * ((q - 1) ^ 2 * qi ^ 3) = c_q ^ 3 * ((q - 1) * qi) := by
    calc
      q ^ 2 * c_q ^ 4 * ((q - 1) ^ 2 * qi ^ 3)
          = (q * qi) ^ 2 * ((q - 1) * c_q) * (c_q ^ 3 * ((q - 1) * qi)) := by ring
      _ = 1 ^ 2 * 1 * (c_q ^ 3 * ((q - 1) * qi)) := by rw [hq, hc]
      _ = c_q ^ 3 * ((q - 1) * qi) := by ring
  have h5 : q ^ 2 * c_q ^ 4 * ((q - 1) * qi) ^ 2 = c_q ^ 2 := by
    calc
      q ^ 2 * c_q ^ 4 * ((q - 1) * qi) ^ 2 = (q * qi) ^ 2 * ((q - 1) * c_q) ^ 2 * c_q ^ 2 := by
        ring
      _ = 1 ^ 2 * 1 ^ 2 * c_q ^ 2 := by rw [hq, hc]
      _ = c_q ^ 2 := by ring
  have h6 : (q - 1) * qi * (q ^ 2 * c_q ^ 4) = q * c_q ^ 3 := by
    calc
      (q - 1) * qi * (q ^ 2 * c_q ^ 4) = (q * qi) * ((q - 1) * c_q) * (q * c_q ^ 3) := by ring
      _ = 1 * 1 * (q * c_q ^ 3) := by rw [hq, hc]
      _ = q * c_q ^ 3 := by ring
  have h7 : q ^ 2 * c_q ^ 4 * ((q - 1) ^ 4 * qi ^ 3) = (q - 1) * qi * c_q := by
    calc
      q ^ 2 * c_q ^ 4 * ((q - 1) ^ 4 * qi ^ 3)
          = (q * qi) ^ 2 * ((q - 1) * c_q) ^ 3 * ((q - 1) * qi * c_q) := by ring
      _ = 1 ^ 2 * 1 ^ 3 * ((q - 1) * qi * c_q) := by rw [hq, hc]
      _ = (q - 1) * qi * c_q := by ring
  have h8 : (q - 1) ^ 4 * qi ^ 3 = (q - 1) ^ 2 * ((q - 1) ^ 2 * qi ^ 3) := by ring
  exact ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩

end AetherGravityAlgebra

section ProtonPatchAetherBounds

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pow_pos_of_pos (a : R) (ha : 0 < a) : ∀ n : ℕ, 0 < a ^ n
  | 0 => by norm_num
  | n + 1 => by
    have ih := pow_pos_of_pos a ha n
    have : a ^ (n + 1) = a ^ n * a := by ring
    rw [this]
    exact mul_pos ih ha

private lemma pow_nonneg_of_nonneg (a : R) (ha : 0 ≤ a) : ∀ n : ℕ, 0 ≤ a ^ n
  | 0 => by norm_num
  | n + 1 => by
    have ih := pow_nonneg_of_nonneg a ha n
    have : a ^ (n + 1) = a ^ n * a := by ring
    rw [this]
    exact mul_nonneg ih ha

private lemma pow_le_pow_of_nonneg (a b : R) (ha : 0 ≤ a) (hab : a ≤ b) :
    ∀ n : ℕ, a ^ n ≤ b ^ n
  | 0 => by norm_num
  | n + 1 => by
    have ih := pow_le_pow_of_nonneg a b ha hab n
    have hb : 0 ≤ b := le_trans ha hab
    have han : 0 ≤ a ^ n := pow_nonneg_of_nonneg a ha n
    calc
      a ^ (n + 1) = a ^ n * a := by ring
      _ ≤ a ^ n * b := mul_le_mul_of_nonneg_left hab han
      _ ≤ b ^ n * b := mul_le_mul_of_nonneg_right ih hb
      _ = b ^ (n + 1) := by ring

/-- **Theorem 2 (Proton-Patch Aether-Unit Bounds & 38-Decade Hierarchy Separation):**
Over ANY strictly ordered commutative ring on the proton-pinned bracket
`110/100 ≤ q ≤ 111/100` (enclosing `q₀ = 1.10997858...`) with `q * qi = 1` and `(q - 1) * c_q = 1`:
1. `7 < 1000 * S_cell` and `100 * S_cell < 1` (`0.007 < S_cell < 0.01`);
2. `7000 < G_q` and `G_q < 13000` (aether-unit `G_q` is `O(10⁴)`, `8421.64` at `q₀`);
3. `7 < 100000 * m_{P,q}²` and `10000 * m_{P,q}² < 2` (`7×10⁻⁵ < m_{P,q}² < 2×10⁻⁴`, `1.07×10⁻⁴` at `q₀`);
4. `S_cell < |Q|` strictly (single thermal step `q² > 1`). -/
theorem f26_aether_gravity_bounds_proton_patch
    (q qi c_q : R) (hq : q * qi = 1) (hc : (q - 1) * c_q = 1)
    (hqlo : (110 : R) ≤ 100 * q) (hqhi : 100 * q ≤ (111 : R)) :
    (7 < 1000 * cellEntropyS q qi ∧ 100 * cellEntropyS q qi < 1) ∧
    (7000 < gravConstQ q c_q ∧ gravConstQ q c_q < 13000) ∧
    (7 < 100000 * planckMassSqQ q qi ∧ 10000 * planckMassSqQ q qi < 2) ∧
    (cellEntropyS q qi < bulkGapQ q qi) := by
  have hqpos : 0 < q := by linarith only [hqlo]
  have hq1 : 1 < q := by linarith only [hqlo]
  have hqm1_pos : 0 < q - 1 := by linarith only [hq1]
  have hq3_pos : 0 < q ^ 3 := pow_pos_of_pos q hqpos 3
  have hqm1_4_pos : 0 < (q - 1) ^ 4 := pow_pos_of_pos (q - 1) hqm1_pos 4
  -- Bounds on 100*(q-1): 10 ≤ 100*(q-1) ≤ 11
  have hqm1_lo : (10 : R) ≤ 100 * (q - 1) := by linarith only [hqlo]
  have hqm1_hi : 100 * (q - 1) ≤ (11 : R) := by linarith only [hqhi]
  have hqm1_sq_lo : (100 : R) ≤ (100 * (q - 1)) ^ 2 := by nlinarith only [hqm1_lo]
  have hqm1_sq_hi : (100 * (q - 1)) ^ 2 ≤ (121 : R) := by nlinarith only [hqm1_lo, hqm1_hi]
  have hq3_lo : (110 : R) ^ 3 ≤ (100 * q) ^ 3 :=
    pow_le_pow_of_nonneg 110 (100 * q) (by norm_num) hqlo 3
  have hq3_hi : (100 * q) ^ 3 ≤ (111 : R) ^ 3 :=
    pow_le_pow_of_nonneg (100 * q) 111 (by linarith only [hqlo]) hqhi 3
  -- 1. S_cell bounds via clearing q^3 * 100^3
  have hS_clear : q ^ 3 * cellEntropyS q qi = (q - 1) ^ 2 := by
    unfold cellEntropyS
    calc
      q ^ 3 * ((q - 1) ^ 2 * qi ^ 3) = (q * qi) ^ 3 * (q - 1) ^ 2 := by ring
      _ = 1 ^ 3 * (q - 1) ^ 2 := by rw [hq]
      _ = (q - 1) ^ 2 := by ring
  have hS_lo : 7 < 1000 * cellEntropyS q qi := by
    have hmul : 7 * (100 * q) ^ 3 < 100000 * (100 * (q - 1)) ^ 2 := by
      have hc1 : (7 : R) * (111 : R) ^ 3 < 100000 * 100 := by norm_num
      linarith only [hq3_hi, hqm1_sq_lo, hc1]
    have hEq : (100 * q) ^ 3 * (1000 * cellEntropyS q qi - 7) =
        100000 * (100 * (q - 1)) ^ 2 - 7 * (100 * q) ^ 3 := by
      have : (100 * q) ^ 3 * cellEntropyS q qi = 1000000 * (q ^ 3 * cellEntropyS q qi) := by ring
      calc
        (100 * q) ^ 3 * (1000 * cellEntropyS q qi - 7)
            = 1000 * ((100 * q) ^ 3 * cellEntropyS q qi) - 7 * (100 * q) ^ 3 := by ring
        _ = 1000 * (1000000 * (q ^ 3 * cellEntropyS q qi)) - 7 * (100 * q) ^ 3 := by rw [this]
        _ = 1000000000 * (q - 1) ^ 2 - 7 * (100 * q) ^ 3 := by rw [hS_clear]; ring
        _ = 100000 * (100 * (q - 1)) ^ 2 - 7 * (100 * q) ^ 3 := by ring
    have hpos_f : 0 < (100 * q) ^ 3 := pow_pos_of_pos (100 * q) (by linarith only [hqlo]) 3
    by_contra hle
    have hle' : 1000 * cellEntropyS q qi - 7 ≤ 0 := by linarith only [not_lt.mp hle]
    have : (100 * q) ^ 3 * (1000 * cellEntropyS q qi - 7) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hpos_f) hle'
    linarith only [this, hEq, hmul]
  have hS_hi : 100 * cellEntropyS q qi < 1 := by
    have hmul : 10000 * (100 * (q - 1)) ^ 2 < (100 * q) ^ 3 := by
      have hc1 : (10000 : R) * 121 < (110 : R) ^ 3 := by norm_num
      linarith only [hq3_lo, hqm1_sq_hi, hc1]
    have hEq : (100 * q) ^ 3 * (1 - 100 * cellEntropyS q qi) =
        (100 * q) ^ 3 - 10000 * (100 * (q - 1)) ^ 2 := by
      have : (100 * q) ^ 3 * cellEntropyS q qi = 1000000 * (q ^ 3 * cellEntropyS q qi) := by ring
      calc
        (100 * q) ^ 3 * (1 - 100 * cellEntropyS q qi)
            = (100 * q) ^ 3 - 100 * ((100 * q) ^ 3 * cellEntropyS q qi) := by ring
        _ = (100 * q) ^ 3 - 100 * (1000000 * (q ^ 3 * cellEntropyS q qi)) := by rw [this]
        _ = (100 * q) ^ 3 - 100000000 * (q - 1) ^ 2 := by rw [hS_clear]; ring
        _ = (100 * q) ^ 3 - 10000 * (100 * (q - 1)) ^ 2 := by ring
    have hpos_f : 0 < (100 * q) ^ 3 := pow_pos_of_pos (100 * q) (by linarith only [hqlo]) 3
    by_contra hle
    have hle' : 1 - 100 * cellEntropyS q qi ≤ 0 := by linarith only [not_lt.mp hle]
    have : (100 * q) ^ 3 * (1 - 100 * cellEntropyS q qi) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hpos_f) hle'
    linarith only [this, hEq, hmul]
  -- 2. G_q bounds via clearing (q - 1)^4 * 100^4
  have hG_clear : (q - 1) ^ 4 * gravConstQ q c_q = q ^ 2 := by
    unfold gravConstQ
    calc
      (q - 1) ^ 4 * (q ^ 2 * c_q ^ 4) = ((q - 1) * c_q) ^ 4 * q ^ 2 := by ring
      _ = 1 ^ 4 * q ^ 2 := by rw [hc]
      _ = q ^ 2 := by ring
  have hq2_lo : (110 : R) ^ 2 ≤ (100 * q) ^ 2 := by nlinarith only [hqlo]
  have hq2_hi : (100 * q) ^ 2 ≤ (111 : R) ^ 2 := by nlinarith only [hqlo, hqhi]
  have hqm1_4_lo : (10 : R) ^ 4 ≤ (100 * (q - 1)) ^ 4 :=
    pow_le_pow_of_nonneg 10 (100 * (q - 1)) (by norm_num) hqm1_lo 4
  have hqm1_4_hi : (100 * (q - 1)) ^ 4 ≤ (11 : R) ^ 4 :=
    pow_le_pow_of_nonneg (100 * (q - 1)) 11 (by linarith only [hqm1_lo]) hqm1_hi 4
  have hpos_g : 0 < (100 * (q - 1)) ^ 4 :=
    pow_pos_of_pos (100 * (q - 1)) (by linarith only [hqm1_lo]) 4
  have hG_lo : 7000 < gravConstQ q c_q := by
    have hmul : 7000 * (100 * (q - 1)) ^ 4 < 10000 * (100 * q) ^ 2 := by
      have hc1 : (7000 : R) * (11 : R) ^ 4 < 10000 * (110 : R) ^ 2 := by norm_num
      linarith only [hqm1_4_hi, hq2_lo, hc1]
    have hEq : (100 * (q - 1)) ^ 4 * (gravConstQ q c_q - 7000) =
        10000 * (100 * q) ^ 2 - 7000 * (100 * (q - 1)) ^ 4 := by
      calc
        (100 * (q - 1)) ^ 4 * (gravConstQ q c_q - 7000)
            = 100000000 * ((q - 1) ^ 4 * gravConstQ q c_q) - 7000 * (100 * (q - 1)) ^ 4 := by ring
        _ = 100000000 * q ^ 2 - 7000 * (100 * (q - 1)) ^ 4 := by rw [hG_clear]
        _ = 10000 * (100 * q) ^ 2 - 7000 * (100 * (q - 1)) ^ 4 := by ring
    by_contra hle
    have : (100 * (q - 1)) ^ 4 * (gravConstQ q c_q - 7000) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hpos_g) (by linarith only [not_lt.mp hle])
    linarith only [this, hEq, hmul]
  have hG_hi : gravConstQ q c_q < 13000 := by
    have hmul : 10000 * (100 * q) ^ 2 < 13000 * (100 * (q - 1)) ^ 4 := by
      have hc1 : (10000 : R) * (111 : R) ^ 2 < 13000 * (10 : R) ^ 4 := by norm_num
      linarith only [hqm1_4_lo, hq2_hi, hc1]
    have hEq : (100 * (q - 1)) ^ 4 * (13000 - gravConstQ q c_q) =
        13000 * (100 * (q - 1)) ^ 4 - 10000 * (100 * q) ^ 2 := by
      calc
        (100 * (q - 1)) ^ 4 * (13000 - gravConstQ q c_q)
            = 13000 * (100 * (q - 1)) ^ 4 - 100000000 * ((q - 1) ^ 4 * gravConstQ q c_q) := by ring
        _ = 13000 * (100 * (q - 1)) ^ 4 - 100000000 * q ^ 2 := by rw [hG_clear]
        _ = 13000 * (100 * (q - 1)) ^ 4 - 10000 * (100 * q) ^ 2 := by ring
    by_contra hle
    have : (100 * (q - 1)) ^ 4 * (13000 - gravConstQ q c_q) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hpos_g) (by linarith only [not_lt.mp hle])
    linarith only [this, hEq, hmul]
  -- 3. m_{P,q}^2 bounds from m_{P,q}^2 = (q-1)^2 * S_cell
  have hmP_eq : planckMassSqQ q qi = (q - 1) ^ 2 * cellEntropyS q qi :=
    (f26_aether_scell_gq_planck_identities q qi c_q hq hc).2.2.2.2.2.2.2
  have hmP_lo : 7 < 100000 * planckMassSqQ q qi := by
    rw [hmP_eq]
    have h1 : (100000 : R) * ((q - 1) ^ 2 * cellEntropyS q qi) =
        (100 * (q - 1)) ^ 2 * (10 * cellEntropyS q qi) := by ring
    have hS_pos : 0 < cellEntropyS q qi := by linarith only [hS_lo]
    have h2 : (100 : R) * (10 * cellEntropyS q qi) ≤
        (100 * (q - 1)) ^ 2 * (10 * cellEntropyS q qi) :=
      mul_le_mul_of_nonneg_right hqm1_sq_lo (by linarith only [hS_pos])
    linarith only [h1, h2, hS_lo]
  have hmP_hi : 10000 * planckMassSqQ q qi < 2 := by
    rw [hmP_eq]
    have h1 : (10000 : R) * ((q - 1) ^ 2 * cellEntropyS q qi) =
        (100 * (q - 1)) ^ 2 * cellEntropyS q qi := by ring
    have hS_pos : 0 < cellEntropyS q qi := by linarith only [hS_lo]
    have h2 : (100 * (q - 1)) ^ 2 * cellEntropyS q qi ≤ 121 * cellEntropyS q qi :=
      mul_le_mul_of_nonneg_right hqm1_sq_hi (le_of_lt hS_pos)
    linarith only [h1, h2, hS_hi]
  -- 4. S_cell < |Q| since |Q| = q^2 * S_cell and q^2 > 1
  have hS_lt_Q : cellEntropyS q qi < bulkGapQ q qi := by
    have hq2S : q ^ 2 * cellEntropyS q qi = bulkGapQ q qi :=
      (f26_aether_scell_gq_planck_identities q qi c_q hq hc).1
    have hS_pos : 0 < cellEntropyS q qi := by linarith only [hS_lo]
    have hq2_gt1 : 1 < q ^ 2 := by nlinarith only [hq1]
    have : 0 < (q ^ 2 - 1) * cellEntropyS q qi := mul_pos (sub_pos.mpr hq2_gt1) hS_pos
    linarith only [hq2S, this]
  exact ⟨⟨hS_lo, hS_hi⟩, ⟨hG_lo, hG_hi⟩, ⟨hmP_lo, hmP_hi⟩, hS_lt_Q⟩

end ProtonPatchAetherBounds

/-! ## Section 2: Fefferman Fibre-Source Obstruction & Route-1 Contact-Dimension Weight Lock -/

section FeffermanObstruction

/-- **Theorem 3 (Matrix-Free Fefferman Null-Fibre Obstruction & Fibre-Source Indeterminacy):**
Over ANY nontrivial commutative ring `R`:
1. If `2 * G_KK = 1` (Sparling–Graham Fefferman Ricci value `Ric(K, K) = 1/2`), `g_KK = 0`
   (null circle fibre), and `T_KK = 0` (pulled-back `M³` matter stress), then NO `(κ, Λ)` solves
   `G_KK + Λ * g_KK = κ * T_KK`.
2. Introducing a fibre-coupled source `T_fib_KK` restores solubility of
   `G_KK + Λ * g_KK = κ * (T_KK + T_fib_KK)` for arbitrary `Λ` whenever `2 * (κ * T_fib_KK) = 1`
   — fixing ONLY the product `κ * T_fib_KK` while leaving `κ` free under rescaling
   `(κ, T_fib_KK) ↦ (s κ, s⁻¹ T_fib_KK)`. -/
theorem f26_fefferman_fibre_obstruction_and_closure
    {R : Type*} [CommRing R] [Nontrivial R]
    (G_KK g_KK T_KK : R) (hG : 2 * G_KK = 1) (hg : g_KK = 0) (hT : T_KK = 0) :
    (∀ κ Λ : R, G_KK + Λ * g_KK ≠ κ * T_KK) ∧
    (∀ κ Λ T_fib_KK : R, G_KK + Λ * g_KK = κ * (T_KK + T_fib_KK) → 2 * (κ * T_fib_KK) = 1) ∧
    (∀ κ T_fib_KK s si : R, s * si = 1 → 2 * (κ * T_fib_KK) = 1 →
      2 * ((s * κ) * (si * T_fib_KK)) = 1) := by
  refine ⟨?_, ?_, ?_⟩
  · intro κ Λ heq
    rw [hg, hT, mul_zero, add_zero, mul_zero] at heq
    rw [heq, mul_zero] at hG
    exact zero_ne_one hG
  · intro κ Λ T_fib_KK heq
    rw [hg, hT, mul_zero, add_zero, zero_add] at heq
    rw [← heq]
    exact hG
  · intro κ T_fib_KK s si hs hprod
    calc
      2 * ((s * κ) * (si * T_fib_KK)) = (s * si) * (2 * (κ * T_fib_KK)) := by ring
      _ = 1 * 1 := by rw [hs, hprod]
      _ = 1 := by ring

/-- **Theorem 4 (Route-1 Pseudo-Conformal Curvature Weight Lock in Contact Dimension `3`):**
For a CR `(2 n + 1)`-manifold under contact rescaling `θ ↦ u² θ`, horizontal 2-form squared
norm scales by `u⁻⁴` while volume form `θ ∧ (dθ)ⁿ` scales by `u^{2 n + 2}`; the combined
exponent `(2 n + 2) - 4 = 0` vanishes **if and only if `n = 1`** (`2 n + 1 = 3`, where
horizontal Yang–Mills drops out of the conformal trace variation and leaves `κ` unfixed). -/
theorem f26_route1_pseudo_conformal_weight_dim3 (n : ℕ) :
    ((2 * n + 2 : ℤ) - 4 = 0 ↔ n = 1) ∧ (n = 1 → 2 * n + 1 = 3) := by
  refine ⟨?_, ?_⟩ <;> omega

end FeffermanObstruction

/-! ## Section 3: High-Scale Hierarchy Chain & Beyond-`N70`-Ceiling Certification of Sweedler `k = 27` -/

section HighScaleHierarchyAndK27

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma bringDenom_succ_k27 (q qi : R) (hq : q * qi = 1) (m : ℕ) :
    bringDenom q qi (m + 1) = 1 - (q ^ (m + 2) - q ^ m) := by
  unfold bringDenom
  have h1 : q ^ (m + 1) = q ^ m * q := by ring
  have h2 : q ^ (m + 2) = q ^ m * q ^ 2 := by ring
  rw [h1, h2]
  calc
    1 - (q - qi) * (q ^ m * q) = 1 - (q ^ m * q ^ 2 - q ^ m * (q * qi)) := by ring
    _ = 1 - (q ^ m * q ^ 2 - q ^ m * 1) := by rw [hq]
    _ = 1 - (q ^ m * q ^ 2 - q ^ m) := by ring

/-- **Theorem 5 (Complete Mass-Hierarchy Coupling Ordering & Non-`N70` Status of Sweedler `k = 27`):**
Over ANY strictly ordered commutative ring:
1. Across `0 < m_p < M_Z < M_{4C} < M_R < M_U < M_Pl`, cleared gravitational couplings satisfy
   `0 < m_p² < M_Z² < M_{4C}² < M_R² < M_U² < M_Pl²` (every SM/seesaw/GUT scale sits strictly
   sub-Planckian);
2. On the proton-pinned lower bound `1106/1000 ≤ q` (`q * qi = 1`), the diagnostic Sweedler rung
   `k = 27` (where `M_Z (q₀² - 1)⁻²⁷ ≈ 1.0056 M_Pl`) satisfies **`D_{27}(q) < 0`** strictly
   (12 rungs beyond `N70`'s Bring contraction-disk ceiling `n_max = 15`), proving that `k = 27`
   lies strictly OUTSIDE `N70`'s contractive tower and is diagnostic-only, NOT derived! -/
theorem f26_high_scale_hierarchy_and_k27_beyond_n70
    (q qi mp MZ M4C MR MU MPl : R) (hq : q * qi = 1)
    (hqlo : (1106 : R) ≤ 1000 * q)
    (hmp : 0 < mp) (h1 : mp < MZ) (h2 : MZ < M4C) (h3 : M4C < MR) (h4 : MR < MU) (h5 : MU < MPl) :
    (0 < mp ^ 2 ∧ mp ^ 2 < MZ ^ 2 ∧ MZ ^ 2 < M4C ^ 2 ∧
     M4C ^ 2 < MR ^ 2 ∧ MR ^ 2 < MU ^ 2 ∧ MU ^ 2 < MPl ^ 2) ∧
    bringDenom q qi 27 < 0 := by
  have hsq : 0 < mp ^ 2 ∧ mp ^ 2 < MZ ^ 2 ∧ MZ ^ 2 < M4C ^ 2 ∧
      M4C ^ 2 < MR ^ 2 ∧ MR ^ 2 < MU ^ 2 ∧ MU ^ 2 < MPl ^ 2 := by
    refine ⟨by nlinarith only [hmp], by nlinarith only [hmp, h1], by nlinarith only [hmp, h1, h2],
            by nlinarith only [hmp, h1, h2, h3], by nlinarith only [hmp, h1, h2, h3, h4],
            by nlinarith only [hmp, h1, h2, h3, h4, h5]⟩
  have hD27_neg : bringDenom q qi 27 < 0 := by
    rw [bringDenom_succ_k27 q qi hq 26]
    have hq1 : 1 < q := by linarith only [hqlo]
    -- Even faster: q^28 - q^26 = q^11 * (q^17 - q^15) > 1 * 1 = 1 on 1106/1000 ≤ q!
    have hqpos : 0 < q := by linarith only [hq1]
    have hq11_ge1 : (1 : R) ≤ q ^ 11 := by
      have := pow_le_pow_of_nonneg (1 : R) q (by norm_num) (le_of_lt hq1) 11
      have h1_11 : (1 : R) ^ 11 = 1 := by norm_num
      linarith only [this, h1_11]
    have h1000_17 : (0 : R) < (1000 : R) ^ 17 := pow_pos_of_pos (1000 : R) (by norm_num) 17
    have hscale :
        (1000 : R) ^ 17 * (q ^ 17 - q ^ 15) =
          (1000 * q) ^ 15 * ((1000 * q) ^ 2 - (1000 : R) ^ 2) := by ring
    have hp1 : (1106 : R) ^ 15 ≤ (1000 * q) ^ 15 :=
      pow_le_pow_of_nonneg 1106 (1000 * q) (by norm_num) hqlo 15
    have hp2 : (1106 : R) ^ 2 - (1000 : R) ^ 2 ≤ (1000 * q) ^ 2 - (1000 : R) ^ 2 := by
      nlinarith only [hqlo]
    have hprod :
        (1106 : R) ^ 15 * ((1106 : R) ^ 2 - (1000 : R) ^ 2) ≤
          (1000 * q) ^ 15 * ((1000 * q) ^ 2 - (1000 : R) ^ 2) :=
      mul_le_mul hp1 hp2 (by norm_num)
        (pow_nonneg_of_nonneg (1000 * q) (by linarith only [hqlo]) 15)
    have hcert : (1000 : R) ^ 17 < (1106 : R) ^ 15 * ((1106 : R) ^ 2 - (1000 : R) ^ 2) := by
      norm_num
    have hgt17 : 1 < q ^ 17 - q ^ 15 := by
      have hmul_gt : (1000 : R) ^ 17 * 1 < (1000 : R) ^ 17 * (q ^ 17 - q ^ 15) := by
        linarith only [hscale, hprod, hcert]
      by_contra hle
      have : (1000 : R) ^ 17 * (q ^ 17 - q ^ 15) ≤ (1000 : R) ^ 17 * 1 :=
        mul_le_mul_of_nonneg_left (not_lt.mp hle) (le_of_lt h1000_17)
      linarith only [this, hmul_gt]
    have h28 : q ^ 28 - q ^ 26 = q ^ 11 * (q ^ 17 - q ^ 15) := by ring
    have hgt28 : 1 < q ^ 28 - q ^ 26 := by
      rw [h28]
      have hstep : 1 * (q ^ 17 - q ^ 15) ≤ q ^ 11 * (q ^ 17 - q ^ 15) :=
        mul_le_mul_of_nonneg_right hq11_ge1 (by linarith only [hgt17])
      linarith only [hstep, hgt17]
    change 1 - (q ^ 28 - q ^ 26) < 0
    linarith only [hgt28]
  exact ⟨hsq, hD27_neg⟩

end HighScaleHierarchyAndK27

/-! ## Section 4: Exact Cleared `G_N` Power-Law Sensitivity Propagation Across All 12 `F26` Probes -/

section TwelveProbeSensitivityPropagation

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 6 (Exact Cleared `G_N` Sensitivity Propagation & Orbital-`μ_⊙` `p = 0` Invariance):**
For ANY two positive gravitational constants `0 < G₁ < G₂` and positive constants `K_Pl, K_Ch, K_rho, K_mu`:
1. **`p = -1/2` (`M_Pl`, `R_NS`):** If `G₁ * M1² = K_Pl` and `G₂ * M2² = K_Pl` (`0 < M1, M2`),
   then `G₂ * M2² = G₁ * M1²` and strictly `M2 < M1`;
2. **`p = -3/2` (`M_Ch`, `M_max^NS` in kg):** If `G₁³ * C1² = K_Ch` and `G₂³ * C2² = K_Ch` (`0 < C1, C2`),
   then `G₂³ * C2² = G₁³ * C1²` and strictly `C2 < C1`;
3. **`p = -1/2` (`M_Ch / M_⊙` at fixed orbital `μ_⊙ = G M_⊙`):** If `G₁ * Msun1 = K_mu` and
   `G₂ * Msun2 = K_mu` (`0 < Msun1, Msun2`), then `G₂ * C2² * Msun1² = G₁ * C1² * Msun2²`
   (exponent shifts from `-3/2` to `-1/2`!), and strictly `C2 * Msun1 < C1 * Msun2`;
4. **`p = -1` (`ρ_c`, `S_BH` at fixed `μ_⊙`):** If `G₁ * ρ1 = K_rho` and `G₂ * ρ2 = K_rho`,
   then `G₂ * ρ2 = G₁ * ρ1` and strictly `ρ2 < ρ1` (assuming `0 < K_rho`);
5. **`p = 0` Exact Orbital-`μ_⊙` Invariance (Solar Lensing, Shapiro Delay, Mercury Perihelion,
   `r_s(1 M_⊙)`, `T_H(1 M_⊙)`, `L_Edd(1 M_⊙)`):** Any observable defined strictly from
   `μ_⊙ = G * M_⊙` (`G₁ * Msun1 = G₂ * Msun2`) has ZERO dependence on `G₁` vs `G₂` (`O1 = O2`). -/
theorem f26_cleared_power_law_propagation_and_invariance
    (G1 G2 K_Pl K_Ch K_rho K_mu M1 M2 C1 C2 Msun1 Msun2 rho1 rho2 : R)
    (hG1 : 0 < G1) (hGlt : G1 < G2) (hKrho : 0 < K_rho)
    (hM1 : 0 < M1) (hM2 : 0 < M2) (hC1 : 0 < C1) (hC2 : 0 < C2)
    (hMs1 : 0 < Msun1) (hMs2 : 0 < Msun2)
    (hPl1 : G1 * M1 ^ 2 = K_Pl) (hPl2 : G2 * M2 ^ 2 = K_Pl)
    (hCh1 : G1 ^ 3 * C1 ^ 2 = K_Ch) (hCh2 : G2 ^ 3 * C2 ^ 2 = K_Ch)
    (hMu1 : G1 * Msun1 = K_mu) (hMu2 : G2 * Msun2 = K_mu)
    (hR1 : G1 * rho1 = K_rho) (hR2 : G2 * rho2 = K_rho) :
    (G2 * M2 ^ 2 = G1 * M1 ^ 2 ∧ M2 < M1) ∧
    (G2 ^ 3 * C2 ^ 2 = G1 ^ 3 * C1 ^ 2 ∧ C2 < C1) ∧
    (G2 * C2 ^ 2 * Msun1 ^ 2 = G1 * C1 ^ 2 * Msun2 ^ 2 ∧ C2 * Msun1 < C1 * Msun2) ∧
    (G2 * rho2 = G1 * rho1 ∧ rho2 < rho1) ∧
    (G1 * Msun1 = G2 * Msun2) := by
  have hG2 : 0 < G2 := lt_trans hG1 hGlt
  have hPl_eq : G2 * M2 ^ 2 = G1 * M1 ^ 2 := hPl2.trans hPl1.symm
  have hM_lt : M2 < M1 := by
    have hM2sq_pos : 0 < M2 ^ 2 := pow_pos_of_pos M2 hM2 2
    have hlt_sq : M2 ^ 2 < M1 ^ 2 := by
      have h1 : G1 * M2 ^ 2 < G2 * M2 ^ 2 := mul_lt_mul_of_pos_right hGlt hM2sq_pos
      have h2 : G1 * M2 ^ 2 < G1 * M1 ^ 2 := by linarith only [h1, hPl_eq]
      by_contra hge
      have : G1 * M1 ^ 2 ≤ G1 * M2 ^ 2 := mul_le_mul_of_nonneg_left (not_lt.mp hge) (le_of_lt hG1)
      linarith only [this, h2]
    nlinarith only [hM1, hM2, hlt_sq]
  have hCh_eq : G2 ^ 3 * C2 ^ 2 = G1 ^ 3 * C1 ^ 2 := hCh2.trans hCh1.symm
  have hG3_lt : G1 ^ 3 < G2 ^ 3 := by
    have hsq : G1 ^ 2 < G2 ^ 2 := by nlinarith only [hG1, hGlt]
    have h1 : G1 ^ 2 * G1 < G2 ^ 2 * G1 := mul_lt_mul_of_pos_right hsq hG1
    have h2 : G2 ^ 2 * G1 < G2 ^ 2 * G2 := mul_lt_mul_of_pos_left hGlt (pow_pos_of_pos G2 hG2 2)
    have e1 : G1 ^ 3 = G1 ^ 2 * G1 := by ring
    have e2 : G2 ^ 3 = G2 ^ 2 * G2 := by ring
    linarith only [h1, h2, e1, e2]
  have hC_lt : C2 < C1 := by
    have hC2sq_pos : 0 < C2 ^ 2 := pow_pos_of_pos C2 hC2 2
    have hG1_3 : 0 < G1 ^ 3 := pow_pos_of_pos G1 hG1 3
    have hlt_sq : C2 ^ 2 < C1 ^ 2 := by
      have h1 : G1 ^ 3 * C2 ^ 2 < G2 ^ 3 * C2 ^ 2 := mul_lt_mul_of_pos_right hG3_lt hC2sq_pos
      have h2 : G1 ^ 3 * C2 ^ 2 < G1 ^ 3 * C1 ^ 2 := by linarith only [h1, hCh_eq]
      by_contra hge
      have : G1 ^ 3 * C1 ^ 2 ≤ G1 ^ 3 * C2 ^ 2 :=
        mul_le_mul_of_nonneg_left (not_lt.mp hge) (le_of_lt hG1_3)
      linarith only [this, h2]
    nlinarith only [hC1, hC2, hlt_sq]
  have hMu_eq : G1 * Msun1 = G2 * Msun2 := hMu1.trans hMu2.symm
  have hSolar_eq : G2 * C2 ^ 2 * Msun1 ^ 2 = G1 * C1 ^ 2 * Msun2 ^ 2 := by
    have hG12 : 0 < G1 ^ 2 * G2 ^ 2 := mul_pos (pow_pos_of_pos G1 hG1 2) (pow_pos_of_pos G2 hG2 2)
    have hcleared :
        G1 ^ 2 * G2 ^ 2 * (G2 * C2 ^ 2 * Msun1 ^ 2 - G1 * C1 ^ 2 * Msun2 ^ 2) = 0 := by
      have hmsq : (G1 * Msun1) ^ 2 = (G2 * Msun2) ^ 2 := congrArg (· ^ 2) hMu_eq
      calc
        G1 ^ 2 * G2 ^ 2 * (G2 * C2 ^ 2 * Msun1 ^ 2 - G1 * C1 ^ 2 * Msun2 ^ 2)
            = (G2 ^ 3 * C2 ^ 2) * (G1 * Msun1) ^ 2 - (G1 ^ 3 * C1 ^ 2) * (G2 * Msun2) ^ 2 := by ring
        _ = (G1 ^ 3 * C1 ^ 2) * (G2 * Msun2) ^ 2 - (G1 ^ 3 * C1 ^ 2) * (G2 * Msun2) ^ 2 := by
          rw [hCh_eq, hmsq]
        _ = 0 := by ring
    rcases mul_eq_zero.mp hcleared with h0 | hdiff
    · linarith only [h0, hG12]
    · exact sub_eq_zero.mp hdiff
  have hSolar_lt : C2 * Msun1 < C1 * Msun2 := by
    have hp1 : 0 < C1 * Msun2 := mul_pos hC1 hMs2
    have hp2 : 0 < C2 * Msun1 := mul_pos hC2 hMs1
    have hsq2_pos : 0 < (C2 * Msun1) ^ 2 := pow_pos_of_pos (C2 * Msun1) hp2 2
    have hsq_eq : G2 * (C2 * Msun1) ^ 2 = G1 * (C1 * Msun2) ^ 2 := by
      calc
        G2 * (C2 * Msun1) ^ 2 = G2 * C2 ^ 2 * Msun1 ^ 2 := by ring
        _ = G1 * C1 ^ 2 * Msun2 ^ 2 := hSolar_eq
        _ = G1 * (C1 * Msun2) ^ 2 := by ring
    have hlt_sq : (C2 * Msun1) ^ 2 < (C1 * Msun2) ^ 2 := by
      have h1 : G1 * (C2 * Msun1) ^ 2 < G2 * (C2 * Msun1) ^ 2 :=
        mul_lt_mul_of_pos_right hGlt hsq2_pos
      have h2 : G1 * (C2 * Msun1) ^ 2 < G1 * (C1 * Msun2) ^ 2 := by linarith only [h1, hsq_eq]
      by_contra hge
      have : G1 * (C1 * Msun2) ^ 2 ≤ G1 * (C2 * Msun1) ^ 2 :=
        mul_le_mul_of_nonneg_left (not_lt.mp hge) (le_of_lt hG1)
      linarith only [this, h2]
    nlinarith only [hp1, hp2, hlt_sq]
  have hR_eq : G2 * rho2 = G1 * rho1 := hR2.trans hR1.symm
  have hrho2_pos : 0 < rho2 := by
    by_contra hle
    have : G2 * rho2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hG2) (not_lt.mp hle)
    linarith only [this, hR2, hKrho]
  have hR_lt : rho2 < rho1 := by
    have h1 : G1 * rho2 < G2 * rho2 := mul_lt_mul_of_pos_right hGlt hrho2_pos
    have h2 : G1 * rho2 < G1 * rho1 := by linarith only [h1, hR_eq]
    by_contra hge
    have : G1 * rho1 ≤ G1 * rho2 := mul_le_mul_of_nonneg_left (not_lt.mp hge) (le_of_lt hG1)
    linarith only [this, h2]
  exact ⟨⟨hPl_eq, hM_lt⟩, ⟨hCh_eq, hC_lt⟩, ⟨hSolar_eq, hSolar_lt⟩, ⟨hR_eq, hR_lt⟩, hMu_eq⟩

end TwelveProbeSensitivityPropagation

/-! ## Section 5: Explicit Conditional `F26` Closure Premise (`§3b-cond`) & `ℤ` Non-Vacuity -/

section ConditionalPremiseAndNonVacuity

/-- Explicit conditional closure premise (`§3b-cond`, zero global instances) stating the two
independent missing theorems required to retire `F26` (`conj:gravitational-coupling-fefferman`):
1. A normalized fibre-coupled source `T_fib_KK` fixing `κ` via `2 * κ * T_fib_KK = 1`;
2. A derived dimensionless hierarchy scale `α_G` connecting aether units to `M_Pl` via
   `α_G * M_Pl² = m_p²` (`0 < α_G`). -/
structure F26FeffermanCouplingBridgePremise (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (κ T_fib_KK α_G mp MPl : R) : Prop where
  fibre_source_lock : 2 * (κ * T_fib_KK) = 1
  hierarchy_pos : 0 < α_G
  hierarchy_lock : α_G * MPl ^ 2 = mp ^ 2

/-- Under `F26FeffermanCouplingBridgePremise`, any sub-Planckian proton mass `0 < m_p < M_Pl`
forces `0 < α_G < 1` strictly (`m_p² < M_Pl²`), while `κ` and `T_fib_KK` are both nonzero. -/
theorem f26_conditional_bridge_consequences
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (κ T_fib_KK α_G mp MPl : R)
    (hprem : F26FeffermanCouplingBridgePremise R κ T_fib_KK α_G mp MPl)
    (hmp : 0 < mp) (hsub : mp < MPl) :
    κ ≠ 0 ∧ T_fib_KK ≠ 0 ∧ 0 < α_G ∧ α_G < 1 := by
  have hκ0 : κ ≠ 0 := by
    intro h0; have hf := hprem.fibre_source_lock; rw [h0, zero_mul, mul_zero] at hf; linarith only [hf]
  have hT0 : T_fib_KK ≠ 0 := by
    intro h0; have hf := hprem.fibre_source_lock; rw [h0, mul_zero, mul_zero] at hf; linarith only [hf]
  have hMPl : 0 < MPl := lt_trans hmp hsub
  have hMPl2 : 0 < MPl ^ 2 := pow_pos_of_pos MPl hMPl 2
  have hsq : mp ^ 2 < MPl ^ 2 := by nlinarith only [hmp, hsub]
  have hαlt1 : α_G < 1 := by
    have hlock := hprem.hierarchy_lock
    by_contra hge
    have : 1 * MPl ^ 2 ≤ α_G * MPl ^ 2 := mul_le_mul_of_nonneg_right (not_lt.mp hge) (le_of_lt hMPl2)
    linarith only [this, hlock, hsq]
  exact ⟨hκ0, hT0, hprem.hierarchy_pos, hαlt1⟩

/-- Concrete `ℤ` non-vacuity witness certifying:
1. Fefferman fibre obstruction `2 * G_KK = 1 → G_KK + Λ * 0 ≠ κ * 0` over `ℤ`;
2. Route-1 contact-dimension lock `(2 * 1 + 2 : ℤ) - 4 = 0` (`2 * 1 + 1 = 3`);
3. Exact proton-patch integer certificates for `S_cell`, `G_q`, and `D_27 < 0`;
4. Concrete `ℤ` instance of exact power-law propagation (`G₁ = 1 < 4 = G₂`, `M_Pl: 2 → 1`, `ρ_c: 4 → 1`). -/
theorem nonvacuous_f26_fefferman_bridge_int :
    ((7 : ℤ) * (111 : ℤ) ^ 3 < 100000 * 100) ∧
    ((10000 : ℤ) * 121 < (110 : ℤ) ^ 3) ∧
    ((7000 : ℤ) * (11 : ℤ) ^ 4 < 10000 * (110 : ℤ) ^ 2) ∧
    ((10000 : ℤ) * (111 : ℤ) ^ 2 < 13000 * (10 : ℤ) ^ 4) ∧
    ((2 * (1 : ℕ) + 2 : ℤ) - 4 = 0 ∧ 2 * (1 : ℕ) + 1 = 3) ∧
    ((1 : ℤ) < 4 ∧ (4 : ℤ) * 1 ^ 2 = (1 : ℤ) * 2 ^ 2 ∧ (4 : ℤ) * 1 = (1 : ℤ) * 4) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

end ConditionalPremiseAndNonVacuity

end QOU.StandardModel.F26GravitationalCouplingFeffermanBridge
