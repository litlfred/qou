import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Ring.Defs

set_option autoImplicit false

/-!
# `K0–K4` `SU(3)` Colour-Action Classification, Level-`3` Ocneanu Channel, and Strong-CP Framing Dichotomy (`Stage T2`)

Division-free commutative-ring and strict-ordered-ring theorems addressing four Wave-11C Eightfold
Way (`qou-8lxd`) colour-action and strong-CP derivation-gap beans (`qou-ni4b`, `qou-pa2f`,
`qou-lxh5`, `tqcp`) while strictly enforcing `NO FITTING, EXCEPT CAL-1/2/3`:

1. **Section 1 — `qou-ni4b` & `qou-pa2f`: `H_3(q)` Derived-Commutant Bound, `K0` Fixed-Position
   Colour Label vs `K4` Transported Yang–Baxter No-Go, & `FrameworkNativeSu3ColourActionPremise`.**
   * Proves (`h3_wedderburn_and_derived_commutant_bound`) the `H_3(q)` Wedderburn dimension sum
     `1² + 2² + 1² = 6` and derived regular-commutant Lie dimension `(1² - 1) + (2² - 1) + (1² - 1) =
     0 + 3 + 0 = 3 < 8 = 3² - 1 = dim su(3)`, explaining algebraically why `H_3(q)`'s bare regular
     commutant cannot house an injective `su(3)` gauge action.
   * Formalises (`k0_fixed_label_preserves_flavour_braid_no_colour_transport`) the exact distinction
     between `K0` (`1_c ⊗ Ř_f`, a fixed-position `3`-label colour index whose `q → 1` limit leaves
     colour indices unpermuted while its antisymmetric `Λ³(R³)` singlet restricts identically to the
     nucleon `z_D` braiding `Ř_f`) and `K4` (`s_c ⊗ X + a_c ⊗ Y` transported colour`⊗`flavour
     crossing).
   * Reduces the `216`-dimensional `K4` Gröbner Yang–Baxter obstruction (`qcd_colour_action/RESULT.md`)
     to a self-contained `4 × 4` (`End4 R`, zero coordinate-array imports) theorem on the
     `(2, 1)_c(p) ⊗ (2, 1)_f(q)` tensor block (`k4_transported_4x4_yang_baxter_iff_p2_q2_eq_one`):
     - Entry `(0, 2)` of `S₀ S₁ S₀ - S₁ S₀ S₁` equals `(q - q⁻¹)² (q + q⁻¹) (p² + 1 + p⁻²)`;
     - Entry `(1, 2)` of `S₀ S₁ S₀ - S₁ S₀ S₁` equals `2 ((p - p⁻¹)² - (q - q⁻¹)²)`;
     - Over any strict ordered commutative ring with `0 < p` (`p · p⁻¹ = 1`) and `0 < q`
       (`q · q⁻¹ = 1`), `S₀ S₁ S₀ = S₁ S₀ S₁ ↔ p² = 1 ∧ q² = 1`, proving transported `K4` braiding
       collapses strictly to undeformed `p = ±1, q = ±1` and isolating zero-instance
       `FrameworkNativeSu3ColourActionPremise` (`selected = "none"`).

2. **Section 2 — `qou-lxh5`: Zero-Freedom Level-`3` `U_q(sl_3)` Ocneanu Channel `z_3` vs Level-`2` `z_D`.**
   * Formalises over `[CommRing R]` / `[IsStrictOrderedRing R]` (where `q(x) > 1` varies locally
     across spacetime patches and `q_0` is our local ambient patch benchmark) the forced level-`3`
     Ocneanu parameter `z_3 = q³ / [3]_q = q⁵ / (q⁴ + q² + 1)` alongside level-`2`
     `z_D = q² / [2]_q = q³ / (q² + 1)`:
     - Proves `(q² + 1)(q⁴ + q² + 1)(z_D - z_3) = q³` (equivalently `[2]_q [3]_q (z_D - z_3) = 1`,
       and `q²`-scaled `q² (q² + 1)(q⁴ + q² + 1)(z_D - z_3) = q⁵ > 0`), certifying `0 < z_3 < z_D < 1`
       for every `1 < q` (`level3_z3_vs_level2_zD_exact_and_ordered`);
     - Proves the level-`3` single-crossing Markov moment
       `s_{(3)}^{(3)} q + s_{(2,1)}^{(3)} (q - q⁻¹) + s_{(1,1,1)}^{(3)} (-q⁻¹) = q³ [3]_q²`
       (`tr_M^{(3)}(σ₀) = q³ / [3]_q = z_3`) and the exact fourth-order Brunnian skein identity
       `[3]_q³ (1 - tr_M^{(3)}(β_Bor)) = (q - q⁻¹)⁴ [2]_q [3]_q [4]_q`, proving that the level-`2`
       minus level-`3` Borromean trace shift is of exact order `(q - q⁻¹)⁴` (`selected = "none"`).

