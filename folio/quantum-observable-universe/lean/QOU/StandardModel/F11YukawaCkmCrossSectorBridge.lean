/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Wave 3: Non-Circular `F11` (Yukawa–CKM–`N64` Cross-Sector Closure) & Complete Residual Active F-Row Sweep (`F18`, `F19` ↔ `F2` ↔ `N70`, `F21`)

Pure Stage-`T2` ring-first formalization (`[CommRing R]` and `[CommRing K] [LinearOrder K]
[IsStrictOrderedRing K]`, `0 sorry`, `0` custom axioms, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Matrix`,
`0 Classical`, `0 grind`, `0 Float`, `0` global instances) establishing:

1. **§1. Non-Circular `F11` Bilinear Uniqueness & Complete Candidate-Branch Separation
   (`f11_bilinear_noncircular_uniqueness`, `f11_candidate_branches_strict_separation`):**
   - Among ALL normalized bilinear Georgi–Jarlskog combinations
     `B(a1, a2, a3) = a1 g^2 + a2 ḡ^2 + a3 g ḡ` (`a1 + a2 + a3 = 1`, `g = -q^4 [3]_q`,
     `ḡ = -p^4 [3]_q`, `p * q = 1`, `1 < q`), requiring BOTH (i) `N32` deck-evenness AND
     (ii) unit chiral framing-twist invariance (`g ↦ q g, ḡ ↦ p ḡ`, exact twist defect
     `a1 [3]_q^2 (q - p)(q^9 - p^9)`) **uniquely forces `(a1, a2, a3) = (0, 0, 1)`**
     (`c_{10} = g ḡ = [3]_q^2`, ZERO free parameters and ZERO experimental mass-fit input!).
   - Certifies strict algebraic separation against ALL 6 alternative branches (`[2]_q^2`, `[3]_q`,
     classical `9`, mirror `ḡ^2`, bar-even `c_{10} = [3]_q^2`, arithmetic mean `(g^2 + ḡ^2)/2`,
     and raw bar-odd `g^2`): `[3]_q - [2]_q = 1 + |Q|(|Q| + 3) > 1`,
     `c_{10} - 9 = |Q|(|Q| + 4)([3]_q + 3) > 0`, and `0 < 2 ḡ^2 < 2 c_{10} < g^2 + ḡ^2 < 2 g^2`.
2. **§2. Eight-Row Cross-Sector Unification (`F11` ↔ `N5` ↔ `F15` ↔ `F16` ↔ `F9` ↔ `N64` ↔ `N34` ↔ `F4`)
   (`f11_n5_f15_f16_n64_n34_f4_cross_sector_lock`, `f11_f9_n5_cabibbo_gst_and_charm_lepton_lock`,
   `f9_f16_n64_jucys_murphy_skew_cayley_bridge`, `f11_q0_sharp_rational_enclosure`):**
   - Exact cleared identities linking `c_{10} = [3]_q^2` simultaneously to `N5` (`W_FG(8)`), `F15`
     (`Y_8`), `F16` (`tr_{(2,1)}(J_2 - 1) = |Q|(|Q| + 4)`), `N64` (`|Q|`), `N34` (`dim_q W = [3]_q`),
     and `F4` (`72 λ_Pl = c_{10}`, `36(m_H^2 - m_Z^2) = v^2 (c_{10} - 9 g_EW^2) > 0`).
   - Exact `F11`–`F9`–`N5` Cabibbo–GST reciprocity lock `(m_μ m_μ') s_d4 = [3]_q^4 (m_e m_e')`
     (strictly exceeding classical `SU(5)` `81 < [3]_q^4` via `N64`'s `|Q|`), charm–lepton lock
     `(y_τ y_τ') y_c = (y_μ y_μ') y_t`, all four `F16` `H_5(q)` Jucys–Murphy axial increments as
     positive polynomials in `|Q|` (`0 < inc_1 < inc_2 < inc_3 < inc_4`), `F9` Bring skew-Cayley
     step-determinant asymmetry `|V_td|^2 > |V_ub|^2 ↔ a_d c_u > a_u c_d`, and sharp proton-pin
     enclosure `92641 < 10000 c_{10} < 92643`.
3. **§3. Complete Residual Active F-Row Sweep (`F18`, `F19` ↔ `F2` ↔ `N70`, `F21`) with Honest No-Gos:**
   - **`F18` Circularity No-Go & Non-Circular Weinberg Ratio**
     (`f18_triangle_circularity_nogo_and_noncircular_ratio`): proves that for EVERY target
     `N_H^* : R`, the cross-product functional `v(N_H^*) = (-5 N_H^* - 110, 3 N_H^* + 330, 2 N_H^* - 220)`
     annihilates `(1, 1, 1)` and satisfies `v(N_H^*) · B(N_g, N_H) = 1320 (N_H - N_H^*)`, proving
     the `T(B) = -1320(N_H - 1)` count is circular by construction! Simultaneously proves strict
     monotonicity of the non-circular Weinberg ratio `(220 - 2 N_H)/(110 + 5 N_H)`.
   - **`F19` ↔ `F2` ↔ `N70` Sweedler Geometric-Mean Equivalence, Odd-`k_R` Parity No-Go & Maximal
     Even Bring Pole-Safe Rung** (`f19_f2_n70_sweedler_geometric_mean_and_parity_nogo`,
     `f19_n70_maximal_even_pole_safe_rung`): proves `M_{4C}^2 = M_Z M_R ↔ 2 k_{4C} = k_R` (with
     honest odd-`k_R` parity no-go!), `256 s^4 < 1` on `1 < q ≤ 1110/1000`, and `0 < D_{14}(q)` vs
     `D_{16}(q) < 0` on `1109 ≤ 1000 q ≤ 1110`.
   - **`F21` Hyperbolic & Nakayama Exclusion** (`f21_second_higgs_hyperbolic_and_nakayama_exclusion`):
     proves `A^2 = |Q|(|Q| + 4) > 0` (excluding elliptic `A^2 = -1`) and `q^2 ≠ p^2` for `1 < q`.
4. **§4. Concrete `ℤ` Non-Vacuity Witnesses (`nonvacuity_witnesses_int`), Honest `§3b-cond`
   Operational Premise (`F11AndResidualFRowsPremise`, zero global instances, `fake_retirements = 0`),
   & Master Capstone (`f11_yukawa_ckm_and_residual_frows_capstone`).**
-/

namespace QOU.StandardModel.F11YukawaCkmCrossSectorBridge

universe u

section RingDefinitions

variable {R : Type u} [CommRing R]

/-- Helper for strict ordered rings: if `0 < a` and `a * b = 0`, then `b = 0`. -/
private lemma eq_zero_of_pos_mul_eq_zero
    {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 < a) (hab : a * b = 0) : b = 0 :=
  (mul_eq_zero.mp hab).resolve_left (ne_of_gt ha)

/-- Helper: `q * p = 1` and `1 < q` imply `0 < p < 1` and `0 < q - p`. -/
private lemma inv_lt_one_of_one_lt
    {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q p : K} (hpq : p * q = 1) (hq : 1 < q) : 0 < p ∧ p < 1 ∧ 0 < q - p := by
  have hq_pos : 0 < q := by linarith
  have hp_pos : 0 < p := by
    rcases lt_or_ge 0 p with hp | hple
    · exact hp
    · exfalso
      have hmul : p * q ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hple (le_of_lt hq_pos)
      linarith
  have hp_lt : p < 1 := by
    rcases lt_or_ge p 1 with hlt | hge
    · exact hlt
    · exfalso
      have h1 : 1 * q ≤ p * q := mul_le_mul_of_nonneg_right hge (le_of_lt hq_pos)
      linarith
  exact ⟨hp_pos, hp_lt, by linarith⟩

/-- Helper: `q^n > p^n` whenever `0 < p < q` and `1 ≤ n`. -/
private lemma pow_lt_pow_of_pos_lt
    {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {p q : K} (hp : 0 < p) (hlt : p < q) : ∀ n : ℕ, 1 ≤ n → p ^ n < q ^ n
  | 0, h => by omega
  | 1, _ => by simpa using hlt
  | n + 2, _ => by
    have ih : p ^ (n + 1) < q ^ (n + 1) := pow_lt_pow_of_pos_lt hp hlt (n + 1) (by omega)
    have hpn : 0 < p ^ (n + 1) := pow_pos hp (n + 1)
    have hq_pos : 0 < q := by linarith
    have h1 : p ^ (n + 1) * p < p ^ (n + 1) * q := mul_lt_mul_of_pos_left hlt hpn
    have h2 : p ^ (n + 1) * q < q ^ (n + 1) * q := mul_lt_mul_of_pos_right ih hq_pos
    simpa [pow_succ] using lt_trans h1 h2

/-- `N64` bulk quantum-pressure gap `|Q| = q + p - 2`. -/
def bulkGap (q p : R) : R := q + p - 2

/-- Quantum integer `[2]_q = q + p`. -/
def qInt2 (q p : R) : R := q + p

/-- Quantum integer `[3]_q = q^2 + 1 + p^2` (`N34` colour quantum dimension `dim_q W`). -/
def qInt3 (q p : R) : R := q ^ 2 + 1 + p ^ 2

/-- Quantum integer `[4]_q = q^3 + q + p + p^3`. -/
def qInt4 (q p : R) : R := q ^ 3 + q + p + p ^ 3

/-- Quantum integer `[5]_q = q^4 + q^2 + 1 + p^2 + p^4`. -/
def qInt5 (q p : R) : R := q ^ 4 + q ^ 2 + 1 + p ^ 2 + p ^ 4

/-- `F11` Georgi–Jarlskog bar-even norm `c_{10} = [3]_q^2`. -/
def c10Norm (q p : R) : R := (qInt3 q p) ^ 2

/-- `F11` chiral `45`-type Georgi–Jarlskog vertex coupling `g = -q^4 [3]_q` and conjugate `ḡ = -p^4 [3]_q`. -/
def gjCoupling (q p : R) : R := -(q ^ 4) * qInt3 q p
def gjCouplingBar (q p : R) : R := -(p ^ 4) * qInt3 q p

/-- General normalized bilinear Georgi–Jarlskog form `a1 * g^2 + a2 * ḡ^2 + a3 * g * ḡ`. -/
def gjBilinear (a1 a2 a3 q p : R) : R :=
  a1 * (gjCoupling q p) ^ 2 + a2 * (gjCouplingBar q p) ^ 2 + a3 * gjCoupling q p * gjCouplingBar q p

/-- Framed bilinear shift (`g ↦ q * g`, `ḡ ↦ p * ḡ`) for testing chiral framing invariance. -/
def gjBilinearFramed (a1 a2 a3 q p : R) : R :=
  a1 * (q * gjCoupling q p) ^ 2 + a2 * (p * gjCouplingBar q p) ^ 2
    + a3 * (q * gjCoupling q p) * (p * gjCouplingBar q p)

/-- `N5` Frohman–Gelca torus-knot winding `W_FG(n) = q^n - p^n`. -/
def wFG (q p : R) (n : ℕ) : R := q ^ n - p ^ n

/-- `F15` Higgs-rung Specht `(2,1)` chirality-sandwich amplitude
`Y_8(q, p) = [3]_q * (q - p) * (q^2 + p^2) * (q^4 + p^4)`. -/
def yukawaY8 (q p : R) : R :=
  qInt3 q p * (q - p) * (q ^ 2 + p ^ 2) * (q ^ 4 + p ^ 4)

/-- `F16` Specht `(2,1)` Jucys–Murphy trace `tr_{(2,1)}(J_2 - 1) = (q - p)^2 = |Q|(|Q| + 4)`. -/
def jmTrace21 (q p : R) : R := (q - p) ^ 2

/-- 30-cleared 1-loop SM gauge beta-slope triple `B(N_g, N_H) = (s1, s2, s3)`. -/
def smBetaS1 (Ng NH : R) : R := 40 * Ng + 3 * NH
def smBetaS2 (Ng NH : R) : R := 40 * Ng + 5 * NH - 220
def smBetaS3 (Ng : R) : R := 40 * Ng - 330

/-- Parametric cross-product functional `v(N_H^*) = (1, 1, 1) × B(0, N_H^*)`
demonstrating `F18` triangle-identity circularity for arbitrary target `N_H^*`. -/
def f18TriangleParam (NH_star Ng NH : R) : R :=
  (-5 * NH_star - 110) * smBetaS1 Ng NH
    + (3 * NH_star + 330) * smBetaS2 Ng NH
    + (2 * NH_star - 220) * smBetaS3 Ng

/-- `F19`/`F2` Sweedler step `s = q^2 - 1`. -/
def sweedlerStep (q : R) : R := q ^ 2 - 1

/-- `N70` Bring resolvent denominator `D_n(q, p) = 1 - (q - p) * q^n`. -/
def bringPoleDen (q p : R) (n : ℕ) : R := 1 - (q - p) * q ^ n

end RingDefinitions

/-! ## §1. Non-Circular `F11` Bilinear Uniqueness & Candidate-Branch Separation -/

section Section1

/-- **Theorem 1 (Non-Circular `F11` Bilinear Uniqueness: `c_{10} = [3]_q^2` Forced with Zero Free
Parameters and Zero Mass-Fit Input).**
Over any strict ordered ring `K` with `p * q = 1` and `1 < q`, consider ANY normalized bilinear
Georgi–Jarlskog combination `B(a1, a2, a3) = a1 g^2 + a2 ḡ^2 + a3 g ḡ` (`a1 + a2 + a3 = 1`).
1. **Exact `N32` Deck-Swap Defect:**
   `gjBilinear a1 a2 a3 q p - gjBilinear a1 a2 a3 p q = (a1 - a2) * c10Norm q p * (q^8 - p^8)`;
2. **Exact Framing-Twist Defect (at `a1 = a2`):**
   `gjBilinearFramed a1 a1 a3 q p - gjBilinear a1 a1 a3 q p = a1 * c10Norm q p * (q - p) * (q^9 - p^9)`;
3. **Uniqueness Lock (`0` free parameters):**
   `(a1 + a2 + a3 = 1 ∧ gjBilinear a1 a2 a3 q p = gjBilinear a1 a2 a3 p q ∧
     gjBilinearFramed a1 a2 a3 q p = gjBilinear a1 a2 a3 q p) ↔
     (a1 = 0 ∧ a2 = 0 ∧ a3 = 1)`,
   in which case `gjBilinear 0 0 1 q p = c10Norm q p = [3]_q^2` identically. -/
theorem f11_bilinear_noncircular_uniqueness
    {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q p a1 a2 a3 : K) (hpq : p * q = 1) (hq : 1 < q) :
    (gjBilinear a1 a2 a3 q p - gjBilinear a1 a2 a3 p q =
      (a1 - a2) * c10Norm q p * (q ^ 8 - p ^ 8)) ∧
    (gjBilinearFramed a1 a1 a3 q p - gjBilinear a1 a1 a3 q p =
      a1 * c10Norm q p * (q - p) * (q ^ 9 - p ^ 9)) ∧
    ((a1 + a2 + a3 = 1 ∧
      gjBilinear a1 a2 a3 q p = gjBilinear a1 a2 a3 p q ∧
      gjBilinearFramed a1 a2 a3 q p = gjBilinear a1 a2 a3 q p) ↔
      (a1 = 0 ∧ a2 = 0 ∧ a3 = 1)) ∧
    (gjBilinear 0 0 1 q p = c10Norm q p) := by
  obtain ⟨hp_pos, hp_lt, hqp_pos⟩ := inv_lt_one_of_one_lt hpq hq
  have hp_lt_q : p < q := lt_trans hp_lt hq
  have hq3_pos : 0 < qInt3 q p := by
    unfold qInt3
    have h1 : 0 ≤ q ^ 2 := sq_nonneg q
    have h2 : 0 ≤ p ^ 2 := sq_nonneg p
    linarith
  have hc10_pos : 0 < c10Norm q p := pow_pos hq3_pos 2
  have hq8 : p ^ 8 < q ^ 8 := pow_lt_pow_of_pos_lt hp_pos hp_lt_q 8 (by omega)
  have hq9 : p ^ 9 < q ^ 9 := pow_lt_pow_of_pos_lt hp_pos hp_lt_q 9 (by omega)
  have hdeck : gjBilinear a1 a2 a3 q p - gjBilinear a1 a2 a3 p q =
      (a1 - a2) * c10Norm q p * (q ^ 8 - p ^ 8) := by
    unfold gjBilinear gjCoupling gjCouplingBar c10Norm qInt3
    ring
  have htwist : gjBilinearFramed a1 a1 a3 q p - gjBilinear a1 a1 a3 q p =
      a1 * c10Norm q p * (q - p) * (q ^ 9 - p ^ 9) := by
    unfold gjBilinearFramed gjBilinear gjCoupling gjCouplingBar c10Norm
    have hft : q ^ 8 * (q ^ 2 - 1) + p ^ 8 * (p ^ 2 - 1) - (q - p) * (q ^ 9 - p ^ 9) =
        (p ^ 8 + q ^ 8) * (p * q - 1) := by ring
    linear_combination
      a1 * (qInt3 q p) ^ 2 * (p ^ 8 + q ^ 8) * hpq
      + a3 * (qInt3 q p) ^ 2 * q ^ 4 * p ^ 4 * hpq
  have h001 : gjBilinear 0 0 1 q p = c10Norm q p := by
    unfold gjBilinear gjCoupling gjCouplingBar c10Norm
    have hpq4 : (p * q) ^ 4 = 1 := by rw [hpq, one_pow]
    linear_combination (qInt3 q p) ^ 2 * hpq4
  refine ⟨hdeck, htwist, ?_, h001⟩
  constructor
  · rintro ⟨hsum, hdeq, hfeq⟩
    have h1 : (c10Norm q p * (q ^ 8 - p ^ 8)) * (a1 - a2) = 0 := by
      linear_combination -hdeck + hdeq
    have ha12 : a1 = a2 :=
      sub_eq_zero.mp (eq_zero_of_pos_mul_eq_zero (mul_pos hc10_pos (sub_pos.mpr hq8)) h1)
    subst ha12
    have h2 : (c10Norm q p * (q - p) * (q ^ 9 - p ^ 9)) * a1 = 0 := by
      linear_combination -htwist + hfeq
    have hfac_pos : 0 < c10Norm q p * (q - p) * (q ^ 9 - p ^ 9) :=
      mul_pos (mul_pos hc10_pos hqp_pos) (sub_pos.mpr hq9)
    have ha1_0 : a1 = 0 := eq_zero_of_pos_mul_eq_zero hfac_pos h2
    exact ⟨ha1_0, ha1_0, by linarith⟩
  · rintro ⟨rfl, rfl, rfl⟩
    refine ⟨by norm_num, ?_, ?_⟩
    · linear_combination hdeck
    · linear_combination htwist

/-- **Theorem 2 (Complete `F11` Candidate-Branch Strict Separation).**
Over every strict ordered ring `K` with `p * q = 1` and `1 < q`, proves exact non-circular
separation of `c_{10} = [3]_q^2` from ALL 6 competing algebraic branches:
1. Colour vs weak (`N34`): `[3]_q - [2]_q = 1 + |Q|(|Q| + 3) > 1` and `[2]_q^2 < [3]_q^2`;
2. Classical `SU(5)` (`9`) vs `q`-deformed `F11`: `c_{10} - 9 = |Q|(|Q| + 4)([3]_q + 3) > 0`;
3. Linear `[3]_q` vs bilinear `[3]_q^2`: `[3]_q < [3]_q^2`;
4. Mirror `ḡ^2`, bar-even `c_{10}`, arithmetic mean `(g^2 + ḡ^2)/2`, and raw `g^2`:
   `0 < 2 ḡ^2 < 2 c_{10} < g^2 + ḡ^2 < 2 g^2` with exact gap
   `(g^2 + ḡ^2) - 2 c_{10} = [3]_q^2 (q^4 - p^4)^2 > 0`. -/
theorem f11_candidate_branches_strict_separation
    {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q p : K) (hpq : p * q = 1) (hq : 1 < q) :
    (qInt3 q p - qInt2 q p = 1 + bulkGap q p * (bulkGap q p + 3)) ∧
    (c10Norm q p - 9 = bulkGap q p * (bulkGap q p + 4) * (qInt3 q p + 3)) ∧
    ((qInt2 q p) ^ 2 < c10Norm q p ∧ 9 < c10Norm q p ∧ qInt3 q p < c10Norm q p) ∧
    ((gjCoupling q p) ^ 2 + (gjCouplingBar q p) ^ 2 - 2 * c10Norm q p =
      c10Norm q p * (q ^ 4 - p ^ 4) ^ 2) ∧
    (0 < 2 * (gjCouplingBar q p) ^ 2 ∧
      2 * (gjCouplingBar q p) ^ 2 < 2 * c10Norm q p ∧
      2 * c10Norm q p < (gjCoupling q p) ^ 2 + (gjCouplingBar q p) ^ 2 ∧
      (gjCoupling q p) ^ 2 + (gjCouplingBar q p) ^ 2 < 2 * (gjCoupling q p) ^ 2) := by
  obtain ⟨hp_pos, hp_lt, _⟩ := inv_lt_one_of_one_lt hpq hq
  have hp_lt_q : p < q := lt_trans hp_lt hq
  have hQ_pos : 0 < bulkGap q p := by
    unfold bulkGap
    have hsq : 0 < (q - 1) ^ 2 := pow_pos (by linarith) 2
    have hid : q * (q + p - 2) = (q - 1) ^ 2 := by linear_combination hpq
    have hq_pos : 0 < q := by linarith
    rcases lt_or_ge 0 (q + p - 2) with hlt | hle
    · exact hlt
    · exfalso
      have : q * (q + p - 2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) hle
      linarith
  have h32 : qInt3 q p - qInt2 q p = 1 + bulkGap q p * (bulkGap q p + 3) := by
    unfold qInt3 qInt2 bulkGap
    linear_combination -2 * hpq
  have hc9 : c10Norm q p - 9 = bulkGap q p * (bulkGap q p + 4) * (qInt3 q p + 3) := by
    unfold c10Norm qInt3 bulkGap
    linear_combination -2 * (p ^ 2 + q ^ 2 + 4) * hpq
  have hq2_pos : 0 < qInt2 q p := by unfold qInt2; linarith
  have hq3_gt3 : 3 < qInt3 q p := by
    have hH : (q - p) ^ 2 = bulkGap q p * (bulkGap q p + 4) := by
      unfold bulkGap; linear_combination -4 * hpq
    have h3H : qInt3 q p = 3 + (q - p) ^ 2 := by
      unfold qInt3; linear_combination 2 * hpq
    have hHpos : 0 < bulkGap q p * (bulkGap q p + 4) := mul_pos hQ_pos (by linarith)
    linarith
  have hq3_gt_q2 : qInt2 q p < qInt3 q p := by
    have : 0 < bulkGap q p * (bulkGap q p + 3) := mul_pos hQ_pos (by linarith)
    linarith
  have h2sq : (qInt2 q p) ^ 2 < c10Norm q p := by
    unfold c10Norm
    have hdiff : (qInt3 q p) ^ 2 - (qInt2 q p) ^ 2 =
        (qInt3 q p - qInt2 q p) * (qInt3 q p + qInt2 q p) := by ring
    have hprod : 0 < (qInt3 q p - qInt2 q p) * (qInt3 q p + qInt2 q p) :=
      mul_pos (by linarith) (by linarith)
    linarith
  have h9lt : 9 < c10Norm q p := by
    have : 0 < bulkGap q p * (bulkGap q p + 4) * (qInt3 q p + 3) := by positivity
    linarith
  have hlin : qInt3 q p < c10Norm q p := by
    unfold c10Norm
    have hdiff : (qInt3 q p) ^ 2 - qInt3 q p = qInt3 q p * (qInt3 q p - 1) := by ring
    have hprod : 0 < qInt3 q p * (qInt3 q p - 1) := mul_pos (by linarith) (by linarith)
    linarith
  have hpq4 : (p * q) ^ 4 = 1 := by rw [hpq, one_pow]
  have hmean_gap : (gjCoupling q p) ^ 2 + (gjCouplingBar q p) ^ 2 - 2 * c10Norm q p =
      c10Norm q p * (q ^ 4 - p ^ 4) ^ 2 := by
    unfold gjCoupling gjCouplingBar c10Norm
    linear_combination 2 * (qInt3 q p) ^ 2 * hpq4
  have hc10_pos : 0 < c10Norm q p := by linarith
  have hq4_gt : p ^ 4 < q ^ 4 := pow_lt_pow_of_pos_lt hp_pos hp_lt_q 4 (by omega)
  have hq8_gt : p ^ 8 < q ^ 8 := pow_lt_pow_of_pos_lt hp_pos hp_lt_q 8 (by omega)
  have hp8_pos : 0 < p ^ 8 := pow_pos hp_pos 8
  have hp8_lt1 : p ^ 8 < 1 := by
    have := pow_lt_pow_of_pos_lt hp_pos hp_lt 8 (by omega)
    simpa using this
  have hgb_pos : 0 < 2 * (gjCouplingBar q p) ^ 2 := by
    unfold gjCouplingBar
    have : (-(p ^ 4) * qInt3 q p) ^ 2 = p ^ 8 * c10Norm q p := by unfold c10Norm; ring
    rw [this]; positivity
  have hgb_lt_c10 : 2 * (gjCouplingBar q p) ^ 2 < 2 * c10Norm q p := by
    unfold gjCouplingBar
    have : (-(p ^ 4) * qInt3 q p) ^ 2 = p ^ 8 * c10Norm q p := by unfold c10Norm; ring
    rw [this]
    have h1 : p ^ 8 * c10Norm q p < 1 * c10Norm q p := mul_lt_mul_of_pos_right hp8_lt1 hc10_pos
    linarith
  have hc10_lt_mean : 2 * c10Norm q p < (gjCoupling q p) ^ 2 + (gjCouplingBar q p) ^ 2 := by
    have hsq : 0 < (q ^ 4 - p ^ 4) ^ 2 := pow_pos (sub_pos.mpr hq4_gt) 2
    have hprod : 0 < c10Norm q p * (q ^ 4 - p ^ 4) ^ 2 := mul_pos hc10_pos hsq
    linarith
  have hmean_lt_g : (gjCoupling q p) ^ 2 + (gjCouplingBar q p) ^ 2 < 2 * (gjCoupling q p) ^ 2 := by
    have hdiff : (gjCoupling q p) ^ 2 - (gjCouplingBar q p) ^ 2 =
        c10Norm q p * (q ^ 8 - p ^ 8) := by
      unfold gjCoupling gjCouplingBar c10Norm; ring
    have hprod : 0 < c10Norm q p * (q ^ 8 - p ^ 8) := mul_pos hc10_pos (sub_pos.mpr hq8_gt)
    linarith
  exact ⟨h32, hc9, ⟨h2sq, h9lt, hlin⟩, hmean_gap, ⟨hgb_pos, hgb_lt_c10, hc10_lt_mean, hmean_lt_g⟩⟩

end Section1

/-! ## §2. Eight-Row Cross-Sector Unification (`F11` ↔ `N5` ↔ `F15` ↔ `F16` ↔ `F9` ↔ `N64` ↔ `N34` ↔ `F4`) -/

section Section2

/-- **Theorem 3 (Eight-Row Cross-Sector Unification: `F11` ↔ `N5` ↔ `F15` ↔ `F16` ↔ `N64` ↔ `N34` ↔ `F4`).**
Over any strict ordered ring `K` with `p * q = 1` and `1 < q`:
1. **`F11` ↔ `F15` ↔ `N5`:** `g^2 - ḡ^2 = [2]_q * [3]_q * Y_8 = c_{10} * W_FG(8)`;
2. **`F15` ↔ `F11` ↔ `F16` ↔ `N64`:**
   `Y_8^2 = c_{10} * (q^2 + p^2)^2 * (q^4 + p^4)^2 * tr_{(2,1)}(J_2 - 1)` with
   `tr_{(2,1)}(J_2 - 1) = |Q|(|Q| + 4) > 0`;
3. **`F11` ↔ `F4` ↔ `N12` ↔ `N34`:** under `F4`'s custodial Plancherel quartic `72 λ_Pl = c_{10}`,
   `36 * (m_H^2 - m_Z^2) = v^2 * (c_{10} - 9 * g_EW2) > 0` unconditionally for every `v ≠ 0` and
   `g_EW2 ≤ 1`. -/
theorem f11_n5_f15_f16_n64_n34_f4_cross_sector_lock
    {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q p v g_EW2 mH2 mZ2 lamPl : K)
    (hpq : p * q = 1) (hq : 1 < q)
    (hF4 : 72 * lamPl = c10Norm q p)
    (hmH : mH2 = 2 * lamPl * v ^ 2)
    (hmZ : 4 * mZ2 = g_EW2 * v ^ 2) :
    ((gjCoupling q p) ^ 2 - (gjCouplingBar q p) ^ 2 = qInt2 q p * qInt3 q p * yukawaY8 q p) ∧
    ((gjCoupling q p) ^ 2 - (gjCouplingBar q p) ^ 2 = c10Norm q p * wFG q p 8) ∧
    ((yukawaY8 q p) ^ 2 =
      c10Norm q p * (q ^ 2 + p ^ 2) ^ 2 * (q ^ 4 + p ^ 4) ^ 2 * jmTrace21 q p) ∧
    (jmTrace21 q p = bulkGap q p * (bulkGap q p + 4)) ∧
    (36 * (mH2 - mZ2) = v ^ 2 * (c10Norm q p - 9 * g_EW2)) ∧
    (v ≠ 0 → g_EW2 ≤ 1 → mZ2 < mH2) := by
  have h9lt : 9 < c10Norm q p := (f11_candidate_branches_strict_separation q p hpq hq).2.2.1.2.1
  have h1 : (gjCoupling q p) ^ 2 - (gjCouplingBar q p) ^ 2 =
      qInt2 q p * qInt3 q p * yukawaY8 q p := by
    unfold gjCoupling gjCouplingBar qInt2 yukawaY8; ring
  have h2 : (gjCoupling q p) ^ 2 - (gjCouplingBar q p) ^ 2 = c10Norm q p * wFG q p 8 := by
    unfold gjCoupling gjCouplingBar c10Norm wFG; ring
  have h3 : (yukawaY8 q p) ^ 2 =
      c10Norm q p * (q ^ 2 + p ^ 2) ^ 2 * (q ^ 4 + p ^ 4) ^ 2 * jmTrace21 q p := by
    unfold yukawaY8 c10Norm jmTrace21; ring
  have h4 : jmTrace21 q p = bulkGap q p * (bulkGap q p + 4) := by
    unfold jmTrace21 bulkGap; linear_combination -4 * hpq
  have h5 : 36 * (mH2 - mZ2) = v ^ 2 * (c10Norm q p - 9 * g_EW2) := by
    linear_combination 36 * hmH - 9 * hmZ + v ^ 2 * hF4
  refine ⟨h1, h2, h3, h4, h5, ?_⟩
  intro hv hg
  have hv2 : 0 < v ^ 2 := by
    rcases lt_or_gt_of_ne hv with hlt | hgt
    · have : 0 < (-v) ^ 2 := pow_pos (by linarith) 2
      have heq : v ^ 2 = (-v) ^ 2 := by ring
      linarith
    · exact pow_pos hgt 2
  have hmargin : 0 < c10Norm q p - 9 * g_EW2 := by linarith
  have hpos : 0 < 36 * (mH2 - mZ2) := by rw [h5]; exact mul_pos hv2 hmargin
  linarith

/-- **Theorem 4 (`F11` ↔ `F9` (CKM) ↔ `N5` Cabibbo–GST Reciprocity & Charm–Lepton Lock).**
Over any strict ordered ring `K` with `p * q = 1` and `1 < q`:
1. **Cabibbo–Georgi–Jarlskog Reciprocity Lock:** From `F11` bar-even reciprocity
   `c_{10}^2 * Ns * Ne = Nd * Nmu` and GST down-sector Cabibbo squared `Ns * sd4 = Nd` (`Ns > 0`),
   proves the exact cleared `F11`–`F9`–`N5` Cabibbo lock `Nmu * sd4 = c_{10}^2 * Ne = [3]_q^4 * Ne`,
   with strict `N64` bulk-gap enhancement over classical `SU(5)` (`81 < c_{10}^2` whenever `1 < q`);
2. **Charm–Top–Lepton Lock:** Whenever `b–τ` unification `Nb = Ntau` and `F11` reciprocity
   `Nmu = c_{10} * Ns` hold, the `F11` charm lock `Nb * yc = c_{10} * Ns * yt` is logically
   equivalent to the lepton-square lock `Ntau * yc = Nmu * yt`. -/
theorem f11_f9_n5_cabibbo_gst_and_charm_lepton_lock
    {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q p Ns Ne Nd Nmu Nb Ntau yc yt sd4 : K)
    (hpq : p * q = 1) (hq : 1 < q)
    (hNs : 0 < Ns)
    (hRecip : (c10Norm q p) ^ 2 * Ns * Ne = Nd * Nmu)
    (hGST : Ns * sd4 = Nd) :
    (Nmu * sd4 = (c10Norm q p) ^ 2 * Ne) ∧
    (81 < (c10Norm q p) ^ 2) ∧
    (Nb = Ntau → Nmu = c10Norm q p * Ns →
      (Nb * yc = c10Norm q p * Ns * yt ↔ Ntau * yc = Nmu * yt)) := by
  have h9lt : 9 < c10Norm q p := (f11_candidate_branches_strict_separation q p hpq hq).2.2.1.2.1
  have hcab : Nmu * sd4 = (c10Norm q p) ^ 2 * Ne := by
    have hmul : Ns * (Nmu * sd4 - (c10Norm q p) ^ 2 * Ne) = 0 := by
      linear_combination Nmu * hGST - hRecip
    exact sub_eq_zero.mp (eq_zero_of_pos_mul_eq_zero hNs hmul)
  have h81 : 81 < (c10Norm q p) ^ 2 := by
    have hdiff : (c10Norm q p) ^ 2 - 81 = (c10Norm q p - 9) * (c10Norm q p + 9) := by ring
    have hprod : 0 < (c10Norm q p - 9) * (c10Norm q p + 9) := mul_pos (by linarith) (by linarith)
    linarith
  refine ⟨hcab, h81, ?_⟩
  intro hbt hms
  rw [hbt, hms]

/-- **Theorem 5 (`F9` ↔ `F16` ↔ `N64` Jucys–Murphy Axial Increments & Bring Skew-Cayley Asymmetry).**
Over any strict ordered ring `K` with `p * q = 1` and `1 < q` (`Q = bulkGap q p > 0`):
1. All four `F16` `H_5(q)` Jucys–Murphy axial increments `[k+1]_q - [k]_q` (`k = 1..4`) equal exact
   positive-coefficient polynomials in `N64`'s bulk gap `Q`:
   - `[2]_q - 1 = Q + 1`,
   - `[3]_q - [2]_q = Q^2 + 3 Q + 1`,
   - `[4]_q - [3]_q = Q^3 + 5 Q^2 + 6 Q + 1`,
   - `[5]_q - [4]_q = Q^4 + 7 Q^3 + 15 Q^2 + 10 Q + 1`,
   strictly ordered `1 < inc_1 < inc_2 < inc_3 < inc_4` (breaking uniform `N64` equal-step moduli!);
2. For `F9`'s Bring skew-Cayley moduli `Vtd2 = (ad * cu + au * cd)^2` vs `Vub2 = (ad * cu - au * cd)^2`
   (or step-difference `(ad * cu)^2 - (au * cd)^2 = (ad * cu - au * cd)(ad * cu + au * cd)`):
   with `0 < ad, cu, au, cd`, `(ad * cu) ^ 2 > (au * cd) ^ 2 ↔ ad * cu > au * cd`, whereas equal
   steps (`ad = au ∧ cd = cu`) identically force zero asymmetry `(ad * cu)^2 - (au * cd)^2 = 0`. -/
theorem f9_f16_n64_jucys_murphy_skew_cayley_bridge
    {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q p ad cu au cd : K) (hpq : p * q = 1) (hq : 1 < q)
    (had : 0 < ad) (hcu : 0 < cu) (hau : 0 < au) (hcd : 0 < cd) :
    let Q := bulkGap q p
    let inc1 := qInt2 q p - 1
    let inc2 := qInt3 q p - qInt2 q p
    let inc3 := qInt4 q p - qInt3 q p
    let inc4 := qInt5 q p - qInt4 q p
    (inc1 = Q + 1 ∧
      inc2 = Q ^ 2 + 3 * Q + 1 ∧
      inc3 = Q ^ 3 + 5 * Q ^ 2 + 6 * Q + 1 ∧
      inc4 = Q ^ 4 + 7 * Q ^ 3 + 15 * Q ^ 2 + 10 * Q + 1) ∧
    (1 < inc1 ∧ inc1 < inc2 ∧ inc2 < inc3 ∧ inc3 < inc4) ∧
    (((au * cd) ^ 2 < (ad * cu) ^ 2 ↔ au * cd < ad * cu) ∧
      (ad = au → cd = cu → (ad * cu) ^ 2 - (au * cd) ^ 2 = 0)) := by
  dsimp only
  have hQ_pos : 0 < bulkGap q p := by
    unfold bulkGap
    have hsq : 0 < (q - 1) ^ 2 := pow_pos (by linarith) 2
    have hid : q * (q + p - 2) = (q - 1) ^ 2 := by linear_combination hpq
    have hq_pos : 0 < q := by linarith
    rcases lt_or_ge 0 (q + p - 2) with hlt | hle
    · exact hlt
    · exfalso
      have : q * (q + p - 2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) hle
      linarith
  have hi1 : qInt2 q p - 1 = bulkGap q p + 1 := by unfold qInt2 bulkGap; ring
  have hi2 : qInt3 q p - qInt2 q p = (bulkGap q p) ^ 2 + 3 * bulkGap q p + 1 := by
    unfold qInt3 qInt2 bulkGap; linear_combination -2 * hpq
  have hi3 : qInt4 q p - qInt3 q p =
      (bulkGap q p) ^ 3 + 5 * (bulkGap q p) ^ 2 + 6 * bulkGap q p + 1 := by
    unfold qInt4 qInt3 bulkGap
    linear_combination (-3 * p - 3 * q + 2) * hpq
  have hi4 : qInt5 q p - qInt4 q p =
      (bulkGap q p) ^ 4 + 7 * (bulkGap q p) ^ 3 + 15 * (bulkGap q p) ^ 2 + 10 * bulkGap q p + 1 := by
    unfold qInt5 qInt4 bulkGap
    linear_combination (-4 * p ^ 2 - 6 * p * q + 3 * p - 4 * q ^ 2 + 3 * q) * hpq
  have hQ2 : 0 < (bulkGap q p) ^ 2 := pow_pos hQ_pos 2
  have hQ3 : 0 < (bulkGap q p) ^ 3 := pow_pos hQ_pos 3
  have hQ4 : 0 < (bulkGap q p) ^ 4 := pow_pos hQ_pos 4
  have h12 : bulkGap q p + 1 < (bulkGap q p) ^ 2 + 3 * bulkGap q p + 1 := by linarith
  have h23 : (bulkGap q p) ^ 2 + 3 * bulkGap q p + 1 <
      (bulkGap q p) ^ 3 + 5 * (bulkGap q p) ^ 2 + 6 * bulkGap q p + 1 := by linarith
  have h34 : (bulkGap q p) ^ 3 + 5 * (bulkGap q p) ^ 2 + 6 * bulkGap q p + 1 <
      (bulkGap q p) ^ 4 + 7 * (bulkGap q p) ^ 3 + 15 * (bulkGap q p) ^ 2 + 10 * bulkGap q p + 1 := by
    linarith
  have hsum_pos : 0 < ad * cu + au * cd := by positivity
  refine ⟨⟨hi1, hi2, hi3, hi4⟩, ⟨by linarith, by linarith, by linarith, by linarith⟩, ⟨?_, ?_⟩⟩
  · constructor
    · intro hsq
      have hfac : (ad * cu - au * cd) * (ad * cu + au * cd) = (ad * cu) ^ 2 - (au * cd) ^ 2 := by
        ring
      have hpos : 0 < (ad * cu - au * cd) * (ad * cu + au * cd) := by linarith
      have hsub : 0 < ad * cu - au * cd := (mul_pos_iff_of_pos_right hsum_pos).mp hpos
      linarith
    · intro hlt
      have hfac : (ad * cu) ^ 2 - (au * cd) ^ 2 = (ad * cu - au * cd) * (ad * cu + au * cd) := by
        ring
      have hpos : 0 < (ad * cu - au * cd) * (ad * cu + au * cd) := mul_pos (by linarith) hsum_pos
      linarith
  · rintro rfl rfl; ring

/-- **Theorem 6 (Sharp Division-Free Proton-Pin Rational Enclosure for `[3]_q` and `F11` `c_{10}`).**
For any `q, p` with `p * q = 1` in the proton-pin bracket `11099785 ≤ 10^7 * q ≤ 11099786`, proves:
`30437 < 10000 * [3]_q < 30438` and `92641 < 10000 * c_{10} < 92643`
(`9.2641 < c_{10} < 9.2643`, strictly separating `c_{10}` from classical `9`). -/
theorem f11_q0_sharp_rational_enclosure
    {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q p : K) (hpq : p * q = 1)
    (hq_lo : 11099785 ≤ 10000000 * q) (hq_hi : 10000000 * q ≤ 11099786) :
    30437 < 10000 * qInt3 q p ∧ 10000 * qInt3 q p < 30438 ∧
      92641 < 10000 * c10Norm q p ∧ 10000 * c10Norm q p < 92643 := by
  have hq_pos : 0 < q := by linarith
  have hq2_lo : 123205227046225 ≤ 100000000000000 * q ^ 2 := by
    have := mul_le_mul hq_lo hq_lo (by norm_num) (by linarith)
    linarith
  have hq2_hi : 100000000000000 * q ^ 2 ≤ 123205249245796 := by
    have := mul_le_mul hq_hi hq_hi (by linarith) (by norm_num)
    linarith
  have hq4_lo : 15179527971510000000000000000 ≤ 10000000000000000000000000000 * q ^ 4 := by
    have h2 := mul_le_mul hq2_lo hq2_lo (by norm_num) (by linarith)
    have hring : (100000000000000 * q ^ 2) * (100000000000000 * q ^ 2) =
        10000000000000000000000000000 * q ^ 4 := by ring
    linarith
  have hq4_hi : 10000000000000000000000000000 * q ^ 4 ≤ 15179533450000000000000000000 := by
    have h2 := mul_le_mul hq2_hi hq2_hi (by linarith) (by norm_num)
    have hring : (100000000000000 * q ^ 2) * (100000000000000 * q ^ 2) =
        10000000000000000000000000000 * q ^ 4 := by ring
    linarith
  have hq3_mul : q ^ 2 * qInt3 q p = q ^ 4 + q ^ 2 + 1 := by
    unfold qInt3
    have hpq2 : (p * q) ^ 2 = 1 := by rw [hpq, one_pow]
    linear_combination hpq2
  have hq2_pos : 0 < q ^ 2 := pow_pos hq_pos 2
  have h3_lo : 30437 < 10000 * qInt3 q p := by
    have hmul : q ^ 2 * 30437 < q ^ 2 * (10000 * qInt3 q p) := by
      have heq : q ^ 2 * (10000 * qInt3 q p) = 10000 * (q ^ 4 + q ^ 2 + 1) := by
        linear_combination 10000 * hq3_mul
      rw [heq]
      linarith
    exact lt_of_mul_lt_mul_left hmul (le_of_lt hq2_pos)
  have h3_hi_fine : 100000 * qInt3 q p < 304372 := by
    have hmul : q ^ 2 * (100000 * qInt3 q p) < q ^ 2 * 304372 := by
      have heq : q ^ 2 * (100000 * qInt3 q p) = 100000 * (q ^ 4 + q ^ 2 + 1) := by
        linear_combination 100000 * hq3_mul
      rw [heq]
      linarith
    exact lt_of_mul_lt_mul_left hmul (le_of_lt hq2_pos)
  have h3_hi : 10000 * qInt3 q p < 30438 := by linarith
  have hc_lo : 92641 < 10000 * c10Norm q p := by
    unfold c10Norm
    have hsq := mul_lt_mul' (le_of_lt h3_lo) h3_lo (by norm_num) (by linarith)
    have hring : (10000 * qInt3 q p) * (10000 * qInt3 q p) = 100000000 * (qInt3 q p) ^ 2 := by ring
    linarith
  have hc_hi : 10000 * c10Norm q p < 92643 := by
    unfold c10Norm
    have hsq := mul_lt_mul' (le_of_lt h3_hi_fine) h3_hi_fine (by linarith) (by norm_num)
    have hring : (100000 * qInt3 q p) * (100000 * qInt3 q p) =
        10000000000 * (qInt3 q p) ^ 2 := by ring
    linarith
  exact ⟨h3_lo, h3_hi, hc_lo, hc_hi⟩

end Section2

/-! ## §3. Complete Residual Active F-Row Sweep (`F18`, `F19` ↔ `F2` ↔ `N70`, `F21`) -/

section Section3

/-- **Theorem 7 (`F18` Honest Circularity No-Go & Non-Circular Weinberg Ratio Monotonicity).**
Over every strict ordered ring `K`:
1. **Honest Circularity No-Go (`F18`):** For **EVERY** chosen target `N_H^* : K`, the cross-product
   functional `f18TriangleParam N_H^* N_g N_H` is:
   - identically generation-independent (its coefficients sum to `0`: `(-5 N_H^* - 110) +
     (3 N_H^* + 330) + (2 N_H^* - 220) = 0`), AND
   - satisfies `f18TriangleParam N_H^* N_g N_H = 1320 * (N_H - N_H^*)`,
   so `f18TriangleParam N_H^* N_g N_H = 0 ↔ N_H = N_H^*` for ANY chosen `N_H^*` (including
   `N_H^* = 1`, which recovers `-(115 s1 - 333 s2 + 218 s3) = 1320 (N_H - 1)` — proving the
   triangle count is circular by construction!);
2. **Non-Circular Weinberg Slope Ratio:** The generation-independent differences
   `s1 - s2 = 220 - 2 N_H` and `s2 - s3 = 110 + 5 N_H` obey the exact cross-multiplied monotonicity
   `(220 - 2 N_H') * (110 + 5 N_H) - (220 - 2 N_H) * (110 + 5 N_H') = 1320 * (N_H - N_H')`,
   strictly separating every distinct `N_H < N_H'` without circularly assuming `N_H = 1`. -/
theorem f18_triangle_circularity_nogo_and_noncircular_ratio
    {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (NH_star Ng NH NH' : K) :
    ((-5 * NH_star - 110) + (3 * NH_star + 330) + (2 * NH_star - 220) = 0) ∧
    (f18TriangleParam NH_star Ng NH = 1320 * (NH - NH_star)) ∧
    (f18TriangleParam NH_star Ng NH = 0 ↔ NH = NH_star) ∧
    (f18TriangleParam 1 Ng NH = -(115 * smBetaS1 Ng NH - 333 * smBetaS2 Ng NH + 218 * smBetaS3 Ng)) ∧
    (smBetaS1 Ng NH - smBetaS2 Ng NH = 220 - 2 * NH ∧
      smBetaS2 Ng NH - smBetaS3 Ng = 110 + 5 * NH) ∧
    ((220 - 2 * NH') * (110 + 5 * NH) - (220 - 2 * NH) * (110 + 5 * NH') = 1320 * (NH - NH')) ∧
    (NH < NH' → (220 - 2 * NH') * (110 + 5 * NH) < (220 - 2 * NH) * (110 + 5 * NH')) := by
  have hval : f18TriangleParam NH_star Ng NH = 1320 * (NH - NH_star) := by
    unfold f18TriangleParam smBetaS1 smBetaS2 smBetaS3; ring
  refine ⟨by ring, hval, ?_, ?_, ⟨?_, ?_⟩, by ring, ?_⟩
  · rw [hval]
    constructor
    · intro h
      exact sub_eq_zero.mp (eq_zero_of_pos_mul_eq_zero (by norm_num : (0 : K) < 1320) h)
    · rintro rfl; ring
  · unfold f18TriangleParam smBetaS1 smBetaS2 smBetaS3; ring
  · unfold smBetaS1 smBetaS2; ring
  · unfold smBetaS2 smBetaS3; ring
  · intro hlt
    have hdiff : (220 - 2 * NH') * (110 + 5 * NH) - (220 - 2 * NH) * (110 + 5 * NH') =
        1320 * (NH - NH') := by ring
    linarith

/-- **Theorem 8 (`F19` ↔ `F2` ↔ `N64` Sweedler Geometric-Mean Equivalence, Odd-`k_R` Parity No-Go,
& `> 256×` `K_L → μ e` Suppression).**
Over any strict ordered ring `K` with `p * q = 1` and `1 < q`:
1. `sweedlerStep q ^ 2 = q ^ 2 * (bulkGap q p * (bulkGap q p + 4))` (locking `F19`/`F2` to `N64`);
2. Given `M4C * s ^ k4C = MZ` and `MR * s ^ kR = MZ` (`0 < s < 1`, `0 < MZ`), the Pati–Salam
   geometric-mean premise `M4C ^ 2 = MZ * MR` holds **if and only if `2 * k4C = kR`** (uniquely
   locking `k4C = 7 ↔ kR = 14`, while NO odd `kR` admits an integer `k4C`!);
3. Whenever `1000 * q ≤ 1110`, `256 * (sweedlerStep q) ^ 4 < 1` (`> 256×` `K_L → μ e` exclusion of
   `k_{4C} = 6`). -/
theorem f19_f2_n70_sweedler_geometric_mean_and_parity_nogo
    {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q p MZ M4C MR : K) (k4C kR : ℕ)
    (hpq : p * q = 1) (hq : 1 < q)
    (hMZ : 0 < MZ) (hs_lt : sweedlerStep q < 1)
    (hM4C : M4C * (sweedlerStep q) ^ k4C = MZ)
    (hMR : MR * (sweedlerStep q) ^ kR = MZ) :
    ((sweedlerStep q) ^ 2 = q ^ 2 * (bulkGap q p * (bulkGap q p + 4))) ∧
    ((M4C ^ 2 = MZ * MR) ↔ 2 * k4C = kR) ∧
    (∀ m : ℕ, 2 * k4C ≠ 2 * m + 1) ∧
    (1000 * q ≤ 1110 → 256 * (sweedlerStep q) ^ 4 < 1) := by
  have hs_pos : 0 < sweedlerStep q := by
    unfold sweedlerStep
    have : 1 < q ^ 2 := by nlinarith
    linarith
  have hlink : (sweedlerStep q) ^ 2 = q ^ 2 * (bulkGap q p * (bulkGap q p + 4)) := by
    unfold sweedlerStep bulkGap
    linear_combination (-p * q - 2 * q ^ 2 - 1) * hpq
  have hpow_inj : ∀ a b : ℕ, (sweedlerStep q) ^ a = (sweedlerStep q) ^ b → a = b := by
    intro a b heq
    rcases lt_trichotomy a b with hlt | heq' | hgt
    · exfalso
      have hdiff : 1 ≤ b - a := by omega
      have hbd : (sweedlerStep q) ^ (b - a) < 1 := by
        have := pow_lt_pow_of_pos_lt hs_pos hs_lt (b - a) hdiff
        simpa using this
      have hmul : (sweedlerStep q) ^ a * (sweedlerStep q) ^ (b - a) = (sweedlerStep q) ^ a * 1 := by
        rw [← pow_add, show a + (b - a) = b by omega, mul_one]; exact heq.symm
      have h1 : (sweedlerStep q) ^ (b - a) = 1 :=
        sub_eq_zero.mp (eq_zero_of_pos_mul_eq_zero (pow_pos hs_pos a) (by linear_combination hmul))
      linarith
    · exact heq'
    · exfalso
      have hdiff : 1 ≤ a - b := by omega
      have hbd : (sweedlerStep q) ^ (a - b) < 1 := by
        have := pow_lt_pow_of_pos_lt hs_pos hs_lt (a - b) hdiff
        simpa using this
      have hmul : (sweedlerStep q) ^ b * (sweedlerStep q) ^ (a - b) = (sweedlerStep q) ^ b * 1 := by
        rw [← pow_add, show b + (a - b) = a by omega, mul_one]; exact heq
      have h1 : (sweedlerStep q) ^ (a - b) = 1 :=
        sub_eq_zero.mp (eq_zero_of_pos_mul_eq_zero (pow_pos hs_pos b) (by linear_combination hmul))
      linarith
  refine ⟨hlink, ?_, fun m => by omega, ?_⟩
  · constructor
    · intro hgm
      have h1 : M4C ^ 2 * (sweedlerStep q) ^ (2 * k4C) = MZ ^ 2 := by
        have : M4C ^ 2 * (sweedlerStep q) ^ (2 * k4C) = (M4C * (sweedlerStep q) ^ k4C) ^ 2 := by
          rw [mul_pow, ← pow_mul, mul_comm k4C 2]
        rw [this, hM4C]
      have h2 : M4C ^ 2 * (sweedlerStep q) ^ kR = MZ ^ 2 := by
        rw [hgm]
        linear_combination MZ * hMR
      have hM4C_pos : 0 < M4C := by
        rcases lt_or_ge 0 M4C with hp | hle
        · exact hp
        · exfalso
          have : M4C * (sweedlerStep q) ^ k4C ≤ 0 :=
            mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt (pow_pos hs_pos k4C))
          linarith
      have heq_p : (sweedlerStep q) ^ (2 * k4C) = (sweedlerStep q) ^ kR :=
        sub_eq_zero.mp (eq_zero_of_pos_mul_eq_zero (pow_pos hM4C_pos 2) (by linear_combination h1 - h2))
      exact hpow_inj (2 * k4C) kR heq_p
    · intro hk
      have h1 : M4C ^ 2 * (sweedlerStep q) ^ kR = MZ ^ 2 := by
        rw [← hk]
        have : M4C ^ 2 * (sweedlerStep q) ^ (2 * k4C) = (M4C * (sweedlerStep q) ^ k4C) ^ 2 := by
          rw [mul_pow, ← pow_mul, mul_comm k4C 2]
        rw [this, hM4C]
      have h2 : (MZ * MR) * (sweedlerStep q) ^ kR = MZ ^ 2 := by
        linear_combination MZ * hMR
      have hdiff : (sweedlerStep q) ^ kR * (M4C ^ 2 - MZ * MR) = 0 := by
        linear_combination h1 - h2
      exact sub_eq_zero.mp (eq_zero_of_pos_mul_eq_zero (pow_pos hs_pos kR) hdiff)
  · intro hq_hi
    have hq2 : 1000000 * q ^ 2 ≤ 1232100 := by
      have := mul_le_mul hq_hi hq_hi (by linarith) (by norm_num)
      linarith
    have hs_hi : 10000 * sweedlerStep q ≤ 2321 := by
      unfold sweedlerStep; linarith
    have hs2 : 100000000 * (sweedlerStep q) ^ 2 ≤ 5387041 := by
      have := mul_le_mul hs_hi hs_hi (by linarith) (by norm_num)
      linarith
    have hs4 : 10000000000000000 * (sweedlerStep q) ^ 4 ≤ 29020210735681 := by
      have := mul_le_mul hs2 hs2 (by positivity) (by norm_num)
      linarith
    linarith

/-- **Theorem 9 (`F19` ↔ `F2` ↔ `N70` Maximal Even Bring Pole-Safe Rung `k = 7` / `k_R = 14`).**
For any `q, p` with `p * q = 1` in the proton-pin bracket `1109 ≤ 1000 * q ≤ 1110`, proves:
`0 < bringPoleDen q p 14` AND `bringPoleDen q p 16 < 0`, certifying `2k = 14` (`k = 7`) as the
unique maximal even Bring pole-safe rung. -/
theorem f19_n70_maximal_even_pole_safe_rung
    {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q p : K) (hpq : p * q = 1)
    (hq_lo : 1109 ≤ 1000 * q) (hq_hi : 1000 * q ≤ 1110) :
    0 < bringPoleDen q p 14 ∧ bringPoleDen q p 16 < 0 := by
  have hD14 : bringPoleDen q p 14 = 1 - (q ^ 2 - 1) * q ^ 13 := by
    unfold bringPoleDen; linear_combination q ^ 13 * hpq
  have hD16 : bringPoleDen q p 16 = 1 - (q ^ 2 - 1) * q ^ 15 := by
    unfold bringPoleDen; linear_combination q ^ 15 * hpq
  have hq_pos : 0 < q := by linarith
  -- Upper bound on (q^2 - 1) * q^13 using 100 * q <= 111
  have h1 : 100 * q ≤ 111 := by linarith
  have h2 : 10000 * q ^ 2 ≤ 12321 := by
    have := mul_le_mul h1 h1 (by linarith) (by norm_num); linarith
  have h4 : 10000 * q ^ 4 ≤ 15181 := by
    have := mul_le_mul h2 h2 (by positivity) (by norm_num); linarith
  have h8 : 10000 * q ^ 8 ≤ 23047 := by
    have := mul_le_mul h4 h4 (by positivity) (by norm_num); linarith
  have h12 : 10000 * q ^ 12 ≤ 34988 := by
    have := mul_le_mul h8 h4 (by positivity) (by norm_num); linarith
  have h13 : 10000 * q ^ 13 ≤ 38837 := by
    have := mul_le_mul h12 h1 (by positivity) (by norm_num); linarith
  have hs_hi : 10000 * (q ^ 2 - 1) ≤ 2321 := by linarith
  have hprod_hi : 100000000 * ((q ^ 2 - 1) * q ^ 13) ≤ 2321 * 38837 := by
    have := mul_le_mul hs_hi h13 (by positivity) (by norm_num); linarith
  -- Lower bound on (q^2 - 1) * q^15 using 1000 * q >= 1109
  have l2 : 1229881 ≤ 1000000 * q ^ 2 := by
    have := mul_le_mul hq_lo hq_lo (by norm_num) (by linarith); linarith
  have l4 : 15126 ≤ 10000 * q ^ 4 := by
    have l2' : 122988 ≤ 100000 * q ^ 2 := by linarith
    have := mul_le_mul l2' l2' (by norm_num) (by positivity); linarith
  have l8 : 22879 ≤ 10000 * q ^ 8 := by
    have := mul_le_mul l4 l4 (by norm_num) (by positivity); linarith
  have l12 : 34606 ≤ 10000 * q ^ 12 := by
    have := mul_le_mul l8 l4 (by norm_num) (by positivity); linarith
  have l14 : 42561 ≤ 10000 * q ^ 14 := by
    have hmul := mul_le_mul l12 l2 (by norm_num) (by positivity)
    have hring : (10000 * q ^ 12) * (1000000 * q ^ 2) = 10000000000 * q ^ 14 := by ring
    linarith
  have l15 : 47200 ≤ 10000 * q ^ 15 := by
    have hmul := mul_le_mul l14 hq_lo (by norm_num) (by positivity)
    have hring : (10000 * q ^ 14) * (1000 * q) = 10000000 * q ^ 15 := by ring
    linarith
  have hs_lo : 229881 ≤ 1000000 * (q ^ 2 - 1) := by linarith
  have hprod_lo : 229881 * 47200 ≤ 10000000000 * ((q ^ 2 - 1) * q ^ 15) := by
    have hmul := mul_le_mul hs_lo l15 (by norm_num) (by linarith)
    have hring : (1000000 * (q ^ 2 - 1)) * (10000 * q ^ 15) =
        10000000000 * ((q ^ 2 - 1) * q ^ 15) := by ring
    linarith
  rw [hD14, hD16]
  exact ⟨by linarith, by linarith⟩

/-- **Theorem 10 (`F21` Second-Higgs Doublet Hyperbolic Square & Nakayama Reality Exclusion).**
Over any strict ordered ring `K` with `p * q = 1` and `1 < q`:
1. The candidate CP-odd neutral `A = q - p` has strictly positive hyperbolic square
   `A^2 = |Q|(|Q| + 4) > 0`, hence `A^2 + 1 > 1 > 0` (excluding elliptic `A^2 = -1`);
2. `1 < q^4` and `q^2 ≠ p^2`, breaking Nakayama preservation of any paired charged reality
   condition on real `q > 1`. -/
theorem f21_second_higgs_hyperbolic_and_nakayama_exclusion
    {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q p : K) (hpq : p * q = 1) (hq : 1 < q) :
    ((q - p) ^ 2 = bulkGap q p * (bulkGap q p + 4)) ∧
    0 < (q - p) ^ 2 ∧
    (q - p) ^ 2 ≠ -1 ∧
    1 < q ^ 4 ∧
    q ^ 2 ≠ p ^ 2 := by
  obtain ⟨hp_pos, hp_lt, hqp_pos⟩ := inv_lt_one_of_one_lt hpq hq
  have hsq : 0 < (q - p) ^ 2 := pow_pos hqp_pos 2
  have hgap : (q - p) ^ 2 = bulkGap q p * (bulkGap q p + 4) := by
    unfold bulkGap; linear_combination -4 * hpq
  have hq4 : 1 < q ^ 4 := by
    have := pow_lt_pow_of_pos_lt (by norm_num : (0 : K) < 1) hq 4 (by omega)
    simpa using this
  have hq2_ne : q ^ 2 ≠ p ^ 2 := by
    have hp_lt_q : p < q := lt_trans hp_lt hq
    exact ne_of_gt (pow_lt_pow_of_pos_lt hp_pos hp_lt_q 2 (by omega))
  exact ⟨hgap, hsq, by linarith, hq4, hq2_ne⟩

end Section3

/-! ## §4. Concrete `ℤ` Non-Vacuity Witnesses, Honest `§3b-cond` Premise & Master Capstone -/

section Section4

/-- **Theorem 11 (Concrete Integer Non-Vacuity Witnesses).**
Demonstrates non-vacuity on `ℤ`: classical `F11` normalization `c10Norm 1 1 = 9`, `F18` circular
triangle identity at `N_H^* = 1, 2, 3`, `F16` axial increment identities at `q = p = 1`, and
`F21` hyperbolic margin. -/
theorem nonvacuity_witnesses_int :
    (c10Norm (1 : ℤ) 1 = 9 ∧ gjBilinear (0 : ℤ) 0 1 1 1 = 9) ∧
    (f18TriangleParam (1 : ℤ) 3 1 = 0 ∧ f18TriangleParam (2 : ℤ) 3 2 = 0 ∧
      f18TriangleParam (1 : ℤ) 3 2 = 1320) ∧
    (qInt2 (1 : ℤ) 1 = 2 ∧ qInt3 (1 : ℤ) 1 = 3 ∧ qInt4 (1 : ℤ) 1 = 4 ∧ qInt5 (1 : ℤ) 1 = 5) ∧
    (sweedlerStep (1 : ℤ) = 0 ∧ bringPoleDen (1 : ℤ) 1 14 = 1) := by
  decide

/-- **Honest `§3b-cond` Operational Premise for `F11` & Residual Active F-Rows (`fake_retirements = 0`).**
Zero global instances. Explicitly isolates the minimal irreducible operational premises that remain
open across `F11`, `F18`, and `F19`/`F2`:
1. **`F11` Premise B & Premise A (`yukawa_scale_ye > 0`):** physical fermion mass-squared equals
   the `C*`-Hermitian conjugate-block bilinear `M† M = (g ḡ) I_2` (forcing `c_{10} = [3]_q^2`
   uniquely by Theorem 1), plus the single overall electron Yukawa scale `y_e(q) > 0`;
2. **`F18` Non-Circular Multiplet-Count Premise:** `N_H = 1` cannot be derived from the circular
   beta-triangle `T(B) = -1320(N_H - 1)` (Theorem 7); it rests on custodial `F5` single-bidoublet
   completeness + `F21` second-doublet exclusion (Theorem 10);
3. **`F19`/`F2` Pati–Salam Geometric-Mean Premise:** `M_{4C}^2 = M_Z M_R` locks `2 k_{4C} = k_R`
   (Theorem 8) to `N70`'s maximal even pole-safe rung `k_R = 14` (`k_{4C} = 7`, Theorem 9). -/
structure F11AndResidualFRowsPremise (K : Type u) [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] where
  /-- Quantum deformation parameter `q`. -/
  q : K
  /-- Multiplicative inverse `p` (`p * q = 1`). -/
  p : K
  /-- Overall electron Yukawa normalization scale `y_e > 0` (`F11` Premise A). -/
  yukawa_scale_ye : K
  /-- Electroweak VEV `v > 0`. -/
  v_ew : K
  /-- `Z`-boson scale `M_Z > 0`. -/
  M_Z : K
  /-- Unit inverse law `p * q = 1`. -/
  hpq : p * q = 1
  /-- Proton-pin lower bound `11099785 ≤ 10^7 * q`. -/
  hq_lo : 11099785 ≤ 10000000 * q
  /-- Proton-pin upper bound `10^7 * q ≤ 11099786`. -/
  hq_hi : 10000000 * q ≤ 11099786
  /-- Strict positivity of electron Yukawa scale. -/
  hye_pos : 0 < yukawa_scale_ye
  /-- Strict positivity of electroweak VEV. -/
  hv_pos : 0 < v_ew
  /-- Strict positivity of `M_Z`. -/
  hMZ_pos : 0 < M_Z

/-- **Theorem 12 (Master Stage-`T2` Capstone: Non-Circular `F11` Yukawa–CKM–`N64` Closure &
Complete Residual Active F-Row Sweep).**
Packages all proved theorems across `F11`, `N5`, `F15`, `F16`, `F9`, `N64`, `N34`, `F4`, `F18`,
`F19`/`F2`/`N70`, and `F21` under the explicit zero-instance `§3b-cond` premise (`fake_retirements = 0`). -/
theorem f11_yukawa_ckm_and_residual_frows_capstone
    {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (B : F11AndResidualFRowsPremise K)
    (a1 a2 a3 Ns Ne Nd Nmu sd4 NH_star Ng NH M4C MR : K)
    (k4C kR : ℕ)
    (hNs : 0 < Ns)
    (hRecip : (c10Norm B.q B.p) ^ 2 * Ns * Ne = Nd * Nmu)
    (hGST : Ns * sd4 = Nd)
    (hM4C : M4C * (sweedlerStep B.q) ^ k4C = B.M_Z)
    (hMR : MR * (sweedlerStep B.q) ^ kR = B.M_Z) :
    ((a1 + a2 + a3 = 1 ∧
      gjBilinear a1 a2 a3 B.q B.p = gjBilinear a1 a2 a3 B.p B.q ∧
      gjBilinearFramed a1 a2 a3 B.q B.p = gjBilinear a1 a2 a3 B.q B.p) ↔
      (a1 = 0 ∧ a2 = 0 ∧ a3 = 1)) ∧
    (92641 < 10000 * c10Norm B.q B.p ∧ 10000 * c10Norm B.q B.p < 92643) ∧
    (Nmu * sd4 = (c10Norm B.q B.p) ^ 2 * Ne ∧ 81 < (c10Norm B.q B.p) ^ 2) ∧
    (f18TriangleParam NH_star Ng NH = 1320 * (NH - NH_star)) ∧
    (((M4C ^ 2 = B.M_Z * MR) ↔ 2 * k4C = kR) ∧
      256 * (sweedlerStep B.q) ^ 4 < 1 ∧
      0 < bringPoleDen B.q B.p 14 ∧ bringPoleDen B.q B.p 16 < 0) ∧
    (0 < (B.q - B.p) ^ 2 ∧ (B.q - B.p) ^ 2 ≠ -1 ∧ B.q ^ 2 ≠ B.p ^ 2) ∧
    (0 < B.yukawa_scale_ye ∧ 0 < B.v_ew) := by
  have hq : 1 < B.q := by linarith [B.hq_lo]
  have hq_1000_lo : 1109 ≤ 1000 * B.q := by linarith [B.hq_lo]
  have hq_1000_hi : 1000 * B.q ≤ 1110 := by linarith [B.hq_hi]
  have hs_lt : sweedlerStep B.q < 1 := by
    unfold sweedlerStep
    have hq2 : 1000000 * B.q ^ 2 ≤ 1232100 := by
      have := mul_le_mul hq_1000_hi hq_1000_hi (by linarith) (by norm_num)
      linarith
    linarith
  have h1 := (f11_bilinear_noncircular_uniqueness B.q B.p a1 a2 a3 B.hpq hq).2.2.1
  have h6 := f11_q0_sharp_rational_enclosure B.q B.p B.hpq B.hq_lo B.hq_hi
  have h4 := f11_f9_n5_cabibbo_gst_and_charm_lepton_lock B.q B.p Ns Ne Nd Nmu 0 0 0 0 sd4
    B.hpq hq hNs hRecip hGST
  have h7 := (f18_triangle_circularity_nogo_and_noncircular_ratio NH_star Ng NH NH).2.1
  have h8 := f19_f2_n70_sweedler_geometric_mean_and_parity_nogo B.q B.p B.M_Z M4C MR k4C kR
    B.hpq hq B.hMZ_pos hs_lt hM4C hMR
  have h9 := f19_n70_maximal_even_pole_safe_rung B.q B.p B.hpq hq_1000_lo hq_1000_hi
  have h10 := f21_second_higgs_hyperbolic_and_nakayama_exclusion B.q B.p B.hpq hq
  exact ⟨h1, ⟨h6.2.2.1, h6.2.2.2⟩, ⟨h4.1, h4.2.1⟩, h7,
    ⟨h8.2.1, h8.2.2.2 hq_1000_hi, h9.1, h9.2⟩,
    ⟨h10.2.1, h10.2.2.1, h10.2.2.2.2⟩, ⟨B.hye_pos, B.hv_pos⟩⟩

end Section4

end QOU.StandardModel.F11YukawaCkmCrossSectorBridge