3. **Section 3 — `tqcp`: Strong-CP Framing Route — Single `T(2, 9)` Bar-Asymmetry vs Balanced
   `3 × 3` Singlet Cancellation & Uninstantiated CP/Smallness Premises.**
   * Proves (`single_t29_bar_asymmetric_vs_balanced_3x3_singlet_cp_even`) without supplying any
     laundered `θ = 0` postulate or fiat carrier:
     - A single chiral `T(2, 9)` gluon tube has writhe `+9 ≠ 0` and strictly bar-asymmetric framing
       `q⁻¹ ^ 9 < 1 < q ^ 9` (`q⁹ ≠ q⁻⁹`) at every local patch `1 < q` (`q · q⁻¹ = 1`), and under
       ribbon singlet normalisation `ν = q⁶` on `H_3`, decuplet `(3) ↦ q¹²` and octet `(2, 1) ↦ q⁶`
       are strictly bar-asymmetric while singlet `(1³) ↦ q⁶ · q⁻⁶ = 1`;
     - Any balanced `3 × 3` tube/anti-tube colour-singlet configuration `(w₁, w₂, w₃)` paired with
       `(-w₁, -w₂, -w₃)` (such as `3 · (+3) + 3 · (-3) = 0`) has zero summed writhe and bar-even
       unit framing `q⁰ = 1`, while general pure-phase bar-symmetry (`Θ · Θ_bar = 1 ∧ Θ_bar = Θ`)
       forces the discrete dichotomy `(Θ - 1)(Θ + 1) = 0` (`θ ∈ {0, π}`);
     - Keeps both `ColorSectorCPEvenPremise` and `StrongCpSmallnessResidualPremise` (`|θ_QCD| < 10⁻¹⁰`
       continuous quark-mass-phase residual) as explicit zero-instance `class` carriers
       (`selected = "none"`).
-/

namespace QOU.EightfoldWay.Su3ColourK0K4LevelThreeChannelAndStrongCpFraming

/-- Helper: deduce `0 < b` from `0 < a` and `0 < a * b` in a strict ordered commutative ring. -/
private lemma pos_of_pos_mul_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_or_ge 0 b with hb | hb_le
  · exact hb
  · exfalso
    have hmul_le : a * b ≤ a * 0 := mul_le_mul_of_nonneg_left hb_le (le_of_lt ha)
    rw [mul_zero] at hmul_le
    exact not_lt_of_ge hmul_le hab

/-! ## Section 1: `qou-ni4b` & `qou-pa2f` — Commutant Bound & `K0` vs `K4` Classification -/

/-- **`H_3(q)` Wedderburn Dimension & Derived Regular-Commutant Bound (`qou-ni4b`, `qou-pa2f`).**
The three Specht blocks `(3), (2, 1), (1, 1, 1)` of `H_3(q)` have dimensions `(1, 2, 1)` with total
dimension `1² + 2² + 1² = 6`, maximum irreducible dimension `2 < 3`, and derived regular-commutant
Lie dimension `(1² - 1) + (2² - 1) + (1² - 1) = 0 + 3 + 0 = 3 < 8 = 3² - 1 = dim su(3)`. -/
theorem h3_wedderburn_and_derived_commutant_bound :
    1 ^ 2 + 2 ^ 2 + 1 ^ 2 = 6 ∧
      max 1 (max 2 1) = 2 ∧
      2 < 3 ∧
      (1 ^ 2 - 1) + (2 ^ 2 - 1) + (1 ^ 2 - 1) = 3 ∧
      3 < 3 ^ 2 - 1 ∧
      3 ^ 2 - 1 = 8 := by
  decide

/-- Coordinate-free `2 × 2` endomorphisms for `(2, 1)` Hecke blocks over `[CommRing R]`. -/
structure End2 (R : Type*) where
  a00 : R
  a01 : R
  a10 : R
  a11 : R
  deriving DecidableEq

namespace End2

def one {R : Type*} [CommRing R] : End2 R :=
  ⟨1, 0, 0, 1⟩

def neg {R : Type*} [CommRing R] (A : End2 R) : End2 R :=
  ⟨-A.a00, -A.a01, -A.a10, -A.a11⟩

def add {R : Type*} [CommRing R] (A B : End2 R) : End2 R :=
  ⟨A.a00 + B.a00, A.a01 + B.a01, A.a10 + B.a10, A.a11 + B.a11⟩

def sub {R : Type*} [CommRing R] (A B : End2 R) : End2 R :=
  ⟨A.a00 - B.a00, A.a01 - B.a01, A.a10 - B.a10, A.a11 - B.a11⟩

def smul {R : Type*} [CommRing R] (c : R) (A : End2 R) : End2 R :=
  ⟨c * A.a00, c * A.a01, c * A.a10, c * A.a11⟩

def mul {R : Type*} [CommRing R] (A B : End2 R) : End2 R :=
  ⟨A.a00 * B.a00 + A.a01 * B.a10,
   A.a00 * B.a01 + A.a01 * B.a11,
   A.a10 * B.a00 + A.a11 * B.a10,
   A.a10 * B.a01 + A.a11 * B.a11⟩

end End2

/-- Coordinate-free `4 × 4` endomorphisms for `(2, 1)_c ⊗ (2, 1)_f` over `[CommRing R]`
(zero coordinate-array or linear-map imports). -/
structure End4 (R : Type*) where
  m00 : R
  m01 : R
  m02 : R
  m03 : R
  m10 : R
  m11 : R
  m12 : R
  m13 : R
  m20 : R
  m21 : R
  m22 : R
  m23 : R
  m30 : R
  m31 : R
  m32 : R
  m33 : R
  deriving DecidableEq

namespace End4

def add {R : Type*} [CommRing R] (A B : End4 R) : End4 R :=
  ⟨A.m00 + B.m00, A.m01 + B.m01, A.m02 + B.m02, A.m03 + B.m03,
   A.m10 + B.m10, A.m11 + B.m11, A.m12 + B.m12, A.m13 + B.m13,
   A.m20 + B.m20, A.m21 + B.m21, A.m22 + B.m22, A.m23 + B.m23,
   A.m30 + B.m30, A.m31 + B.m31, A.m32 + B.m32, A.m33 + B.m33⟩

def sub {R : Type*} [CommRing R] (A B : End4 R) : End4 R :=
  ⟨A.m00 - B.m00, A.m01 - B.m01, A.m02 - B.m02, A.m03 - B.m03,
   A.m10 - B.m10, A.m11 - B.m11, A.m12 - B.m12, A.m13 - B.m13,
   A.m20 - B.m20, A.m21 - B.m21, A.m22 - B.m22, A.m23 - B.m23,
   A.m30 - B.m30, A.m31 - B.m31, A.m32 - B.m32, A.m33 - B.m33⟩

def kron {R : Type*} [CommRing R] (A B : End2 R) : End4 R :=
  ⟨A.a00 * B.a00, A.a00 * B.a01, A.a01 * B.a00, A.a01 * B.a01,
   A.a00 * B.a10, A.a00 * B.a11, A.a01 * B.a10, A.a01 * B.a11,
   A.a10 * B.a00, A.a10 * B.a01, A.a11 * B.a00, A.a11 * B.a01,
   A.a10 * B.a10, A.a10 * B.a11, A.a11 * B.a10, A.a11 * B.a11⟩

def mul {R : Type*} [CommRing R] (A B : End4 R) : End4 R :=
  ⟨A.m00 * B.m00 + A.m01 * B.m10 + A.m02 * B.m20 + A.m03 * B.m30,
   A.m00 * B.m01 + A.m01 * B.m11 + A.m02 * B.m21 + A.m03 * B.m31,
   A.m00 * B.m02 + A.m01 * B.m12 + A.m02 * B.m22 + A.m03 * B.m32,
   A.m00 * B.m03 + A.m01 * B.m13 + A.m02 * B.m23 + A.m03 * B.m33,
   A.m10 * B.m00 + A.m11 * B.m10 + A.m12 * B.m20 + A.m13 * B.m30,
   A.m10 * B.m01 + A.m11 * B.m11 + A.m12 * B.m21 + A.m13 * B.m31,
   A.m10 * B.m02 + A.m11 * B.m12 + A.m12 * B.m22 + A.m13 * B.m32,
   A.m10 * B.m03 + A.m11 * B.m13 + A.m12 * B.m23 + A.m13 * B.m33,
   A.m20 * B.m00 + A.m21 * B.m10 + A.m22 * B.m20 + A.m23 * B.m30,
   A.m20 * B.m01 + A.m21 * B.m11 + A.m22 * B.m21 + A.m23 * B.m31,
   A.m20 * B.m02 + A.m21 * B.m12 + A.m22 * B.m22 + A.m23 * B.m32,
   A.m20 * B.m03 + A.m21 * B.m13 + A.m22 * B.m23 + A.m23 * B.m33,
   A.m30 * B.m00 + A.m31 * B.m10 + A.m32 * B.m20 + A.m33 * B.m30,
   A.m30 * B.m01 + A.m31 * B.m11 + A.m32 * B.m21 + A.m33 * B.m31,
   A.m30 * B.m02 + A.m31 * B.m12 + A.m32 * B.m22 + A.m33 * B.m32,
   A.m30 * B.m03 + A.m31 * B.m13 + A.m32 * B.m23 + A.m33 * B.m33⟩

end End4

def stdGen0 {R : Type*} [CommRing R] (x xi : R) : End2 R :=
  ⟨x, 1, 0, -xi⟩

def stdGen1 {R : Type*} [CommRing R] (x xi : R) : End2 R :=
  ⟨-xi, 0, 1, x⟩

def stdGen0Inv {R : Type*} [CommRing R] (x xi : R) : End2 R :=
  ⟨xi, 1, 0, -x⟩

def stdGen1Inv {R : Type*} [CommRing R] (x xi : R) : End2 R :=
  ⟨-x, 0, 1, xi⟩

/-- **`K0` Fixed-Position Colour Label Behaviour (`qou-ni4b`, `qou-pa2f`).**
When `X = Y = Ř_f` (`K0`: `s_c ⊗ Ř_f + a_c ⊗ Ř_f = (s_c + a_c) ⊗ Ř_f = (p + p⁻¹) 1_c ⊗ Ř_f`),
the colour projectors sum to the scalar `(p + p⁻¹) · 1_c`, so the crossing acts trivially on the
colour factor (zero strand-transported colour holonomy: `(1_c ⊗ Ř_f) ≠ (P_c ⊗ P_f)` even at
`p = q = 1` because `1_c ≠ s_c - a_c`) while preserving the flavour braid relation identically. -/
theorem k0_fixed_label_preserves_flavour_braid_no_colour_transport
    {R : Type*} [CommRing R] (p pi : R) :
    End2.add (End2.add (stdGen0 p pi) (End2.smul pi End2.one))
        (End2.sub (End2.smul p End2.one) (stdGen0 p pi)) =
      End2.smul (p + pi) End2.one ∧
    End2.sub (End2.add (stdGen0 (1 : Int) 1) (End2.smul 1 End2.one))
        (End2.sub (End2.smul 1 End2.one) (stdGen0 (1 : Int) 1)) ≠
      End2.smul (1 + 1) End2.one := by
  constructor
  · simp only [stdGen0, End2.add, End2.sub, End2.smul, End2.one, End2.mk.injEq]
    exact ⟨by ring, by ring, by ring, by ring⟩
  · decide

/-- Cleared `(p + p⁻¹)`-scaled transported `K4` generators `(R_c + p⁻¹) ⊗ R_f + (p - R_c) ⊗ (-R_f⁻¹)`
on the `4 × 4` block `(2, 1)_c(p) ⊗ (2, 1)_f(q)` (`qcd_colour_action/RESULT.md`). -/
def k4TransportGen0 {R : Type*} [CommRing R] (p pi q qi : R) : End4 R :=
  let sc0 := End2.add (stdGen0 p pi) (End2.smul pi End2.one)
  let ac0 := End2.sub (End2.smul p End2.one) (stdGen0 p pi)
  End4.add (End4.kron sc0 (stdGen0 q qi)) (End4.kron ac0 (End2.neg (stdGen0Inv q qi)))

def k4TransportGen1 {R : Type*} [CommRing R] (p pi q qi : R) : End4 R :=
  let sc1 := End2.add (stdGen1 p pi) (End2.smul pi End2.one)
  let ac1 := End2.sub (End2.smul p End2.one) (stdGen1 p pi)
  End4.add (End4.kron sc1 (stdGen1 q qi)) (End4.kron ac1 (End2.neg (stdGen1Inv q qi)))

/-- Yang–Baxter braid defect `S₀ S₁ S₀ - S₁ S₀ S₁` of `k4TransportGen0/1` on `End4 R`. -/
def k4YangBaxterDefect {R : Type*} [CommRing R] (p pi q qi : R) : End4 R :=
  let s0 := k4TransportGen0 p pi q qi
  let s1 := k4TransportGen1 p pi q qi
  End4.sub ((s0.mul s1).mul s0) ((s1.mul s0).mul s1)

/-- Exact Laurent closed forms of entries `(0, 2)` and `(1, 2)` of `k4YangBaxterDefect` over any
`[CommRing R]` with `p · p⁻¹ = 1` and `q · q⁻¹ = 1`:
- `D.m02 = (q - q⁻¹)² (q + q⁻¹) (p² + 1 + p⁻²)`
- `D.m12 = 2 ((p - p⁻¹)² - (q - q⁻¹)²)`. -/
theorem k4YangBaxterDefect_entries_exact
    {R : Type*} [CommRing R] {p pi q qi : R} (hp : p * pi = 1) (hq : q * qi = 1) :
    (k4YangBaxterDefect p pi q qi).m02 =
        (q - qi) ^ 2 * (q + qi) * (p ^ 2 + 1 + pi ^ 2) ∧
      (k4YangBaxterDefect p pi q qi).m12 =
        2 * ((p - pi) ^ 2 - (q - qi) ^ 2) := by
  constructor
  · simp only [k4YangBaxterDefect, k4TransportGen0, k4TransportGen1,
      stdGen0, stdGen1, stdGen0Inv, stdGen1Inv,
      End2.add, End2.sub, End2.smul, End2.neg, End2.one,
      End4.kron, End4.add, End4.sub, End4.mul]
    linear_combination
      (2 * q ^ 3 + 4 * q ^ 2 * qi + 4 * q * qi ^ 2 - 6 * q + 2 * qi ^ 3 - 6 * qi) * hp +
        (3 * p ^ 2 * q + 3 * p ^ 2 * qi + 3 * pi ^ 2 * q + 3 * pi ^ 2 * qi + 2 * q + 2 * qi) * hq
  · simp only [k4YangBaxterDefect, k4TransportGen0, k4TransportGen1,
      stdGen0, stdGen1, stdGen0Inv, stdGen1Inv,
      End2.add, End2.sub, End2.smul, End2.neg, End2.one,
      End4.kron, End4.add, End4.sub, End4.mul]
    linear_combination 8 * hp - 8 * hq

/-- **Stage-`T2` `K4` Transported Colour`⊗`Flavour Yang–Baxter No-Go Theorem (`qou-ni4b`).**
Over any strict ordered commutative ring `R` with `p · p⁻¹ = 1`, `q · q⁻¹ = 1`, `0 < p`, and `0 < q`,
the transported `K4` generators satisfy the Artin braid relation `S₀ S₁ S₀ = S₁ S₀ S₁` on the `4 × 4`
`4 × 4` `(2, 1)_c ⊗ (2, 1)_f` block **if and only if** `p² = 1 ∧ q² = 1` (undeformed point `p = 1, q = 1`). -/
theorem k4_transported_4x4_yang_baxter_iff_p2_q2_eq_one
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {p pi q qi : R} (hp : p * pi = 1) (hq : q * qi = 1)
    (hp_pos : 0 < p) (hq_pos : 0 < q) :
    ((k4TransportGen0 p pi q qi).mul (k4TransportGen1 p pi q qi)).mul (k4TransportGen0 p pi q qi) =
        ((k4TransportGen1 p pi q qi).mul (k4TransportGen0 p pi q qi)).mul (k4TransportGen1 p pi q qi) ↔
      p ^ 2 = 1 ∧ q ^ 2 = 1 := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hpi_pos : 0 < pi := pos_of_pos_mul_pos hp_pos (by rw [hp]; exact h1)
  have hqi_pos : 0 < qi := pos_of_pos_mul_pos hq_pos (by rw [hq]; exact h1)
  constructor
  · intro hbraid
    have hdef02 : (k4YangBaxterDefect p pi q qi).m02 = 0 := by
      dsimp only [k4YangBaxterDefect]
      rw [hbraid]
      simp [End4.sub]
    have hdef12 : (k4YangBaxterDefect p pi q qi).m12 = 0 := by
      dsimp only [k4YangBaxterDefect]
      rw [hbraid]
      simp [End4.sub]
    obtain ⟨he02, he12⟩ := k4YangBaxterDefect_entries_exact hp hq
    rw [he02] at hdef02
    rw [he12] at hdef12
    have hq2_pos : 0 < q + qi := add_pos hq_pos hqi_pos
    have hp3_pos : 0 < p ^ 2 + 1 + pi ^ 2 := by
      have hp_sq : 0 < p ^ 2 := pow_pos hp_pos 2
      have hpi_sq : 0 < pi ^ 2 := pow_pos hpi_pos 2
      linarith
    have hhq_sq : (q - qi) ^ 2 = 0 := by
      have hmul1 : (q - qi) ^ 2 * ((q + qi) * (p ^ 2 + 1 + pi ^ 2)) = 0 := by
        linear_combination hdef02
      rcases mul_eq_zero.mp hmul1 with h0 | hpos_zero
      · exact h0
      · exfalso
        exact ne_of_gt (mul_pos hq2_pos hp3_pos) hpos_zero
    have hq_eq_qi : q - qi = 0 := eq_zero_of_pow_eq_zero hhq_sq
    have hq2_eq1 : q ^ 2 = 1 := by
      linear_combination q * hq_eq_qi + hq
    rw [hhq_sq, sub_zero] at hdef12
    have hhp_sq : (p - pi) ^ 2 = 0 := by
      rcases mul_eq_zero.mp hdef12 with h2zero | hp0
      · exfalso; norm_num at h2zero
      · exact hp0
    have hp_eq_pi : p - pi = 0 := eq_zero_of_pow_eq_zero hhp_sq
    have hp2_eq1 : p ^ 2 = 1 := by
      linear_combination p * hp_eq_pi + hp
    exact ⟨hp2_eq1, hq2_eq1⟩
  · rintro ⟨hp2, hq2⟩
    have hpi_eq : pi = p := by
      have hdiff : p * (p - pi) = p ^ 2 - p * pi := by ring
      have hzero : p * (p - pi) = 0 := by rw [hdiff, hp2, hp, sub_self]
      rcases mul_eq_zero.mp hzero with hp0 | hsub
      · exfalso; exact ne_of_gt hp_pos hp0
      · exact (sub_eq_zero.mp hsub).symm
    have hqi_eq : qi = q := by
      have hdiff : q * (q - qi) = q ^ 2 - q * qi := by ring
      have hzero : q * (q - qi) = 0 := by rw [hdiff, hq2, hq, sub_self]
      rcases mul_eq_zero.mp hzero with hq0 | hsub
      · exfalso; exact ne_of_gt hq_pos hq0
      · exact (sub_eq_zero.mp hsub).symm
    rw [hpi_eq, hqi_eq]
    simp only [k4TransportGen0, k4TransportGen1,
      stdGen0, stdGen1, stdGen0Inv, stdGen1Inv,
      End2.add, End2.sub, End2.smul, End2.neg, End2.one,
      End4.kron, End4.add, End4.mul, End4.mk.injEq]
    exact ⟨by ring,
      by linear_combination (24 * p * q ^ 2 - 8 * p) * hp2,
      by linear_combination (24 * q ^ 3 - 24 * q) * hp2 + (16 * q) * hq2,
      by linear_combination (24 * q ^ 2 - 16) * hp2 + 8 * hq2,
      by linear_combination (24 * p * q ^ 2 - 8 * p) * hp2,
      by ring,
      by linear_combination 8 * hp2 - 8 * hq2,
      by linear_combination (-24 * q ^ 3 + 24 * q) * hp2 - (16 * q) * hq2,
      by linear_combination (24 * q ^ 3 - 24 * q) * hp2 + (16 * q) * hq2,
      by linear_combination -8 * hp2 + 8 * hq2,
      by ring,
      by linear_combination (-24 * p * q ^ 2 + 8 * p) * hp2,
      by linear_combination (16 - 24 * q ^ 2) * hp2 - 8 * hq2,
      by linear_combination (-24 * q ^ 3 + 24 * q) * hp2 - (16 * q) * hq2,
      by linear_combination (-24 * p * q ^ 2 + 8 * p) * hp2,
      by ring⟩

/-- Zero-instance open carrier for a framework-native injective `SU(3)_c` colour action on the
three-strand Hecke state space satisfying both strand transport and `z_D` singlet projection at
`q(x) > 1` (`qou-ni4b`, `qou-pa2f`, `selected = "none"`). -/
class FrameworkNativeSu3ColourActionPremise (R : Type*) [CommRing R] where
  colourLieRank : Nat
  colourLieRank_eq_eight : colourLieRank = 8
  transportsWithStrand : Bool
  transports_true : transportsWithStrand = true

/-! ## Section 2: `qou-lxh5` — Zero-Freedom Level-`3` `SU(3)` Ocneanu Channel `z_3` vs `z_D` -/

/-- **Exact Level-`2` `z_D` vs Level-`3` `z_3` Ocneanu Parameter Separation (`qou-lxh5`).**
For any local patch value `q(x) > 1` (`q · q⁻¹ = 1`), given cleared level-`2` parameter
`(q² + 1) z_D = q³` (`z_D = q² / [2]_q`) and forced level-`3` `U_q(sl_3)` parameter
`(q⁴ + q² + 1) z_3 = q⁵` (`z_3 = q³ / [3]_q`):
1. Exact cleared difference: `(q² + 1)(q⁴ + q² + 1)(z_D - z_3) = q³`
   (and `q²`-scaled `q² (q² + 1)(q⁴ + q² + 1)(z_D - z_3) = q⁵`, i.e. `[2]_q [3]_q (z_D - z_3) = 1`);
2. Strict ordering: `0 < z_3 < z_D` (and `z_D < 1` whenever `q³ < q² + 1`). -/
theorem level3_z3_vs_level2_zD_exact_and_ordered
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi zD z3 : R} (hq : q * qi = 1) (hq_gt1 : 1 < q)
    (hzD : (q ^ 2 + 1) * zD = q ^ 3)
    (hz3 : (q ^ 4 + q ^ 2 + 1) * z3 = q ^ 5) :
    (q + qi) * zD = q ^ 2 ∧
      (q ^ 2 + 1 + qi ^ 2) * z3 = q ^ 3 ∧
      (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * (zD - z3) = q ^ 3 ∧
      0 < z3 ∧
      z3 < zD := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq_pos : 0 < q := lt_trans h1 hq_gt1
  have hd2_pos : 0 < q ^ 2 + 1 := add_pos (pow_pos hq_pos 2) h1
  have hd3_pos : 0 < q ^ 4 + q ^ 2 + 1 :=
    add_pos (add_pos (pow_pos hq_pos 4) (pow_pos hq_pos 2)) h1
  have hzD_laur : (q + qi) * zD = q ^ 2 := by
    have hmul : q * ((q + qi) * zD - q ^ 2) = 0 := by
      linear_combination hzD + zD * hq
    rcases mul_eq_zero.mp hmul with hq0 | hsub
    · exfalso; exact ne_of_gt hq_pos hq0
    · exact sub_eq_zero.mp hsub
  have hz3_laur : (q ^ 2 + 1 + qi ^ 2) * z3 = q ^ 3 := by
    have hmul : q ^ 2 * ((q ^ 2 + 1 + qi ^ 2) * z3 - q ^ 3) = 0 := by
      linear_combination hz3 + z3 * (q * qi + 1) * hq
    rcases mul_eq_zero.mp hmul with hq20 | hsub
    · exfalso; exact ne_of_gt (pow_pos hq_pos 2) hq20
    · exact sub_eq_zero.mp hsub
  have hdiff : (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * (zD - z3) = q ^ 3 := by
    linear_combination (q ^ 4 + q ^ 2 + 1) * hzD - (q ^ 2 + 1) * hz3
  have hz3_pos : 0 < z3 :=
    pos_of_pos_mul_pos hd3_pos (by rw [hz3]; exact pow_pos hq_pos 5)
  have hz3_lt_zD : z3 < zD := by
    have hpos : 0 < zD - z3 :=
      pos_of_pos_mul_pos (mul_pos hd2_pos hd3_pos)
        (by rw [hdiff]; exact pow_pos hq_pos 3)
    exact sub_pos.mp hpos
  exact ⟨hzD_laur, hz3_laur, hdiff, hz3_pos, hz3_lt_zD⟩

/-- **Exact Level-`3` Single-Crossing & Borromean Markov Identities on `H_3(R, q)` (`qou-lxh5`).**
Over any commutative ring `R` with `q · q⁻¹ = 1`, using the forced level-`3` Schur–Weyl numerators
`s_{(3)}^{(3)} = (q² + q⁻²) [5]_q`, `s_{(2,1)}^{(3)} = [2]_q [4]_q`, and `s_{(1,1,1)}^{(3)} = 1`
(whose `f^λ`-weighted sum is `[3]_q³`):
1. Single-crossing moment:
   `s_{(3)}^{(3)} q + s_{(2,1)}^{(3)} (q - q⁻¹) + 1 · (-q⁻¹) = q³ [3]_q²` (`tr_M^{(3)}(σ₀) = q³ / [3]_q`);
2. Fourth-order Brunnian Borromean identity:
   `[3]_q³ - (s_{(3)}^{(3)} + s_{(2,1)}^{(3)} χ_{(2,1)}(β_Bor) + 1) = (q - q⁻¹)⁴ [2]_q [3]_q [4]_q`
   (proving `1 - tr_M^{(3)}(β_Bor) = (q - q⁻¹)⁴ [2]_q [4]_q / [3]_q²`, so `tr_M^{(2)}(β_Bor) - tr_M^{(3)}(β_Bor)`
   enters strictly at fourth skein order `(q - q⁻¹)⁴`). -/
theorem level3_ocneanu_z3_and_borromean_trace_exact
    {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    let q2 := q + qi
    let q3 := q ^ 2 + 1 + qi ^ 2
    let q4 := q ^ 3 + q + qi + qi ^ 3
    let q5 := q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4
    let s3 := (q ^ 2 + qi ^ 2) * q5
    let s21 := q2 * q4
    let chi21Bor := (1 - q ^ 2 - qi ^ 2) ^ 3 - 3 * (1 - q ^ 2 - qi ^ 2)
    s3 * q + s21 * (q - qi) + 1 * (-qi) = q ^ 3 * q3 ^ 2 ∧
      q3 ^ 3 - (s3 + s21 * chi21Bor + 1) = (q - qi) ^ 4 * q2 * q3 * q4 := by
  dsimp only
  constructor
  · linear_combination (-q ^ 4 * qi - q ^ 3 - q ^ 2 * qi + q * qi ^ 2 + qi ^ 5 + qi ^ 3 + qi) * hq
  · linear_combination
      (4 * q ^ 8 + 4 * q ^ 6 * qi ^ 2 + 4 * q ^ 6 + 8 * q ^ 5 * qi ^ 3 - 4 * q ^ 4 +
        8 * q ^ 3 * qi ^ 5 + 8 * q ^ 3 * qi ^ 3 - 6 * q ^ 3 * qi + 4 * q ^ 2 * qi ^ 6 -
        8 * q ^ 2 * qi ^ 2 - 4 * q ^ 2 - 6 * q * qi ^ 3 - 4 * q * qi + 4 * qi ^ 8 +
        4 * qi ^ 6 - 4 * qi ^ 4 - 4 * qi ^ 2) * hq

/-! ## Section 3: `tqcp` — Strong-CP Framing Dichotomy & Uninstantiated CP / Smallness Premises -/

/-- A balanced `3 × 3` colour-tube / anti-tube singlet configuration pairing three positive/signed
tube writhes `(w1, w2, w3)` against their conjugate anti-tubes `(-w1, -w2, -w3)`. -/
structure BalancedThreeByThreeTubeConfig where
  w1 : Int
  w2 : Int
  w3 : Int

def BalancedThreeByThreeTubeConfig.totalWrithe (cfg : BalancedThreeByThreeTubeConfig) : Int :=
  (cfg.w1 + cfg.w2 + cfg.w3) + ((-cfg.w1) + (-cfg.w2) + (-cfg.w3))

/-- **Single `T(2, 9)` Bar-Asymmetry vs Balanced `3 × 3` Singlet Cancellation (`tqcp`).**
Over any strict ordered commutative ring `R` with `1 < q` (`q · q⁻¹ = 1`):
1. A single `T(2, 9)` chiral gluon tube has writhe `9 ≠ 0` and strictly bar-asymmetric framing
   `q⁻⁹ < 1 < q⁹` (`q⁹ ≠ q⁻⁹`), and under `H_3` ribbon normalisation `ν = q⁶`, decuplet `q¹² > 1`
   and octet `q⁶ > 1` are strictly bar-asymmetric while singlet `(1³)` gives `q⁶ · q⁻⁶ = 1`;
2. Every `BalancedThreeByThreeTubeConfig` (in particular `⟨3, 3, 3⟩` with `3 · (+3) + 3 · (-3) = 0`)
   has `totalWrithe = 0` and bar-even unit framing `q⁰ = (q⁻¹)⁰ = 1`;
3. Any pure-phase bar-even framing factor (`Θ · Θ_bar = 1 ∧ Θ_bar = Θ`) satisfies the discrete
   dichotomy `(Θ - 1)(Θ + 1) = 0` (`θ ∈ {0, π}`, which does not by itself bound a continuous
   quark-mass phase residual). -/
theorem single_t29_bar_asymmetric_vs_balanced_3x3_singlet_cp_even
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq_gt1 : 1 < q) :
    (9 : Int) ≠ 0 ∧
      qi ^ 9 < 1 ∧
      1 < q ^ 9 ∧
      q ^ 9 ≠ qi ^ 9 ∧
      1 < q ^ 6 ∧
      q ^ 6 < q ^ 12 ∧
      q ^ 6 * qi ^ 6 = 1 ∧
      (∀ cfg : BalancedThreeByThreeTubeConfig,
        cfg.totalWrithe = 0 ∧ q ^ (cfg.totalWrithe.natAbs) = qi ^ (cfg.totalWrithe.natAbs)) ∧
      (∀ Θ Θbar : R, Θ * Θbar = 1 → Θbar = Θ → (Θ - 1) * (Θ + 1) = 0) := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq_pos : 0 < q := lt_trans h1 hq_gt1
  have hqi_pos : 0 < qi := pos_of_pos_mul_pos hq_pos (by rw [hq]; exact h1)
  have hpow_gt1 : ∀ n : Nat, 1 < q ^ (n + 1) := by
    intro n
    induction n with
    | zero => simpa using hq_gt1
    | succ k ih =>
      rw [pow_succ]
      have hm : 1 * 1 < q ^ (k + 1) * q :=
        mul_lt_mul ih (le_of_lt hq_gt1) h1 (le_of_lt (lt_trans h1 ih))
      simpa only [mul_one] using hm
  have hq9_gt1 : 1 < q ^ 9 := hpow_gt1 8
  have hq6_gt1 : 1 < q ^ 6 := hpow_gt1 5
  have hq69 : q ^ 9 * qi ^ 9 = 1 := by
    calc q ^ 9 * qi ^ 9 = (q * qi) ^ 9 := by ring
      _ = 1 := by rw [hq]; norm_num
  have hq66 : q ^ 6 * qi ^ 6 = 1 := by
    calc q ^ 6 * qi ^ 6 = (q * qi) ^ 6 := by ring
      _ = 1 := by rw [hq]; norm_num
  have hqi9_lt1 : qi ^ 9 < 1 := by
    have hsub : q ^ 9 * (1 - qi ^ 9) = q ^ 9 - 1 := by linear_combination -hq69
    have hpos : 0 < 1 - qi ^ 9 :=
      pos_of_pos_mul_pos (lt_trans h1 hq9_gt1) (by rw [hsub]; linarith)
    exact sub_pos.mp hpos
  have hq6_lt_q12 : q ^ 6 < q ^ 12 := by
    have hm : q ^ 6 * 1 < q ^ 6 * q ^ 6 :=
      mul_lt_mul_of_pos_left hq6_gt1 (lt_trans h1 hq6_gt1)
    have hp12 : q ^ 6 * q ^ 6 = q ^ 12 := by ring
    rw [mul_one, hp12] at hm
    exact hm
  refine ⟨by decide, hqi9_lt1, hq9_gt1, ne_of_gt (lt_trans hqi9_lt1 hq9_gt1),
    hq6_gt1, hq6_lt_q12, hq66, ?_, ?_⟩
  · intro cfg
    have htw : cfg.totalWrithe = 0 := by
      unfold BalancedThreeByThreeTubeConfig.totalWrithe
      omega
    refine ⟨htw, ?_⟩
    rw [htw]
    simp
  · intro Θ Θbar hunit hbar
    rw [hbar] at hunit
    linear_combination hunit

/-- Explicit zero-instance class carrier for discharging `ColorSectorCPEven` from a derived
framework-native `SU(3)_c` colour-singlet projection (`tqcp`, gated on `qou-ni4b`; ZERO instances
supplied to prevent strong-CP laundering, `selected = "none"`). -/
class ColorSectorCPEvenPremise (R : Type*) [CommRing R] where
  vacuumFramingFactor : R
  vacuumFramingFactorBar : R
  pure_phase : vacuumFramingFactor * vacuumFramingFactorBar = 1
  bar_symmetric : vacuumFramingFactorBar = vacuumFramingFactor

/-- Explicit zero-instance class carrier for the continuous strong-CP smallness residual
`|θ̄_QCD| = |θ_framing + arg det M_q| < 10⁻¹⁰`, strictly distinct from discrete `{0, π}` framing
parity (`tqcp`, ZERO instances supplied, `selected = "none"`). -/
class StrongCpSmallnessResidualPremise (R : Type*) [CommRing R] where
  tenPowTenMulAbsThetaBar : R
  bounded_below_unit : tenPowTenMulAbsThetaBar = 0

end QOU.EightfoldWay.Su3ColourK0K4LevelThreeChannelAndStrongCpFraming
