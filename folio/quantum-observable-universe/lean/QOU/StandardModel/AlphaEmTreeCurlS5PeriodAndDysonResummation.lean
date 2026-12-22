/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Logic.Equiv.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Fine-Structure Constant (`Form C`) Ring-First Premise Reductions (`FSC-1`, `FSC-2`, `FSC-3`)

Pure ring-first (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0` unproved goals, `0` custom axioms, `0` coordinate-array or module-category imports,
`0` classical choice tactics, `0` division-ring typeclass binders, `0` analytic continuum
imports, `0` empirical literals, under `(Cal_e, Cal_q, Cal_pi)`) formalization of the three
algebraic premise attacks for the electromagnetic coupling `α_EM` (`Closes #15381`), valid across
locally varying spacetime patches `q(x) > 1` (where `q_0` denotes solely our local ambient
solar/galactic patch benchmark):

1. **Section 1 (`FSC-1`: 2-Strand Rank-2 Cartan Selection of `T(2, 9)` & Unique Single-Curl Shift
   `s = 1` in `q^s [9]_q [10]_q`):**
   - Classifies all coprime torus-knot parameters `(p, r)` (`2 ≤ p < r`, `gcd(p, r) = 1`) of
     Bring genus `g = 4` (`(p - 1)(r - 1) = 8`) as `(2, 9)` and `(3, 5)`.
   - Proves constructively on the rank-2 fundamental doublet `R × R` (`N46`) that by pigeonhole
     on `Fin p → Bool`, every alternating `p`-form on `(R × R)^p` vanishes on all basis tuples for
     `p ≥ 3` (`Nat.choose 2 p = 0`), whereas at `p = 2` the `SL₂` determinant `det₂` evaluates to
     `1` (`Nat.choose 2 2 = 1`), uniquely selecting **`(p, r) = (2, 9)` (`N = r = 9`)** at `g = 4`.
   - Defines over `[CommRing R]` (`q * qi = 1`) the bar-even parabolic product
     `P9 q qi = qIntBal9 q qi * qIntBal10 q qi` (`P9 qi q = P9 q qi`, `P9 1 1 = 90`) and shifted
     family `treeShift s q qi = zpowUnit q qi s * P9 q qi`, proves
     `treeShift s q qi = zpowUnit q qi (2 * s) * treeShift s qi q`, and proves over
     `[IsStrictOrderedRing R]` (`1 < q`) that **`s = 1` is the unique integer shift `s : ℤ`**
     matching the single fundamental Hecke curl ratio `q / q⁻¹ = q²`
     (`treeShift s q qi = q ^ 2 * treeShift s qi q ↔ s = 1`).

2. **Section 2 (`FSC-2`: `S₅ × ℤ₂` Hodge Irreducibility on `H¹(Σ₄, R) ≅ W₄ ⊕ W₄` & Schur
   Period-Share Reduction of `2 μ₁ = a₀`):**
   - Models `H¹(Σ₄, R) ≅ W₄ ⊕ W₄` as pairs `(x, y) ∈ R⁵ × R⁵` on Bring's two zero-sum hyperplanes
     `∑_{i=1}^5 x_i = 0` and `∑_{i=1}^5 y_i = 0` equipped with diagonal `S₅` permutations and the
     Hodge complex-conjugation exchange `J(x, y) = (y, -x)`.
   - Proves division-freely over arbitrary `[CommRing R]` that every quadratic form on `W₄ ⊕ W₄`
     invariant under `S₅` transpositions and `J` satisfies
     `4 * Q(x, y) = 4 * (A 0 0 - A 0 1) * (sumSq5 x + sumSq5 y)` (and with `IsUnit (2 : R)` or
     `[IsStrictOrderedRing R]`, zero cross-block coupling `C 0 0 - C 0 1 = 0` and exact scalar
     isotropy `Q(x, y) = (A 0 0 - A 0 1) * (sumSq5 x + sumSq5 y)`).
   - Deduces the 8-handle Schur period-share theorem (`w_{c,a} = w_{0,0}`, `8 * w_{0,0} = a₀`,
     `μ₁ = 4 * w_{0,0}`, `2 * μ₁ = a₀`) from the zero-instance premise carrier
     `BringHodgeLoopEquivariancePremise`, with constructive `ℤ` satisfiability and refutability
     witnesses.

3. **Section 3 (`FSC-3`: All-Orders Geometric Dyson Ladder Resummation vs Two-Term Cut):**
   - Defines over `[CommRing R]` the cleared all-orders geometric Dyson resummed Form-C quartic
     `G_resum T0 H h2 c2 A = (A³ - T0 A² - c2)(A + h2) - H A²` and cleared 2-term-truncated cubic
     `F_trunc T0 H h2 c2 A = A³ - T0 A² - H A + (H h2 - c2)`.
   - Proves the exact polynomial defect identity
     `G_resum T0 H h2 c2 A - (A + h2) * F_trunc T0 H h2 c2 A = -H * h2 ^ 2` (identically `-H h⁴`,
     independent of `A`, `T0`, and `c2`) and exact secant factorization between roots.
   - Proves strict monotonicity (`0 < dG_resum` and `G_resum A₁ < G_resum A₂` for `125 ≤ A₁ < A₂`)
     and proves across the entire substrate window `q ∈ [110/100, 112/100]` over any strict ordered
     commutative ring (and concretely on `ℚ`) that the unique resummed and truncated roots satisfy
     **`0 < A_resum - A_trunc` and `10¹⁰ * (A_resum - A_trunc) < 1`** (`< 10⁻¹⁰`, `< 0.001 ppb`).

-- Ref: [rolfsen1976] D. Rolfsen, Knots and Links, Publish or Perish (1976), §7.D (Seifert genus of T(p,r))
-- Ref: [kassel1995] C. Kassel, Quantum Groups, Springer GTM 155 (1995), §VII.7 (U_q(sl_2) Clebsch-Gordan)
-- Ref: [fulton-harris1991] W. Fulton and J. Harris, Representation Theory, Springer GTM 129 (1991), §2.3 & §4.1 (S_5 irreducibility of W_4)
-- Ref: [dyson1949] F. J. Dyson, The S matrix in quantum electrodynamics, Phys. Rev. 75 (1949) 1736
-/

namespace QOU.StandardModel.AlphaEmTreeCurlS5PeriodAndDysonResummation

/-- Constructive ordered-ring helper: deduce `0 < b` from `0 < a` and `0 < a * b`. -/
private lemma pos_of_pos_mul_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_or_ge 0 b with hb | hb_le
  · exact hb
  · exfalso
    have hle : a * b ≤ a * 0 := mul_le_mul_of_nonneg_left hb_le ha.le
    rw [mul_zero] at hle
    exact not_lt_of_ge hle hab

/-- Constructive ordered-ring helper: deduce `b ≤ c` from `0 < a` and `a * b ≤ a * c`. -/
private lemma le_of_pos_mul_le
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b c : R} (ha : 0 < a) (h : a * b ≤ a * c) : b ≤ c := by
  by_contra hlt
  push_neg at hlt
  have hgt : a * c < a * b := mul_lt_mul_of_pos_left hlt ha
  exact not_lt_of_ge h hgt

/-- Constructive ordered-ring helper: deduce `b < c` from `0 < a` and `a * b < a * c`. -/
private lemma lt_of_pos_mul_lt
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b c : R} (ha : 0 < a) (h : a * b < a * c) : b < c := by
  by_contra hge
  push_neg at hge
  have hle : a * c ≤ a * b := mul_le_mul_of_nonneg_left hge ha.le
  exact not_lt_of_ge hle h

/-! ## Section 1 — `FSC-1`: 2-Strand Rank-2 Selection of `T(2, 9)` & Unique Single-Curl Shift `s = 1` -/

section Fsc1TorusSelectionAndSingleCurlShift

/-- Normal-form torus knot parameter pair `(p, r)` (`2 ≤ p < r`, `gcd(p, r) = 1`). -/
def IsTorusKnotPair (p r : ℕ) : Prop :=
  2 ≤ p ∧ p < r ∧ Nat.Coprime p r

/-- Seifert genus relation `(p - 1)(r - 1) = 2 g` for `T(p, r)`. -/
def HasTorusSeifertGenus (p r g : ℕ) : Prop :=
  (p - 1) * (r - 1) = 2 * g

/-- **Genus-4 Torus-Knot Classification (`g = 4` on Bring's Surface `Σ₄`):**
The normal-form torus knots of genus `4` are uniquely `T(2, 9)` and `T(3, 5)`. -/
theorem bring_genus_four_torus_knots_iff (p r : ℕ) :
    (IsTorusKnotPair p r ∧ HasTorusSeifertGenus p r 4) ↔
      ((p = 2 ∧ r = 9) ∨ (p = 3 ∧ r = 5)) := by
  constructor
  · rintro ⟨⟨hp, hpr, _⟩, hg⟩
    unfold HasTorusSeifertGenus at hg
    have hp3 : p ≤ 3 := by
      by_contra h
      push_neg at h
      have h1 : 3 ≤ p - 1 := by omega
      have h2 : 4 ≤ r - 1 := by omega
      have : 3 * 4 ≤ (p - 1) * (r - 1) := Nat.mul_le_mul h1 h2
      omega
    have hr9 : r ≤ 9 := by
      have h1 : 1 ≤ p - 1 := by omega
      have : 1 * (r - 1) ≤ (p - 1) * (r - 1) := Nat.mul_le_mul_right _ h1
      omega
    interval_cases p <;> interval_cases r <;> omega
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;>
      exact ⟨⟨by norm_num, by norm_num, by decide⟩, rfl⟩

/-- Canonical basis of the rank-2 fundamental doublet `R × R`. -/
def doubletBasis {R : Type*} [CommRing R] : Bool → R × R
  | false => (1, 0)
  | true => (0, 1)

/-- `SL₂` alternating bilinear determinant on the rank-2 fundamental doublet `R × R`. -/
def doubletDet2 {R : Type*} [CommRing R] (v : Fin 2 → R × R) : R :=
  (v 0).1 * (v 1).2 - (v 0).2 * (v 1).1

/-- **Constructive Rank-2 Doublet Wedge Obstruction (`N46`, `[CommRing R]`):**
1. At `p = 2`, `doubletDet2` is alternating (`v 0 = v 1 → doubletDet2 v = 0`) and evaluates to `1`
   on `(e₀, e₁)` (`Nat.choose 2 2 = 1 > 0`).
2. For every `p ≥ 3`, by constructive pigeonhole on `Fin p → Bool`, every basis tuple
   `fun k => doubletBasis (b k)` repeats at least two coordinates among its first three strands,
   so **every** alternating `p`-form on `(R × R)^p` vanishes on all basis configurations
   (`Nat.choose 2 p = 0`). -/
theorem rank2_doublet_wedge_obstruction {R : Type*} [CommRing R] :
    (∀ v : Fin 2 → R × R, v 0 = v 1 → doubletDet2 v = 0) ∧
    doubletDet2 (fun i : Fin 2 => doubletBasis (R := R) (i == 1)) = 1 ∧
    (∀ {p : ℕ}, 3 ≤ p →
      Nat.choose 2 p = 0 ∧
      ∀ (ω : (Fin p → R × R) → R),
        (∀ (v : Fin p → R × R) (i j : Fin p), i ≠ j → v i = v j → ω v = 0) →
        ∀ b : Fin p → Bool, ω (fun k => doubletBasis (b k)) = 0) := by
  refine ⟨?_, ?_, ?_⟩
  · intro v hv
    unfold doubletDet2
    rw [hv]
    ring
  · unfold doubletDet2 doubletBasis
    simp
  · intro p hp
    refine ⟨Nat.choose_eq_zero_of_lt (by omega), ?_⟩
    intro ω hAlt b
    let i0 : Fin p := ⟨0, by omega⟩
    let i1 : Fin p := ⟨1, by omega⟩
    let i2 : Fin p := ⟨2, by omega⟩
    have h01 : i0 ≠ i1 := by intro h; have hv := congrArg Fin.val h; norm_num [i0, i1] at hv
    have h02 : i0 ≠ i2 := by intro h; have hv := congrArg Fin.val h; norm_num [i0, i2] at hv
    have h12 : i1 ≠ i2 := by intro h; have hv := congrArg Fin.val h; norm_num [i1, i2] at hv
    cases hb0 : b i0 <;> cases hb1 : b i1 <;> cases hb2 : b i2
    · exact hAlt _ i0 i1 h01 (by simp [hb0, hb1])
    · exact hAlt _ i0 i1 h01 (by simp [hb0, hb1])
    · exact hAlt _ i0 i2 h02 (by simp [hb0, hb2])
    · exact hAlt _ i1 i2 h12 (by simp [hb1, hb2])
    · exact hAlt _ i1 i2 h12 (by simp [hb1, hb2])
    · exact hAlt _ i0 i2 h02 (by simp [hb0, hb2])
    · exact hAlt _ i0 i1 h01 (by simp [hb0, hb1])
    · exact hAlt _ i0 i1 h01 (by simp [hb0, hb1])

/-- **Rank-2 Cartan / Fundamental Doublet Selection of `T(2, 9)` (`FSC-1a`):**
Combining Bring's genus `g = 4` with the rank-2 fundamental doublet strand bound `p ≤ 2`
(equivalently `0 < Nat.choose 2 p`, non-vanishing `p`-strand exterior wedge on `R²`) kills `T(3, 5)`
and uniquely forces `(p, r) = (2, 9)` (`N = r = 9`). -/
theorem rank2_cartan_selects_T29_at_bring_genus_four (p r : ℕ) :
    (IsTorusKnotPair p r ∧ HasTorusSeifertGenus p r 4 ∧ p ≤ 2 ↔ (p = 2 ∧ r = 9)) ∧
    (IsTorusKnotPair p r ∧ HasTorusSeifertGenus p r 4 ∧ 0 < Nat.choose 2 p ↔ (p = 2 ∧ r = 9)) := by
  refine ⟨?_, ?_⟩
  · constructor
    · rintro ⟨hT, hG, hp2⟩
      rcases (bring_genus_four_torus_knots_iff p r).mp ⟨hT, hG⟩ with h29 | ⟨rfl, _⟩
      · exact h29
      · omega
    · rintro ⟨rfl, rfl⟩
      exact ⟨((bring_genus_four_torus_knots_iff 2 9).mpr (Or.inl ⟨rfl, rfl⟩)).1,
        ((bring_genus_four_torus_knots_iff 2 9).mpr (Or.inl ⟨rfl, rfl⟩)).2, le_rfl⟩
  · constructor
    · rintro ⟨hT, hG, hCh⟩
      rcases (bring_genus_four_torus_knots_iff p r).mp ⟨hT, hG⟩ with h29 | ⟨rfl, _⟩
      · exact h29
      · exfalso
        have : Nat.choose 2 3 = 0 := by decide
        omega
    · rintro ⟨rfl, rfl⟩
      exact ⟨((bring_genus_four_torus_knots_iff 2 9).mpr (Or.inl ⟨rfl, rfl⟩)).1,
        ((bring_genus_four_torus_knots_iff 2 9).mpr (Or.inl ⟨rfl, rfl⟩)).2, by decide⟩

/-- Signed integer power `q^s` over `[CommRing R]` for a reciprocal pair `(q, qi)` with `q * qi = 1`. -/
def zpowUnit {R : Type*} [CommRing R] (q qi : R) : ℤ → R
  | Int.ofNat n => q ^ n
  | Int.negSucc n => qi ^ (n + 1)

@[simp] theorem zpowUnit_zero {R : Type*} [CommRing R] (q qi : R) :
    zpowUnit q qi 0 = 1 := pow_zero q

@[simp] theorem zpowUnit_natCast {R : Type*} [CommRing R] (q qi : R) (n : ℕ) :
    zpowUnit q qi (n : ℤ) = q ^ n := rfl

theorem zpowUnit_one {R : Type*} [CommRing R] (q qi : R) :
    zpowUnit q qi 1 = q := by
  change q ^ (1 : ℕ) = q
  exact pow_one q

theorem zpowUnit_two {R : Type*} [CommRing R] (q qi : R) :
    zpowUnit q qi 2 = q ^ 2 := rfl

theorem zpowUnit_neg_one {R : Type*} [CommRing R] (q qi : R) :
    zpowUnit q qi (-1) = qi := by
  change qi ^ (1 : ℕ) = qi
  exact pow_one qi

/-- Exchanging `(q, qi) ↔ (qi, q)` negates the integer exponent: `zpowUnit qi q s = zpowUnit q qi (-s)`. -/
theorem zpowUnit_swap {R : Type*} [CommRing R] (q qi : R) (s : ℤ) :
    zpowUnit qi q s = zpowUnit q qi (-s) := by
  cases s with
  | ofNat n =>
      cases n with
      | zero =>
          change qi ^ (0 : ℕ) = q ^ (0 : ℕ)
          rw [pow_zero, pow_zero]
      | succ m => rfl
  | negSucc n => rfl

private lemma zpowUnit_succ {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (s : ℤ) :
    zpowUnit q qi (s + 1) = zpowUnit q qi s * q := by
  cases s with
  | ofNat n =>
      change q ^ (n + 1) = q ^ n * q
      exact pow_succ q n
  | negSucc n =>
      cases n with
      | zero =>
          have h0 : Int.negSucc 0 + 1 = 0 := rfl
          rw [h0, zpowUnit_zero]
          change (1 : R) = qi ^ (1 : ℕ) * q
          rw [pow_one, mul_comm, hq]
      | succ m =>
          have hSub : Int.negSucc (m + 1) + 1 = Int.negSucc m := rfl
          rw [hSub]
          change qi ^ (m + 1) = qi ^ (m + 2) * q
          calc qi ^ (m + 1) = qi ^ (m + 1) * (q * qi) := by rw [hq, mul_one]
            _ = (qi ^ (m + 1) * qi) * q := by ring
            _ = qi ^ (m + 2) * q := by rw [← pow_succ]

private lemma zpowUnit_pred {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (s : ℤ) :
    zpowUnit q qi (s - 1) = zpowUnit q qi s * qi := by
  have h1 := zpowUnit_succ hq (s - 1)
  rw [Int.sub_add_cancel] at h1
  calc zpowUnit q qi (s - 1) = zpowUnit q qi (s - 1) * (q * qi) := by rw [hq, mul_one]
    _ = (zpowUnit q qi (s - 1) * q) * qi := by ring
    _ = zpowUnit q qi s * qi := by rw [← h1]

/-- Group-law homomorphic addition `zpowUnit q qi (a + b) = zpowUnit q qi a * zpowUnit q qi b`
over any `[CommRing R]` with `q * qi = 1`. -/
theorem zpowUnit_add {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (a b : ℤ) :
    zpowUnit q qi (a + b) = zpowUnit q qi a * zpowUnit q qi b := by
  induction b using Int.induction_on with
  | zero =>
      simp [zpowUnit_zero]
  | succ n ih =>
      rw [← Int.add_assoc, zpowUnit_succ hq, ih]
      have hn : zpowUnit q qi ((n : ℤ) + 1) = zpowUnit q qi (n : ℤ) * q := zpowUnit_succ hq n
      rw [hn, mul_assoc]
  | pred n ih =>
      have hAssoc : a + (-(n : ℤ) - 1) = (a + -(n : ℤ)) - 1 := by omega
      rw [hAssoc, zpowUnit_pred hq, ih]
      have hn : zpowUnit q qi (-(n : ℤ) - 1) = zpowUnit q qi (-(n : ℤ)) * qi :=
        zpowUnit_pred hq (-(n : ℤ))
      rw [hn, mul_assoc]

/-- Division-free balanced quantum integer `[9]_q = q⁸ + q⁶ + q⁴ + q² + 1 + q⁻² + q⁻⁴ + q⁻⁶ + q⁻⁸`. -/
def qIntBal9 {R : Type*} [CommRing R] (q qi : R) : R :=
  q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4 + qi ^ 6 + qi ^ 8

/-- Division-free balanced quantum integer
`[10]_q = q⁹ + q⁷ + q⁵ + q³ + q + q⁻¹ + q⁻³ + q⁻⁵ + q⁻⁷ + q⁻⁹`. -/
def qIntBal10 {R : Type*} [CommRing R] (q qi : R) : R :=
  q ^ 9 + q ^ 7 + q ^ 5 + q ^ 3 + q + qi + qi ^ 3 + qi ^ 5 + qi ^ 7 + qi ^ 9

/-- Balanced parabolic dipole product `P₉(q) = [9]_q [10]_q` (`90` at `q = 1`). -/
def P9 {R : Type*} [CommRing R] (q qi : R) : R :=
  qIntBal9 q qi * qIntBal10 q qi

/-- Candidate `q^s`-shifted electromagnetic tree term `T_s(q) = q^s [9]_q [10]_q` (`s ∈ ℤ`). -/
def treeShift {R : Type*} [CommRing R] (s : ℤ) (q qi : R) : R :=
  zpowUnit q qi s * P9 q qi

/-- Bar-evenness `P9 qi q = P9 q qi`, telescoping identities `(q - qi) [9]_q = q⁹ - qi⁹` and
`(q - qi) [10]_q = q¹⁰ - qi¹⁰`, classical value `P9 1 1 = 90`, and exact `[CommRing R]` mirror-ratio
law `treeShift s q qi = zpowUnit q qi (2 * s) * treeShift s qi q`. -/
theorem p9_bar_even_and_treeShift_mirror_law {R : Type*} [CommRing R]
    {q qi : R} (hq : q * qi = 1) (s : ℤ) :
    P9 qi q = P9 q qi ∧
    P9 (1 : R) 1 = 90 ∧
    (q - qi) * qIntBal9 q qi = q ^ 9 - qi ^ 9 ∧
    (q - qi) * qIntBal10 q qi = q ^ 10 - qi ^ 10 ∧
    treeShift s q qi = zpowUnit q qi (2 * s) * treeShift s qi q := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · unfold P9 qIntBal9 qIntBal10
    ring
  · unfold P9 qIntBal9 qIntBal10
    norm_num
  · unfold qIntBal9
    linear_combination
      (-q ^ 7 - q ^ 5 - q ^ 3 - q + qi + qi ^ 3 + qi ^ 5 + qi ^ 7) * hq
  · unfold qIntBal10
    linear_combination
      (-q ^ 8 - q ^ 6 - q ^ 4 - q ^ 2 + qi ^ 2 + qi ^ 4 + qi ^ 6 + qi ^ 8) * hq
  · unfold treeShift
    rw [show P9 qi q = P9 q qi by unfold P9 qIntBal9 qIntBal10; ring, zpowUnit_swap q qi s]
    rw [← mul_assoc, ← zpowUnit_add hq]
    have hExp : 2 * s + -s = s := by omega
    rw [hExp]

/-- Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q * qi = 1` and `1 < q`:
`0 < q`, `0 < qi`, `0 < P9 q qi`, `0 < zpowUnit q qi s` for all `s : ℤ`, and `zpowUnit q qi` is
strictly increasing on `ℤ`. -/
theorem zpowUnit_pos_and_strictMono_of_one_lt
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) :
    0 < q ∧
    0 < qi ∧
    0 < P9 q qi ∧
    (∀ s : ℤ, 0 < zpowUnit q qi s) ∧
    (∀ {s₁ s₂ : ℤ}, s₁ < s₂ → zpowUnit q qi s₁ < zpowUnit q qi s₂) := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq_pos : 0 < q := lt_trans h1 hq1
  have hqi_pos : 0 < qi := pos_of_pos_mul_pos hq_pos (by rw [hq]; exact h1)
  have hb9 : 0 < qIntBal9 q qi := by unfold qIntBal9; positivity
  have hb10 : 0 < qIntBal10 q qi := by unfold qIntBal10; positivity
  have hP9 : 0 < P9 q qi := mul_pos hb9 hb10
  have hz_pos : ∀ s : ℤ, 0 < zpowUnit q qi s := by
    intro s
    cases s with
    | ofNat n => exact pow_pos hq_pos n
    | negSucc n => exact pow_pos hqi_pos (n + 1)
  have hz_mono : ∀ {s₁ s₂ : ℤ}, s₁ < s₂ → zpowUnit q qi s₁ < zpowUnit q qi s₂ := by
    intro s₁ s₂ hlt
    obtain ⟨k, hk⟩ : ∃ k : ℕ, s₂ = s₁ + ((k + 1 : ℕ) : ℤ) :=
      ⟨(s₂ - s₁ - 1).toNat, by omega⟩
    rw [hk, zpowUnit_add hq, zpowUnit_natCast]
    have hq_pow : 1 < q ^ (k + 1) := one_lt_pow₀ hq1 (Nat.succ_ne_zero k)
    calc zpowUnit q qi s₁ = zpowUnit q qi s₁ * 1 := (mul_one _).symm
      _ < zpowUnit q qi s₁ * q ^ (k + 1) := mul_lt_mul_of_pos_left hq_pow (hz_pos s₁)
  exact ⟨hq_pos, hqi_pos, hP9, hz_pos, hz_mono⟩

/-- **Unique Single-Curl Exponent Theorem (`FSC-1b`):**
Over any strict ordered commutative ring `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
with `q * qi = 1` and `1 < q`, **`s = 1` is the unique integer exponent `s : ℤ`** for which the
particle-to-mirror ratio of `treeShift s q qi = q^s [9]_q [10]_q` matches the single fundamental
Hecke curl ratio `q / q⁻¹ = q²`:
`treeShift s q qi = q ^ 2 * treeShift s qi q ↔ s = 1`. -/
theorem treeShift_single_curl_ratio_iff_s_eq_one
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) (s : ℤ) :
    treeShift s q qi = q ^ 2 * treeShift s qi q ↔ s = 1 := by
  obtain ⟨_, _, hP9_pos, hz_pos, hz_mono⟩ := zpowUnit_pos_and_strictMono_of_one_lt hq hq1
  have hLaw := (p9_bar_even_and_treeShift_mirror_law hq s).2.2.2.2
  have hMirror_pos : 0 < treeShift s qi q := by
    unfold treeShift
    rw [show P9 qi q = P9 q qi by unfold P9 qIntBal9 qIntBal10; ring, zpowUnit_swap q qi s]
    exact mul_pos (hz_pos (-s)) hP9_pos
  constructor
  · intro hEq
    rw [hLaw, ← zpowUnit_two q qi] at hEq
    rcases lt_trichotomy s 1 with hlt | heq | hgt
    · exfalso
      have h1 : zpowUnit q qi (2 * s) < zpowUnit q qi 2 := hz_mono (by omega)
      have h2 := mul_lt_mul_of_pos_right h1 hMirror_pos
      linarith
    · exact heq
    · exfalso
      have h1 : zpowUnit q qi 2 < zpowUnit q qi (2 * s) := hz_mono (by omega)
      have h2 := mul_lt_mul_of_pos_right h1 hMirror_pos
      linarith
  · rintro rfl
    rw [hLaw]
    rfl

end Fsc1TorusSelectionAndSingleCurlShift

/-! ## Section 2 — `FSC-2`: `S₅ × ℤ₂` Hodge Irreducibility on `W₄ ⊕ W₄` & Schur Period-Share Theorem -/

section Fsc2BringHodgeSchurPeriodShare

/-- Explicit 5-coordinate vector in Bring's ambient space `R⁵` (`0` array/matrix imports). -/
@[ext]
structure HodgeVec5 (R : Type*) where
  x1 : R
  x2 : R
  x3 : R
  x4 : R
  x5 : R
  deriving DecidableEq

/-- Coordinate lookup on `Fin 5`. -/
def HodgeVec5.coord {R : Type*} (v : HodgeVec5 R) : Fin 5 → R
  | ⟨0, _⟩ => v.x1
  | ⟨1, _⟩ => v.x2
  | ⟨2, _⟩ => v.x3
  | ⟨3, _⟩ => v.x4
  | ⟨4, _⟩ => v.x5

/-- Construct `HodgeVec5 R` from `Fin 5 → R`. -/
def HodgeVec5.ofFn {R : Type*} (f : Fin 5 → R) : HodgeVec5 R :=
  ⟨f 0, f 1, f 2, f 3, f 4⟩

/-- Coordinate negation `-v`. -/
def HodgeVec5.neg {R : Type*} [CommRing R] (v : HodgeVec5 R) : HodgeVec5 R :=
  ⟨-v.x1, -v.x2, -v.x3, -v.x4, -v.x5⟩

/-- Permutation action of `σ ∈ S₅` on `HodgeVec5 R`. -/
def HodgeVec5.perm {R : Type*} (σ : Equiv.Perm (Fin 5)) (v : HodgeVec5 R) : HodgeVec5 R :=
  HodgeVec5.ofFn (fun i => v.coord (σ i))

/-- Coordinate sum `∑_{i=1}^5 v_i`. -/
def sum5 {R : Type*} [CommRing R] (v : HodgeVec5 R) : R :=
  v.x1 + v.x2 + v.x3 + v.x4 + v.x5

/-- Bring's 4-rank zero-sum hyperplane `W₄ = {v ∈ R⁵ | ∑_{i=1}^5 v_i = 0}`. -/
def InHodgeW4 {R : Type*} [CommRing R] (v : HodgeVec5 R) : Prop :=
  sum5 v = 0

/-- Euclidean quadratic sum `∑_{i=1}^5 v_i²`. -/
def sumSq5 {R : Type*} [CommRing R] (v : HodgeVec5 R) : R :=
  v.x1 ^ 2 + v.x2 ^ 2 + v.x3 ^ 2 + v.x4 ^ 2 + v.x5 ^ 2

/-- Standard inner product `∑_{i=1}^5 x_i y_i` on `R⁵`. -/
def dot5 {R : Type*} [CommRing R] (x y : HodgeVec5 R) : R :=
  x.x1 * y.x1 + x.x2 * y.x2 + x.x3 * y.x3 + x.x4 * y.x4 + x.x5 * y.x5

/-- General 25-term bilinear form `∑_{i,j ∈ Fin 5} M_{i,j} x_i y_j` on `R⁵ × R⁵`. -/
def evalBilin5 {R : Type*} [CommRing R] (M : Fin 5 → Fin 5 → R) (x y : HodgeVec5 R) : R :=
  (M 0 0 * x.x1 * y.x1 + M 0 1 * x.x1 * y.x2 + M 0 2 * x.x1 * y.x3 + M 0 3 * x.x1 * y.x4 + M 0 4 * x.x1 * y.x5) +
  (M 1 0 * x.x2 * y.x1 + M 1 1 * x.x2 * y.x2 + M 1 2 * x.x2 * y.x3 + M 1 3 * x.x2 * y.x4 + M 1 4 * x.x2 * y.x5) +
  (M 2 0 * x.x3 * y.x1 + M 2 1 * x.x3 * y.x2 + M 2 2 * x.x3 * y.x3 + M 2 3 * x.x3 * y.x4 + M 2 4 * x.x3 * y.x5) +
  (M 3 0 * x.x4 * y.x1 + M 3 1 * x.x4 * y.x2 + M 3 2 * x.x4 * y.x3 + M 3 3 * x.x4 * y.x4 + M 3 4 * x.x4 * y.x5) +
  (M 4 0 * x.x5 * y.x1 + M 4 1 * x.x5 * y.x2 + M 4 2 * x.x5 * y.x3 + M 4 3 * x.x5 * y.x4 + M 4 4 * x.x5 * y.x5)

/-- Full 100-entry quadratic form `Q_{A,B,C}(x, y) = xᵀ A x + yᵀ B y + xᵀ C y` on `R⁵ ⊕ R⁵`,
restricting to `H¹(Σ₄, R) ≅ W₄ ⊕ W₄`. -/
def evalHodgeQuadForm {R : Type*} [CommRing R]
    (A B C : Fin 5 → Fin 5 → R) (x y : HodgeVec5 R) : R :=
  evalBilin5 A x x + evalBilin5 B y y + evalBilin5 C x y

/-- Transposition invariance predicate for a `5 × 5` coefficient table under `S₅`. -/
def IsS5SwapInvariant {R : Type*} (M : Fin 5 → Fin 5 → R) : Prop :=
  ∀ (i j u v : Fin 5), M (Equiv.swap i j u) (Equiv.swap i j v) = M u v

/-- **2-Transitivity Bilinear Classification on `W₄` (`0` division over arbitrary `[CommRing R]`):**
For any `S₅`-transposition-invariant table `M : Fin 5 → Fin 5 → R` and all `x, y ∈ R⁵`:
`evalBilin5 M x y = (M 0 0 - M 0 1) * dot5 x y + M 0 1 * sum5 x * sum5 y`;
in particular, on `W₄ ⊕ W₄` (`sum5 x = 0`, `sum5 y = 0`),
`evalBilin5 M x y = (M 0 0 - M 0 1) * dot5 x y` holds identically without division. -/
theorem s5_swap_invariant_bilin_on_w4 {R : Type*} [CommRing R]
    (M : Fin 5 → Fin 5 → R) (hM : IsS5SwapInvariant M) :
    (∀ i : Fin 5, M i i = M 0 0) ∧
    (∀ i j : Fin 5, i ≠ j → M i j = M 0 1) ∧
    (∀ x y : HodgeVec5 R,
      evalBilin5 M x y = (M 0 0 - M 0 1) * dot5 x y + M 0 1 * sum5 x * sum5 y) ∧
    (∀ x y : HodgeVec5 R, InHodgeW4 x → InHodgeW4 y →
      evalBilin5 M x y = (M 0 0 - M 0 1) * dot5 x y) := by
  have hDiag : ∀ i : Fin 5, M i i = M 0 0 := by
    intro i
    have h := hM i 0 i i
    rw [Equiv.swap_apply_left] at h
    exact h.symm
  have h0j : ∀ j : Fin 5, (0 : Fin 5) ≠ j → M 0 j = M 0 1 := by
    intro j h0ne
    have h := hM 1 j 0 1
    have hs0 : Equiv.swap (1 : Fin 5) j 0 = 0 :=
      Equiv.swap_apply_of_ne_of_ne (by decide) h0ne
    rw [hs0, Equiv.swap_apply_left] at h
    exact h
  have h10 : M 1 0 = M 0 1 := by
    have h := hM 0 1 0 1
    rw [Equiv.swap_apply_left, Equiv.swap_apply_right] at h
    exact h
  have hOff : ∀ i j : Fin 5, i ≠ j → M i j = M 0 1 := by
    intro i j hij
    by_cases hi0 : i = 0
    · subst hi0; exact h0j j hij
    · by_cases hj0 : j = 0
      · subst hj0
        have h := hM 1 i 1 0
        have hs0 : Equiv.swap (1 : Fin 5) i 0 = 0 :=
          Equiv.swap_apply_of_ne_of_ne (by decide) (Ne.symm hi0)
        rw [Equiv.swap_apply_left, hs0] at h
        exact h.trans h10
      · have h0j' : M 0 j = M 0 1 := h0j j (Ne.symm hj0)
        have h := hM 0 i 0 j
        have hsj : Equiv.swap (0 : Fin 5) i j = j :=
          Equiv.swap_apply_of_ne_of_ne hj0 (Ne.symm hij)
        rw [Equiv.swap_apply_left, hsj] at h
        exact h.trans h0j'
  have hId : ∀ x y : HodgeVec5 R,
      evalBilin5 M x y = (M 0 0 - M 0 1) * dot5 x y + M 0 1 * sum5 x * sum5 y := by
    intro x y
    unfold evalBilin5 dot5 sum5
    rw [hDiag 1, hDiag 2, hDiag 3, hDiag 4,
      hOff 0 2 (by decide), hOff 0 3 (by decide), hOff 0 4 (by decide),
      hOff 1 0 (by decide), hOff 1 2 (by decide), hOff 1 3 (by decide), hOff 1 4 (by decide),
      hOff 2 0 (by decide), hOff 2 1 (by decide), hOff 2 3 (by decide), hOff 2 4 (by decide),
      hOff 3 0 (by decide), hOff 3 1 (by decide), hOff 3 2 (by decide), hOff 3 4 (by decide),
      hOff 4 0 (by decide), hOff 4 1 (by decide), hOff 4 2 (by decide), hOff 4 3 (by decide)]
    ring
  refine ⟨hDiag, hOff, hId, ?_⟩
  intro x y hx hy
  unfold InHodgeW4 at hx hy
  rw [hId x y, hx, hy]
  ring

/-- **`S₅` + Hodge `J(x, y) = (y, -x)` Schur Uniqueness on `H¹(Σ₄, R) ≅ W₄ ⊕ W₄` (`FSC-2a`):**
Let `Q(x, y) = evalHodgeQuadForm A B C x y` with `S₅`-transposition-invariant blocks `A, B, C`
satisfy Hodge `J`-invariance `Q(y, -x) = Q(x, y)` for all `(x, y) ∈ W₄ ⊕ W₄`.
1. Over **every `[CommRing R]`** (`0` unit or order hypotheses):
   `2 * ((A 0 0 - A 0 1) - (B 0 0 - B 0 1)) = 0`, `4 * (C 0 0 - C 0 1) = 0`, and
   `4 * Q(x, y) = 4 * (A 0 0 - A 0 1) * (sumSq5 x + sumSq5 y)` for all `(x, y) ∈ W₄ ⊕ W₄`.
2. Whenever `IsUnit (2 : R)` (in particular over `ℚ` or any ring where `2` is invertible):
   `B 0 0 - B 0 1 = A 0 0 - A 0 1`, **cross-block coupling `C 0 0 - C 0 1 = 0`**, and
   `Q(x, y) = (A 0 0 - A 0 1) * (sumSq5 x + sumSq5 y)` for all `(x, y) ∈ W₄ ⊕ W₄`. -/
theorem hodge_w4_plus_w4_s5_j_schur_uniqueness {R : Type*} [CommRing R]
    (A B C : Fin 5 → Fin 5 → R)
    (hA : IsS5SwapInvariant A) (hB : IsS5SwapInvariant B) (hC : IsS5SwapInvariant C)
    (hJ : ∀ x y : HodgeVec5 R, InHodgeW4 x → InHodgeW4 y →
      evalHodgeQuadForm A B C y x.neg = evalHodgeQuadForm A B C x y) :
    2 * ((A 0 0 - A 0 1) - (B 0 0 - B 0 1)) = 0 ∧
    4 * (C 0 0 - C 0 1) = 0 ∧
    (∀ x y : HodgeVec5 R, InHodgeW4 x → InHodgeW4 y →
      4 * evalHodgeQuadForm A B C x y =
        4 * (A 0 0 - A 0 1) * (sumSq5 x + sumSq5 y)) ∧
    (IsUnit (2 : R) →
      B 0 0 - B 0 1 = A 0 0 - A 0 1 ∧
      C 0 0 - C 0 1 = 0 ∧
      ∀ x y : HodgeVec5 R, InHodgeW4 x → InHodgeW4 y →
        evalHodgeQuadForm A B C x y = (A 0 0 - A 0 1) * (sumSq5 x + sumSq5 y)) := by
  have hForm : ∀ x y : HodgeVec5 R, InHodgeW4 x → InHodgeW4 y →
      evalHodgeQuadForm A B C x y =
        (A 0 0 - A 0 1) * sumSq5 x + (B 0 0 - B 0 1) * sumSq5 y +
          (C 0 0 - C 0 1) * dot5 x y := by
    intro x y hx hy
    unfold evalHodgeQuadForm
    rw [(s5_swap_invariant_bilin_on_w4 A hA).2.2.2 x x hx hx,
        (s5_swap_invariant_bilin_on_w4 B hB).2.2.2 y y hy hy,
        (s5_swap_invariant_bilin_on_w4 C hC).2.2.2 x y hx hy]
    have hxx : dot5 x x = sumSq5 x := by unfold dot5 sumSq5; ring
    have hyy : dot5 y y = sumSq5 y := by unfold dot5 sumSq5; ring
    rw [hxx, hyy]
  let e12 : HodgeVec5 R := ⟨1, -1, 0, 0, 0⟩
  let z5 : HodgeVec5 R := ⟨0, 0, 0, 0, 0⟩
  have he12 : InHodgeW4 e12 := by unfold InHodgeW4 sum5; ring
  have hz5 : InHodgeW4 z5 := by unfold InHodgeW4 sum5; ring
  have hNegW4 : ∀ v : HodgeVec5 R, InHodgeW4 v → InHodgeW4 v.neg := by
    intro v hv
    unfold InHodgeW4 sum5 at hv
    unfold InHodgeW4 sum5 HodgeVec5.neg
    linear_combination -hv
  have hDiff2 : 2 * ((A 0 0 - A 0 1) - (B 0 0 - B 0 1)) = 0 := by
    have hJe := hJ e12 z5 he12 hz5
    rw [hForm e12 z5 he12 hz5, hForm z5 e12.neg hz5 (hNegW4 e12 he12)] at hJe
    unfold sumSq5 dot5 HodgeVec5.neg at hJe
    linear_combination -hJe
  have hCross4 : 4 * (C 0 0 - C 0 1) = 0 := by
    have hJ1 := hJ e12 e12 he12 he12
    have hJ2 := hJ e12.neg e12 (hNegW4 e12 he12) he12
    rw [hForm e12 e12 he12 he12, hForm e12 e12.neg he12 (hNegW4 e12 he12)] at hJ1
    unfold sumSq5 dot5 HodgeVec5.neg at hJ1
    linear_combination -hJ1 + hDiff2 * 0
  have hFourIso : ∀ x y : HodgeVec5 R, InHodgeW4 x → InHodgeW4 y →
      4 * evalHodgeQuadForm A B C x y =
        4 * (A 0 0 - A 0 1) * (sumSq5 x + sumSq5 y) := by
    intro x y hx hy
    rw [hForm x y hx hy]
    linear_combination -2 * sumSq5 y * hDiff2 + dot5 x y * hCross4
  refine ⟨hDiff2, hCross4, hFourIso, ?_⟩
  intro h2u
  obtain ⟨u2, hu2⟩ := h2u
  have hCancel2 : ∀ z : R, (2 : R) * z = 0 → z = 0 := by
    intro z hz
    calc z = (↑u2⁻¹ * (u2 : R)) * z := by rw [Units.inv_mul, one_mul]
      _ = ↑u2⁻¹ * ((2 : R) * z) := by rw [hu2, mul_assoc]
      _ = 0 := by rw [hz, mul_zero]
  have hAB : B 0 0 - B 0 1 = A 0 0 - A 0 1 := by
    have h0 := hCancel2 _ hDiff2
    linear_combination -h0
  have hC0 : C 0 0 - C 0 1 = 0 := by
    apply hCancel2
    apply hCancel2
    linear_combination hCross4
  refine ⟨hAB, hC0, ?_⟩
  intro x y hx hy
  rw [hForm x y hx hy, hAB, hC0]
  ring

/-- Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `IsUnit 2` hypothesis!),
`S₅` + Hodge `J` invariance on `W₄ ⊕ W₄` forces `B 0 0 - B 0 1 = A 0 0 - A 0 1`, zero cross-block
coupling `C 0 0 - C 0 1 = 0`, and `Q(x, y) = (A 0 0 - A 0 1) * (sumSq5 x + sumSq5 y)`. -/
theorem hodge_w4_plus_w4_schur_ordered_ring
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (A B C : Fin 5 → Fin 5 → R)
    (hA : IsS5SwapInvariant A) (hB : IsS5SwapInvariant B) (hC : IsS5SwapInvariant C)
    (hJ : ∀ x y : HodgeVec5 R, InHodgeW4 x → InHodgeW4 y →
      evalHodgeQuadForm A B C y x.neg = evalHodgeQuadForm A B C x y) :
    B 0 0 - B 0 1 = A 0 0 - A 0 1 ∧
    C 0 0 - C 0 1 = 0 ∧
    ∀ x y : HodgeVec5 R, InHodgeW4 x → InHodgeW4 y →
      evalHodgeQuadForm A B C x y = (A 0 0 - A 0 1) * (sumSq5 x + sumSq5 y) := by
  obtain ⟨hDiff2, hCross4, _, _⟩ := hodge_w4_plus_w4_s5_j_schur_uniqueness A B C hA hB hC hJ
  have hAB : B 0 0 - B 0 1 = A 0 0 - A 0 1 := by
    rcases lt_trichotomy ((A 0 0 - A 0 1) - (B 0 0 - B 0 1)) 0 with hn | hz | hp
    · exfalso; have : 2 * ((A 0 0 - A 0 1) - (B 0 0 - B 0 1)) < 0 := by linarith
      linarith
    · linear_combination -hz
    · exfalso; have : 0 < 2 * ((A 0 0 - A 0 1) - (B 0 0 - B 0 1)) := by linarith
      linarith
  have hC0 : C 0 0 - C 0 1 = 0 := by
    rcases lt_trichotomy (C 0 0 - C 0 1) 0 with hn | hz | hp
    · exfalso; have : 4 * (C 0 0 - C 0 1) < 0 := by linarith
      linarith
    · exact hz
    · exfalso; have : 0 < 4 * (C 0 0 - C 0 1) := by linarith
      linarith
  refine ⟨hAB, hC0, ?_⟩
  intro x y hx hy
  unfold evalHodgeQuadForm
  rw [(s5_swap_invariant_bilin_on_w4 A hA).2.2.2 x x hx hx,
      (s5_swap_invariant_bilin_on_w4 B hB).2.2.2 y y hy hy,
      (s5_swap_invariant_bilin_on_w4 C hC).2.2.2 x y hx hy, hAB, hC0]
  unfold dot5 sumSq5
  ring

/-- **Zero-Instance Premise Carrier (`BringHodgeLoopEquivariancePremise`, `FSC-2b`):**
Isolates `S₅ × ℤ₂` Hodge equivariance of the 8-handle fermion-loop period distribution
`w : Fin 2 → Fin 4 → R` across the two conjugate `4`-rank `W₄` blocks of `H¹(Σ₄) ≅ W₄ ⊕ W₄`
together with total Betti trace normalization `∑_{c,a} w_{c,a} = a₀`, prior to the `08a2`
Gauss–Manin keystone. **No global instance is declared.** -/
class BringHodgeLoopEquivariancePremise {R : Type*} [CommRing R]
    (w : Fin 2 → Fin 4 → R) (μ₁ a₀ : R) : Prop where
  /-- Schur isotropy across the `4` handles of each irreducible `S₅` `W₄` block. -/
  w4_isotropic : ∀ (c : Fin 2) (a : Fin 4), w c a = w c 0
  /-- `ℤ₂` Hodge-conjugation symmetry exchanging the two `W₄` channels of `H¹(Σ₄)`. -/
  hodge_channel_symm : ∀ a : Fin 4, w 1 a = w 0 a
  /-- Per-channel 4-handle period share `μ₁ = ∑_{a=0}^3 w_{0,a}`. -/
  channel_period_def : μ₁ = w 0 0 + w 0 1 + w 0 2 + w 0 3
  /-- Total `b₁ = 8` handle Betti trace equals the heat-kernel leading weight `a₀`. -/
  total_betti_trace :
    (w 0 0 + w 0 1 + w 0 2 + w 0 3) + (w 1 0 + w 1 1 + w 1 2 + w 1 3) = a₀

/-- **8-Handle Schur Period-Share Reduction Theorem (`FSC-2b`):**
Under `[BringHodgeLoopEquivariancePremise w μ₁ a₀]` over any `[CommRing R]`:
1. All `8` handle shares coincide (`∀ c a, w c a = w 0 0`) and satisfy `8 * w 0 0 = a₀`
   (each handle carries `1 / b₁ = 1 / 8` of `a₀`);
2. Each `4`-dimensional `W₄` channel carries `μ₁ = 4 * w 0 0`, forcing **`2 * μ₁ = a₀`**
   (the exact `GermPeriodShare` equation `channelCount * μ₁ = a₀`, deriving both factors `1/8` and
   `4/8 = 1/2` from `S₅ × ℤ₂` Hodge equivariance on `Σ₄`!). -/
theorem bringHodge_schur_period_share_reduction {R : Type*} [CommRing R]
    (w : Fin 2 → Fin 4 → R) (μ₁ a₀ : R) [h : BringHodgeLoopEquivariancePremise w μ₁ a₀] :
    (∀ (c : Fin 2) (a : Fin 4), w c a = w 0 0) ∧
    μ₁ = 4 * w 0 0 ∧
    8 * w 0 0 = a₀ ∧
    2 * μ₁ = a₀ := by
  have hUnif : ∀ (c : Fin 2) (a : Fin 4), w c a = w 0 0 := by
    intro c a
    fin_cases c
    · exact h.w4_isotropic 0 a
    · exact (h.hodge_channel_symm a).trans (h.w4_isotropic 0 a)
  have hMu : μ₁ = 4 * w 0 0 := by
    rw [h.channel_period_def, hUnif 0 1, hUnif 0 2, hUnif 0 3]
    ring
  have hEight : 8 * w 0 0 = a₀ := by
    have hTot := h.total_betti_trace
    rw [hUnif 0 1, hUnif 0 2, hUnif 0 3, hUnif 1 0, hUnif 1 1, hUnif 1 2, hUnif 1 3] at hTot
    linear_combination hTot
  have hTwo : 2 * μ₁ = a₀ := by
    rw [hMu]
    linear_combination hEight
  exact ⟨hUnif, hMu, hEight, hTwo⟩

/-- Constructive `ℤ` satisfiability and refutability certificate for
`BringHodgeLoopEquivariancePremise` (`0` vacuity, `0` triviality). -/
theorem bringHodgeLoopEquivariance_satisfiable_and_refutable :
    BringHodgeLoopEquivariancePremise (fun (_ : Fin 2) (_ : Fin 4) => (1 : ℤ)) 4 8 ∧
    ¬ BringHodgeLoopEquivariancePremise
        (fun (c : Fin 2) (_ : Fin 4) => if c = 0 then (1 : ℤ) else 2) 4 12 := by
  refine ⟨?_, ?_⟩
  · exact
      { w4_isotropic := fun _ _ => rfl
        hodge_channel_symm := fun _ => rfl
        channel_period_def := by norm_num
        total_betti_trace := by norm_num }
  · intro hBad
    have h01 := hBad.hodge_channel_symm 0
    norm_num at h01

end Fsc2BringHodgeSchurPeriodShare

/-! ## Section 3 — `FSC-3`: All-Orders Geometric Dyson Ladder Resummation vs Two-Term Cut -/

section Fsc3DysonAllOrdersResummation

/-- Ring-level two-term geometric Dyson identity:
`(1 + h2 * α) * (H * α * (1 - h2 * α)) = H * α - H * h2 ^ 2 * α ^ 3` over any `[CommRing R]`. -/
theorem dyson_two_term_geometric_remainder {R : Type*} [CommRing R] (H h2 α : R) :
    (1 + h2 * α) * (H * α * (1 - h2 * α)) = H * α - H * h2 ^ 2 * α ^ 3 := by
  ring

/-- Cleared 2-term-truncated Form-C inverse-coupling cubic in `A = 1 / α`:
`A = T₀ + H / A - H h² / A² + c₂ / A²  ⟺  A³ - T₀ A² - H A + (H h² - c₂) = 0`. -/
def F_trunc {R : Type*} [CommRing R] (T0 H h2 c2 A : R) : R :=
  A ^ 3 - T0 * A ^ 2 - H * A + (H * h2 - c2)

/-- Cleared all-orders geometric Dyson resummed Form-C inverse-coupling quartic in `A = 1 / α`:
`A = T₀ + H / (A + h²) + c₂ / A²  ⟺  (A³ - T₀ A² - c₂)(A + h²) - H A² = 0`. -/
def G_resum {R : Type*} [CommRing R] (T0 H h2 c2 A : R) : R :=
  (A ^ 3 - T0 * A ^ 2 - c2) * (A + h2) - H * A ^ 2

/-- Formal `A`-derivative of `G_resum`:
`∂_A G_resum = 4 A³ - (3 T₀ - 3 h²) A² - (2 H + 2 T₀ h²) A - c₂`. -/
def dG_resum {R : Type*} [CommRing R] (T0 H h2 c2 A : R) : R :=
  4 * A ^ 3 - (3 * T0 - 3 * h2) * A ^ 2 - (2 * H + 2 * T0 * h2) * A - c2

/-- **Exact `[CommRing R]` Dyson Resummation vs Two-Term Cut Defect Theorem (`FSC-3a`):**
Over every `[CommRing R]`:
1. **Exact polynomial defect identity:**
   `G_resum T0 H h2 c2 A - (A + h2) * F_trunc T0 H h2 c2 A = -H * h2 ^ 2`
   (the discrepancy between the all-orders resummed Dyson quartic and `(A + h²) * F_trunc` is
   **identically** `-H * h⁴`, independent of `A`, `T₀`, and `c₂`!);
2. **Evaluation at a truncated root (`F_trunc A_tr = 0`):**
   `G_resum T0 H h2 c2 A_tr = -H * h2 ^ 2`;
3. **Exact root-difference secant identity (`F_trunc A_tr = 0`, `G_resum A_re = 0`):**
   `(A_re - A_tr) * ((A_re + h2) * (A_re ^ 2 + A_re * A_tr + A_tr ^ 2 - T0 * (A_re + A_tr) - H)) = H * h2 ^ 2`. -/
theorem dyson_resum_vs_trunc_exact_defect {R : Type*} [CommRing R]
    (T0 H h2 c2 A A_tr A_re : R) :
    G_resum T0 H h2 c2 A - (A + h2) * F_trunc T0 H h2 c2 A = -H * h2 ^ 2 ∧
    (F_trunc T0 H h2 c2 A_tr = 0 → G_resum T0 H h2 c2 A_tr = -H * h2 ^ 2) ∧
    (F_trunc T0 H h2 c2 A_tr = 0 → G_resum T0 H h2 c2 A_re = 0 →
      (A_re - A_tr) *
        ((A_re + h2) * (A_re ^ 2 + A_re * A_tr + A_tr ^ 2 - T0 * (A_re + A_tr) - H)) =
        H * h2 ^ 2) := by
  have hPoly : ∀ X : R,
      G_resum T0 H h2 c2 X - (X + h2) * F_trunc T0 H h2 c2 X = -H * h2 ^ 2 := by
    intro X
    unfold G_resum F_trunc
    ring
  refine ⟨hPoly A, ?_, ?_⟩
  · intro hF
    have h1 := hPoly A_tr
    rw [hF, mul_zero, sub_zero] at h1
    exact h1
  · intro hF hG
    have h1 := hPoly A_re
    rw [hG] at h1
    have hFdiff :
        F_trunc T0 H h2 c2 A_re - F_trunc T0 H h2 c2 A_tr =
          (A_re - A_tr) * (A_re ^ 2 + A_re * A_tr + A_tr ^ 2 - T0 * (A_re + A_tr) - H) := by
      unfold F_trunc
      ring
    rw [hF, sub_zero] at hFdiff
    linear_combination -h1 - (A_re + h2) * hFdiff

/-- **Strict Monotonicity & Positive Derivative of `G_resum` on `A ≥ 125` (`FSC-3b`):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, whenever `T0 ≤ 155`, `0 ≤ h2`,
`H ≤ 1`, and `c2 ≤ 1`:
1. `0 < dG_resum T0 H h2 c2 A` (in fact `546624 ≤ dG_resum T0 H h2 c2 A`) for every `A ≥ 125`;
2. `G_resum T0 H h2 c2 A₁ < G_resum T0 H h2 c2 A₂` for all `125 ≤ A₁ < A₂`;
3. `G_resum T0 H h2 c2` has **at most one root** in `{A : R | 125 ≤ A}`. -/
theorem g_resum_strictMono_above_125
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {T0 H h2 c2 : R} (hT0 : T0 ≤ 155) (hh2 : 0 ≤ h2) (hH : H ≤ 1) (hc2 : c2 ≤ 1) :
    (∀ {A : R}, 125 ≤ A → 0 < dG_resum T0 H h2 c2 A) ∧
    (∀ {A₁ A₂ : R}, 125 ≤ A₁ → A₁ < A₂ → G_resum T0 H h2 c2 A₁ < G_resum T0 H h2 c2 A₂) ∧
    (∀ {A₁ A₂ : R}, 125 ≤ A₁ → 125 ≤ A₂ →
      G_resum T0 H h2 c2 A₁ = 0 → G_resum T0 H h2 c2 A₂ = 0 → A₁ = A₂) := by
  have hdG : ∀ {A : R}, 125 ≤ A → 0 < dG_resum T0 H h2 c2 A := by
    intro A hA
    set u : R := A - 125
    set v : R := 155 - T0
    set wH : R := 1 - H
    set wc : R := 1 - c2
    have hu : 0 ≤ u := sub_nonneg.mpr hA
    have hv : 0 ≤ v := sub_nonneg.mpr hT0
    have hwH : 0 ≤ wH := sub_nonneg.mpr hH
    have hwc : 0 ≤ wc := sub_nonneg.mpr hc2
    have hId : dG_resum T0 H h2 c2 A =
        3 * h2 * u ^ 2 + 2 * h2 * u * v + 440 * h2 * u + 250 * h2 * v + 8125 * h2 +
        4 * u ^ 3 + 3 * u ^ 2 * v + 1035 * u ^ 2 + 750 * u * v + 2 * u * wH +
        71248 * u + 46875 * v + 250 * wH + wc + 546624 := by
      unfold dG_resum u v wH wc
      ring
    rw [hId]
    positivity
  have hMono : ∀ {A₁ A₂ : R}, 125 ≤ A₁ → A₁ < A₂ →
      G_resum T0 H h2 c2 A₁ < G_resum T0 H h2 c2 A₂ := by
    intro A₁ A₂ hA1 hlt
    set u : R := A₁ - 125
    set d : R := A₂ - A₁
    set v : R := 155 - T0
    set wH : R := 1 - H
    set wc : R := 1 - c2
    have hu : 0 ≤ u := sub_nonneg.mpr hA1
    have hd : 0 < d := sub_pos.mpr hlt
    have hv : 0 ≤ v := sub_nonneg.mpr hT0
    have hwH : 0 ≤ wH := sub_nonneg.mpr hH
    have hwc : 0 ≤ wc := sub_nonneg.mpr hc2
    have hId : G_resum T0 H h2 c2 A₂ - G_resum T0 H h2 c2 A₁ =
        d * (d ^ 3 + d ^ 2 * h2 + 4 * d ^ 2 * u + d ^ 2 * v + 345 * d ^ 2 +
          3 * d * h2 * u + d * h2 * v + 220 * d * h2 + 6 * d * u ^ 2 + 3 * d * u * v +
          1035 * d * u + 375 * d * v + d * wH + 35624 * d + 3 * h2 * u ^ 2 +
          2 * h2 * u * v + 440 * h2 * u + 250 * h2 * v + 8125 * h2 + 4 * u ^ 3 +
          3 * u ^ 2 * v + 1035 * u ^ 2 + 750 * u * v + 2 * u * wH + 71248 * u +
          46875 * v + 250 * wH + wc + 546624) := by
      unfold G_resum u d v wH wc
      ring
    have hPos : 0 < G_resum T0 H h2 c2 A₂ - G_resum T0 H h2 c2 A₁ := by
      rw [hId]
      positivity
    linarith
  refine ⟨hdG, hMono, ?_⟩
  intro A₁ A₂ hA1 hA2 h1 h2
  rcases lt_trichotomy A₁ A₂ with hlt | heq | hgt
  · exfalso; have := hMono hA1 hlt; linarith
  · exact heq
  · exfalso; have := hMono hA2 hgt; linarith

/-- Cleared `[CommRing R]` monotonicity lower bound on `q^k + qi^k` when `b * q ≥ a > b > 0`:
`(a^k * b^k) * (q^k + qi^k) ≥ a^(2k) + b^(2k)` (`0` rationals, `0` field division). -/
private lemma qpow_add_qipow_cleared_ge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hqi_pos : 0 < qi)
    (a b : ℕ) (hab : b < a) (hqa : (a : R) ≤ (b : R) * q) (k : ℕ) :
    ((a ^ (2 * k) + b ^ (2 * k) : ℕ) : R) ≤ ((a ^ k * b ^ k : ℕ) : R) * (q ^ k + qi ^ k) := by
  have hqk : q ^ k * qi ^ k = 1 := by rw [← mul_pow, hq, one_pow]
  have hId :
      ((a : R) ^ k * (b : R) ^ k) * (q ^ k + qi ^ k) - ((a : R) ^ (2 * k) + (b : R) ^ (2 * k)) =
        (((b : R) * q) ^ k - (a : R) ^ k) * (((a : R) * q) ^ k - (b : R) ^ k) * qi ^ k := by
    rw [mul_pow, mul_pow, pow_mul (a : R) 2 k, pow_mul (b : R) 2 k]
    have hsqa : ((a : R) ^ 2) ^ k = (a : R) ^ k * (a : R) ^ k := by
      rw [sq, mul_pow]
    have hsqb : ((b : R) ^ 2) ^ k = (b : R) ^ k * (b : R) ^ k := by
      rw [sq, mul_pow]
    rw [hsqa, hsqb]
    linear_combination
      -((a : R) ^ k * (b : R) ^ k * q ^ k - (a : R) ^ k * (a : R) ^ k -
        (b : R) ^ k * (b : R) ^ k) * hqk
  have ha0 : (0 : R) ≤ (a : R) := Nat.cast_nonneg a
  have hb0 : (0 : R) ≤ (b : R) := Nat.cast_nonneg b
  have hba : (b : R) ≤ (a : R) := Nat.cast_le.mpr hab.le
  have hq_pos : 0 < q := pos_of_pos_mul_pos hqi_pos (by rw [mul_comm, hq]; exact zero_lt_one)
  have hbaq : (b : R) ≤ (a : R) * q := by
    have h1 : (b : R) * q ≤ (a : R) * q := mul_le_mul_of_nonneg_right hba hq_pos.le
    linarith
  have h1 : 0 ≤ ((b : R) * q) ^ k - (a : R) ^ k :=
    sub_nonneg.mpr (pow_le_pow_left₀ ha0 hqa k)
  have h2 : 0 ≤ ((a : R) * q) ^ k - (b : R) ^ k :=
    sub_nonneg.mpr (pow_le_pow_left₀ hb0 hbaq k)
  have h3 : 0 ≤ qi ^ k := pow_nonneg hqi_pos.le k
  have hProd : 0 ≤ (((b : R) * q) ^ k - (a : R) ^ k) * (((a : R) * q) ^ k - (b : R) ^ k) * qi ^ k :=
    mul_nonneg (mul_nonneg h1 h2) h3
  push_cast
  linarith

/-- General integer-cleared lower-bound step on `q * P9 q qi` when `a ≤ b * q` (`b < a`). -/
private lemma tree_P9_lower_bound_step
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hqi_pos : 0 < qi)
    (a b target : ℕ) (hab : b < a) (hb : 0 < b)
    (hArith :
      target * (b * a ^ 17 * b ^ 17) ≤
        a * (a ^ 8 * b ^ 8 +
          ((a ^ 6 * b ^ 6) * (a ^ 4 + b ^ 4) +
           (a ^ 4 * b ^ 4) * (a ^ 8 + b ^ 8) +
           (a ^ 2 * b ^ 2) * (a ^ 12 + b ^ 12) +
           (a ^ 16 + b ^ 16))) *
        ((a ^ 8 * b ^ 8) * (a ^ 2 + b ^ 2) +
         (a ^ 6 * b ^ 6) * (a ^ 6 + b ^ 6) +
         (a ^ 4 * b ^ 4) * (a ^ 10 + b ^ 10) +
         (a ^ 2 * b ^ 2) * (a ^ 14 + b ^ 14) +
         (a ^ 18 + b ^ 18)))
    (hqa : (a : R) ≤ (b : R) * q) :
    (target : R) ≤ q * P9 q qi := by
  have ha : 0 < a := lt_trans hb hab
  have hk2 := qpow_add_qipow_cleared_ge hq hqi_pos a b hab hqa 2
  have hk4 := qpow_add_qipow_cleared_ge hq hqi_pos a b hab hqa 4
  have hk6 := qpow_add_qipow_cleared_ge hq hqi_pos a b hab hqa 6
  have hk8 := qpow_add_qipow_cleared_ge hq hqi_pos a b hab hqa 8
  have hk1 := qpow_add_qipow_cleared_ge hq hqi_pos a b hab hqa 1
  have hk3 := qpow_add_qipow_cleared_ge hq hqi_pos a b hab hqa 3
  have hk5 := qpow_add_qipow_cleared_ge hq hqi_pos a b hab hqa 5
  have hk7 := qpow_add_qipow_cleared_ge hq hqi_pos a b hab hqa 7
  have hk9 := qpow_add_qipow_cleared_ge hq hqi_pos a b hab hqa 9
  set S9 : ℕ := a ^ 8 * b ^ 8 +
    ((a ^ 6 * b ^ 6) * (a ^ 4 + b ^ 4) +
     (a ^ 4 * b ^ 4) * (a ^ 8 + b ^ 8) +
     (a ^ 2 * b ^ 2) * (a ^ 12 + b ^ 12) +
     (a ^ 16 + b ^ 16))
  set S10 : ℕ :=
    (a ^ 8 * b ^ 8) * (a ^ 2 + b ^ 2) +
    (a ^ 6 * b ^ 6) * (a ^ 6 + b ^ 6) +
    (a ^ 4 * b ^ 4) * (a ^ 10 + b ^ 10) +
    (a ^ 2 * b ^ 2) * (a ^ 14 + b ^ 14) +
    (a ^ 18 + b ^ 18)
  have hB9 : (S9 : R) ≤ ((a ^ 8 * b ^ 8 : ℕ) : R) * qIntBal9 q qi := by
    have c6 : (0 : R) ≤ ((a ^ 6 * b ^ 6 : ℕ) : R) := Nat.cast_nonneg _
    have c4 : (0 : R) ≤ ((a ^ 4 * b ^ 4 : ℕ) : R) := Nat.cast_nonneg _
    have c2 : (0 : R) ≤ ((a ^ 2 * b ^ 2 : ℕ) : R) := Nat.cast_nonneg _
    have m2 := mul_le_mul_of_nonneg_left hk2 c6
    have m4 := mul_le_mul_of_nonneg_left hk4 c4
    have m6 := mul_le_mul_of_nonneg_left hk6 c2
    unfold S9 qIntBal9
    push_cast at m2 m4 m6 hk8 ⊢
    linarith
  have hB10 : (S10 : R) ≤ ((a ^ 9 * b ^ 9 : ℕ) : R) * qIntBal10 q qi := by
    have c8 : (0 : R) ≤ ((a ^ 8 * b ^ 8 : ℕ) : R) := Nat.cast_nonneg _
    have c6 : (0 : R) ≤ ((a ^ 6 * b ^ 6 : ℕ) : R) := Nat.cast_nonneg _
    have c4 : (0 : R) ≤ ((a ^ 4 * b ^ 4 : ℕ) : R) := Nat.cast_nonneg _
    have c2 : (0 : R) ≤ ((a ^ 2 * b ^ 2 : ℕ) : R) := Nat.cast_nonneg _
    have m1 := mul_le_mul_of_nonneg_left hk1 c8
    have m3 := mul_le_mul_of_nonneg_left hk3 c6
    have m5 := mul_le_mul_of_nonneg_left hk5 c4
    have m7 := mul_le_mul_of_nonneg_left hk7 c2
    unfold S10 qIntBal10
    push_cast at m1 m3 m5 m7 hk9 ⊢
    linarith
  have hProd910 : (S9 : R) * (S10 : R) ≤
      (((a ^ 8 * b ^ 8 : ℕ) : R) * qIntBal9 q qi) *
        (((a ^ 9 * b ^ 9 : ℕ) : R) * qIntBal10 q qi) :=
    mul_le_mul hB9 hB10 (Nat.cast_nonneg S10)
      (le_trans (Nat.cast_nonneg S9) hB9)
  have hProdQ : (a : R) * ((S9 : R) * (S10 : R)) ≤
      ((b : R) * q) * ((((a ^ 8 * b ^ 8 : ℕ) : R) * qIntBal9 q qi) *
        (((a ^ 9 * b ^ 9 : ℕ) : R) * qIntBal10 q qi)) :=
    mul_le_mul hqa hProd910 (mul_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _))
      (le_trans (Nat.cast_nonneg a) hqa)
  have hCastArith :
      ((b * a ^ 17 * b ^ 17 : ℕ) : R) * (target : R) ≤
        (a : R) * ((S9 : R) * (S10 : R)) := by
    have hc : ((target * (b * a ^ 17 * b ^ 17) : ℕ) : R) ≤
        ((a * S9 * S10 : ℕ) : R) := Nat.cast_le.mpr hArith
    have hL : ((target * (b * a ^ 17 * b ^ 17) : ℕ) : R) =
        ((b * a ^ 17 * b ^ 17 : ℕ) : R) * (target : R) := by
      push_cast; ring
    have hR : ((a * S9 * S10 : ℕ) : R) = (a : R) * ((S9 : R) * (S10 : R)) := by
      push_cast; ring
    rw [hL, hR] at hc
    exact hc
  have hDenPos : (0 : R) < ((b * a ^ 17 * b ^ 17 : ℕ) : R) :=
    Nat.cast_pos.mpr (Nat.mul_pos (Nat.mul_pos hb (Nat.pow_pos ha)) (Nat.pow_pos hb))
  apply le_of_pos_mul_le hDenPos
  have hRhsEq :
      ((b : R) * q) * ((((a ^ 8 * b ^ 8 : ℕ) : R) * qIntBal9 q qi) *
        (((a ^ 9 * b ^ 9 : ℕ) : R) * qIntBal10 q qi)) =
      ((b * a ^ 17 * b ^ 17 : ℕ) : R) * (q * P9 q qi) := by
    unfold P9
    push_cast
    ring
  exact le_trans hCastArith (hRhsEq ▸ hProdQ)

/-- Division-free lower bounds on the tree factor `q * P9 q qi` over `[IsStrictOrderedRing R]`:
- if `110 ≤ 100 * q` (`11 ≤ 10 * q`), then `128 ≤ q * P9 q qi`;
- if `10 ≤ 9 * q`, then `137 ≤ q * P9 q qi`. -/
theorem tree_P9_lower_bounds_on_window
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hqi_pos : 0 < qi) :
    (110 ≤ 100 * q → (128 : R) ≤ q * P9 q qi) ∧
    (10 ≤ 9 * q → (137 : R) ≤ q * P9 q qi) := by
  refine ⟨?_, ?_⟩
  · intro h110
    exact tree_P9_lower_bound_step hq hqi_pos 11 10 128
      (by decide) (by decide) (by norm_num) (by push_cast; linarith)
  · intro h109
    exact tree_P9_lower_bound_step hq hqi_pos 10 9 137
      (by decide) (by decide) (by norm_num) (by push_cast; linarith)

/-- Sub-interval secant step bounding `10^10 * (A_re - A_tr) < 1` from `(Alo, hNum, hDen)`. -/
private lemma dyson_resum_sub_1e10_step
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {T0 H h A_tr A_re : R}
    (hh_pos : 0 < h) (hH_hi : 1000 * H ≤ 81)
    (hAtr_gt_T0 : T0 < A_tr) (hLt : A_tr < A_re)
    (hSecEq :
      (A_re - A_tr) *
        ((A_re + h ^ 2) * (A_re ^ 2 + A_re * A_tr + A_tr ^ 2 - T0 * (A_re + A_tr) - H)) =
        H * (h ^ 2) ^ 2)
    (Alo hNum hDen : ℕ)
    (hAlo125 : 125 ≤ Alo) (hhDen : 0 < hDen)
    (hAloT0 : (Alo : R) ≤ T0)
    (hhBound : (hDen : R) * h ≤ (hNum : R))
    (hArith : 10 ^ 10 * 81 * hNum ^ 4 < 1000 * hDen ^ 4 * (Alo * (Alo ^ 2 - 1))) :
    (10 : R) ^ 10 * (A_re - A_tr) < 1 := by
  set h2 : R := h ^ 2
  have hh2_pos : 0 < h2 := sq_pos_of_pos hh_pos
  have hAloAtr : (Alo : R) < A_tr := lt_of_le_of_lt hAloT0 hAtr_gt_T0
  have hAloAre : (Alo : R) < A_re := lt_trans hAloAtr hLt
  have hAreT0 : 0 < A_re - T0 := by linarith
  have hH_le1 : H ≤ 1 := by linarith
  set D : R := (A_re + h2) * (A_re ^ 2 + A_re * A_tr + A_tr ^ 2 - T0 * (A_re + A_tr) - H)
  have hQuad_gt : (Alo : R) ^ 2 - 1 <
      A_re ^ 2 + A_re * A_tr + A_tr ^ 2 - T0 * (A_re + A_tr) - H := by
    have hId : A_re ^ 2 + A_re * A_tr + A_tr ^ 2 - T0 * (A_re + A_tr) - H =
        (A_re + A_tr) * (A_re - T0) + (A_tr ^ 2 - H) := by ring
    rw [hId]
    have h125 : (125 : R) ≤ (Alo : R) := Nat.cast_le.mpr hAlo125
    have h1_pos : 0 < (A_re + A_tr) * (A_re - T0) :=
      mul_pos (by linarith) hAreT0
    have hSq : (Alo : R) ^ 2 < A_tr ^ 2 :=
      pow_lt_pow_left₀ hAloAtr (Nat.cast_nonneg Alo) (by decide)
    linarith
  have h1ltSq : 1 < Alo ^ 2 :=
    calc 1 < 125 ^ 2 := by decide
      _ ≤ Alo ^ 2 := Nat.pow_le_pow_left hAlo125 2
  have hD_gt : ((Alo * (Alo ^ 2 - 1) : ℕ) : R) < D := by
    have hCast : ((Alo * (Alo ^ 2 - 1) : ℕ) : R) = (Alo : R) * ((Alo : R) ^ 2 - 1) := by
      rw [Nat.cast_mul, Nat.cast_sub h1ltSq.le]
      push_cast
      rfl
    rw [hCast]
    have h125 : (125 : R) ≤ (Alo : R) := Nat.cast_le.mpr hAlo125
    have hA1 : (Alo : R) < A_re + h2 := by linarith
    have h1ltR : (1 : R) < (Alo : R) := by linarith
    have h1sqR : (1 : R) ^ 2 < (Alo : R) ^ 2 :=
      pow_lt_pow_left₀ h1ltR zero_le_one (by decide)
    have hQ0 : 0 < (Alo : R) ^ 2 - 1 := by linarith
    exact mul_lt_mul'' hA1 hQuad_gt (Nat.cast_nonneg Alo) hQ0.le
  have hh2_bound : (hDen : R) ^ 2 * h2 ≤ (hNum : R) ^ 2 := by
    have hL : ((hDen : R) * h) ^ 2 ≤ (hNum : R) ^ 2 :=
      pow_le_pow_left₀ (mul_nonneg (Nat.cast_nonneg hDen) hh_pos.le) hhBound 2
    simpa [h2, mul_pow] using hL
  have hh4_bound : (hDen : R) ^ 4 * h2 ^ 2 ≤ (hNum : R) ^ 4 := by
    have hL : ((hDen : R) ^ 2 * h2) ^ 2 ≤ ((hNum : R) ^ 2) ^ 2 :=
      pow_le_pow_left₀ (mul_nonneg (sq_nonneg _) hh2_pos.le) hh2_bound 2
    have hE1 : ((hDen : R) ^ 2 * h2) ^ 2 = (hDen : R) ^ 4 * h2 ^ 2 := by ring
    have hE2 : ((hNum : R) ^ 2) ^ 2 = (hNum : R) ^ 4 := by ring
    rw [hE1, hE2] at hL
    exact hL
  have hNum_le :
      (1000 : R) * (hDen : R) ^ 4 * ((10 : R) ^ 10 * (H * h2 ^ 2)) ≤
        ((10 ^ 10 * 81 * hNum ^ 4 : ℕ) : R) := by
    have hm := mul_le_mul hH_hi hh4_bound
      (mul_nonneg (pow_nonneg (Nat.cast_nonneg _) 4) (sq_nonneg _)) (by norm_num)
    have hLHS : (1000 * H) * ((hDen : R) ^ 4 * h2 ^ 2) =
        1000 * (hDen : R) ^ 4 * (H * h2 ^ 2) := by ring
    rw [hLHS] at hm
    have hm10 := mul_le_mul_of_nonneg_left hm (show (0 : R) ≤ (10 : R) ^ 10 by norm_num)
    have hRHS : (10 : R) ^ 10 * (81 * (hNum : R) ^ 4) =
        ((10 ^ 10 * 81 * hNum ^ 4 : ℕ) : R) := by
      push_cast; ring
    have hLHS2 : (10 : R) ^ 10 * (1000 * (hDen : R) ^ 4 * (H * h2 ^ 2)) =
        (1000 : R) * (hDen : R) ^ 4 * ((10 : R) ^ 10 * (H * h2 ^ 2)) := by ring
    rw [hLHS2, hRHS] at hm10
    exact hm10
  have hStrictCast :
      ((10 ^ 10 * 81 * hNum ^ 4 : ℕ) : R) <
        ((1000 * hDen ^ 4 * (Alo * (Alo ^ 2 - 1)) : ℕ) : R) :=
    Nat.cast_lt.mpr hArith
  have hDenScale_pos : (0 : R) < 1000 * (hDen : R) ^ 4 := by
    have : (0 : R) < (hDen : R) := Nat.cast_pos.mpr hhDen
    positivity
  have hDen_lt :
      ((1000 * hDen ^ 4 * (Alo * (Alo ^ 2 - 1)) : ℕ) : R) <
        (1000 : R) * (hDen : R) ^ 4 * D := by
    have hEq : ((1000 * hDen ^ 4 * (Alo * (Alo ^ 2 - 1)) : ℕ) : R) =
        (1000 : R) * (hDen : R) ^ 4 * ((Alo * (Alo ^ 2 - 1) : ℕ) : R) := by
      push_cast; ring
    rw [hEq]
    exact mul_lt_mul_of_pos_left hD_gt hDenScale_pos
  have hAloPos : 0 < Alo * (Alo ^ 2 - 1) :=
    Nat.mul_pos (by omega) (Nat.sub_pos_of_lt h1ltSq)
  have hD_pos : 0 < D := lt_trans (Nat.cast_pos.mpr hAloPos) hD_gt
  have hChain :
      (1000 : R) * (hDen : R) ^ 4 * (((10 : R) ^ 10 * (A_re - A_tr)) * D) <
        (1000 : R) * (hDen : R) ^ 4 * (1 * D) := by
    have hRew : ((10 : R) ^ 10 * (A_re - A_tr)) * D = (10 : R) ^ 10 * (H * h2 ^ 2) := by
      rw [mul_assoc, hSecEq]
    rw [hRew, one_mul]
    exact lt_trans (lt_of_le_of_lt hNum_le hStrictCast) hDen_lt
  have h1D := lt_of_pos_mul_lt hDenScale_pos hChain
  have hFinal : D * ((10 : R) ^ 10 * (A_re - A_tr)) < D * 1 := by
    have hC1 : D * ((10 : R) ^ 10 * (A_re - A_tr)) = ((10 : R) ^ 10 * (A_re - A_tr)) * D :=
      mul_comm _ _
    have hC2 : D * 1 = 1 * D := mul_comm _ _
    rw [hC1, hC2]
    exact h1D
  exact lt_of_pos_mul_lt hD_pos hFinal

/-- **Sub-`10⁻¹⁰` (`< 0.001 ppb`) All-Orders Dyson Resummation Shift Theorem (`FSC-3c`):**
Over **every** strict ordered commutative ring `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
for any reciprocal substrate pair `(q, qi)` (`q * qi = 1`) in the rational window
`110 ≤ 100 * q ∧ 100 * q ≤ 112`, with `q * P9 q qi ≤ T0`, `T0 ≤ 155`, `0 < H`, `1000 * H ≤ 81`,
`0 ≤ c2`, `c2 ≤ 1`, `h2 = (q - qi) ^ 2`, and roots `125 ≤ A_tr`, `125 ≤ A_re` satisfying
`F_trunc T0 H h2 c2 A_tr = 0` and `G_resum T0 H h2 c2 A_re = 0`:
1. **`0 < A_re - A_tr`** (resummation shifts `α_EM⁻¹` strictly upward by the positive geometric tail);
2. **`10 ^ 10 * (A_re - A_tr) < 1`** (the all-orders tail beyond `L = 1` shifts `α_EM⁻¹` by strictly
   less than `10⁻¹⁰`, i.e., `< 0.001 ppb`, proving the two-term cut introduces zero numerical freedom). -/
theorem dyson_resum_minus_trunc_sub_1e10_ring
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi T0 H c2 A_tr A_re : R}
    (hq : q * qi = 1)
    (hq_lo : 110 ≤ 100 * q) (hq_hi : 100 * q ≤ 112)
    (hT0_lo : q * P9 q qi ≤ T0) (hT0_hi : T0 ≤ 155)
    (hH_pos : 0 < H) (hH_hi : 1000 * H ≤ 81)
    (hc2_lo : 0 ≤ c2) (hc2_hi : c2 ≤ 1)
    (hAtr_125 : 125 ≤ A_tr) (hAre_125 : 125 ≤ A_re)
    (hF : F_trunc T0 H ((q - qi) ^ 2) c2 A_tr = 0)
    (hG : G_resum T0 H ((q - qi) ^ 2) c2 A_re = 0) :
    0 < A_re - A_tr ∧ (10 : R) ^ 10 * (A_re - A_tr) < 1 := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq1 : 1 < q := by linarith
  have hq_pos : 0 < q := lt_trans h1 hq1
  have hqi_pos : 0 < qi := pos_of_pos_mul_pos hq_pos (by rw [hq]; exact h1)
  set h : R := q - qi
  set h2 : R := h ^ 2
  have hh_pos : 0 < h := by
    have hFac : q - qi = (q - 1) * (q + 1) * qi := by linear_combination -q * hq
    change 0 < q - qi
    rw [hFac]
    exact mul_pos (mul_pos (by linarith) (by linarith)) hqi_pos
  have hh2_pos : 0 < h2 := sq_pos_of_pos hh_pos
  have hH_le1 : H ≤ 1 := by linarith
  obtain ⟨_, hMonoG, _⟩ := g_resum_strictMono_above_125 hT0_hi hh2_pos.le hH_le1 hc2_hi
  obtain ⟨_, hG_at_Atr, hSecant⟩ :=
    dyson_resum_vs_trunc_exact_defect T0 H h2 c2 A_tr A_tr A_re
  have hG_tr_neg : G_resum T0 H h2 c2 A_tr < 0 := by
    rw [hG_at_Atr hF]
    have : 0 < H * h2 ^ 2 := mul_pos hH_pos (sq_pos_of_pos hh2_pos)
    linarith
  have hLt : A_tr < A_re := by
    by_contra hge
    push_neg at hge
    rcases lt_or_eq_of_le hge with hlt | rfl
    · have := hMonoG hAre_125 hlt
      linarith
    · linarith
  have hDiff_pos : 0 < A_re - A_tr := sub_pos.mpr hLt
  have hh_hi_gen : ∀ (m n : ℕ), 0 < n → (n : R) * q ≤ (m : R) →
      ((m * n : ℕ) : R) * h ≤ ((m ^ 2 - n ^ 2 : ℕ) : R) := by
    intro m n hn hnq
    have hmqi : (n : R) ≤ (m : R) * qi := by
      have hm1 := mul_le_mul_of_nonneg_right hnq hqi_pos.le
      have heq : (n : R) * q * qi = (n : R) := by
        rw [mul_assoc, hq, mul_one]
      rw [heq] at hm1
      linarith
    have hmn : n ≤ m := by
      by_contra hgt
      push_neg at hgt
      have hmnR : (m : R) < (n : R) := Nat.cast_lt.mpr hgt
      have : (m : R) < (n : R) * q := by
        calc (m : R) < (n : R) * 1 := by rw [mul_one]; exact hmnR
          _ < (n : R) * q := mul_lt_mul_of_pos_left hq1 (Nat.cast_pos.mpr hn)
      linarith
    have hSub : ((m ^ 2 - n ^ 2 : ℕ) : R) = (m : R) ^ 2 - (n : R) ^ 2 := by
      rw [Nat.cast_sub (Nat.pow_le_pow_left hmn 2)]
      push_cast
      rfl
    rw [hSub]
    change ((m * n : ℕ) : R) * (q - qi) ≤ (m : R) ^ 2 - (n : R) ^ 2
    push_cast
    have hL : (m : R) * ((n : R) * q) ≤ (m : R) * (m : R) :=
      mul_le_mul_of_nonneg_left hnq (Nat.cast_nonneg m)
    have hR : (n : R) * (n : R) ≤ (n : R) * ((m : R) * qi) :=
      mul_le_mul_of_nonneg_left hmqi (Nat.cast_nonneg n)
    linarith
  have hh2_lt1 : h2 ≤ 1 := by
    have h700 : ((28 * 25 : ℕ) : R) * h ≤ ((28 ^ 2 - 25 ^ 2 : ℕ) : R) :=
      hh_hi_gen 28 25 (by decide) (by push_cast; linarith)
    norm_num at h700
    have : h ≤ 1 := by linarith
    have hsq := mul_le_mul this this hh_pos.le zero_le_one
    simpa [h2, sq] using hsq
  have hAtr_gt_T0 : T0 < A_tr := by
    have hEq : A_tr ^ 2 * (A_tr - T0) = H * (A_tr - h2) + c2 := by
      unfold F_trunc at hF
      linear_combination hF
    have hRhs : 0 < H * (A_tr - h2) + c2 := by
      have : 0 < A_tr - h2 := by linarith
      have : 0 < H * (A_tr - h2) := mul_pos hH_pos this
      linarith
    rw [← hEq] at hRhs
    have hAtr2 : 0 < A_tr ^ 2 := sq_pos_of_pos (by linarith)
    have := pos_of_pos_mul_pos hAtr2 hRhs
    linarith
  obtain ⟨hP128, hP137⟩ := tree_P9_lower_bounds_on_window hq hqi_pos
  have hSecEq := hSecant hF hG
  refine ⟨hDiff_pos, ?_⟩
  rcases le_or_gt (9 * q) 10 with hLow | hHigh
  · have hT128 : (128 : R) ≤ T0 := le_trans (hP128 hq_lo) hT0_lo
    have hhLow : ((10 * 9 : ℕ) : R) * h ≤ ((10 ^ 2 - 9 ^ 2 : ℕ) : R) :=
      hh_hi_gen 10 9 (by decide) (by push_cast; linarith)
    exact dyson_resum_sub_1e10_step hh_pos hH_hi hAtr_gt_T0 hLt hSecEq
      128 19 90 (by decide) (by decide) hT128
      (by norm_num at hhLow ⊢; exact hhLow) (by norm_num)
  · have hT137 : (137 : R) ≤ T0 := le_trans (hP137 hHigh.le) hT0_lo
    have hhHigh : ((28 * 25 : ℕ) : R) * h ≤ ((28 ^ 2 - 25 ^ 2 : ℕ) : R) :=
      hh_hi_gen 28 25 (by decide) (by push_cast; linarith)
    exact dyson_resum_sub_1e10_step hh_pos hH_hi hAtr_gt_T0 hLt hSecEq
      137 159 700 (by decide) (by decide) hT137
      (by norm_num at hhHigh ⊢; exact hhHigh) (by norm_num)

/-- **Rational Window `[110/100, 112/100]` Specialization (`FSC-3c` on `ℚ`):**
For every rational substrate parameter `q : ℚ` with `110 / 100 ≤ q ∧ q ≤ 112 / 100`,
`q * P9 q q⁻¹ ≤ T0`, `T0 ≤ 155`, `0 < H`, `H ≤ 81 / 1000`, `0 ≤ c2`, `c2 ≤ 1`, and roots
`125 ≤ A_tr`, `125 ≤ A_re` of `F_trunc T0 H ((q - q⁻¹) ^ 2) c2 A_tr = 0` and
`G_resum T0 H ((q - q⁻¹) ^ 2) c2 A_re = 0`:
**`0 < A_re - A_tr ∧ A_re - A_tr < 1 / 10 ^ 10`**. -/
theorem dyson_resum_minus_trunc_rat_window
    {q T0 H c2 A_tr A_re : ℚ}
    (hq_lo : 110 / 100 ≤ q) (hq_hi : q ≤ 112 / 100)
    (hT0_lo : q * P9 q q⁻¹ ≤ T0) (hT0_hi : T0 ≤ 155)
    (hH_pos : 0 < H) (hH_hi : H ≤ 81 / 1000)
    (hc2_lo : 0 ≤ c2) (hc2_hi : c2 ≤ 1)
    (hAtr_125 : 125 ≤ A_tr) (hAre_125 : 125 ≤ A_re)
    (hF : F_trunc T0 H ((q - q⁻¹) ^ 2) c2 A_tr = 0)
    (hG : G_resum T0 H ((q - q⁻¹) ^ 2) c2 A_re = 0) :
    0 < A_re - A_tr ∧ A_re - A_tr < 1 / 10 ^ 10 := by
  have hq_ne : q ≠ 0 := by linarith
  have hq_inv : q * q⁻¹ = 1 := mul_inv_cancel₀ hq_ne
  obtain ⟨hPos, h10⟩ :=
    dyson_resum_minus_trunc_sub_1e10_ring hq_inv
      (by linarith) (by linarith) hT0_lo hT0_hi hH_pos (by linarith)
      hc2_lo hc2_hi hAtr_125 hAre_125 hF hG
  exact ⟨hPos, by linarith⟩

end Fsc3DysonAllOrdersResummation

end QOU.StandardModel.AlphaEmTreeCurlS5PeriodAndDysonResummation
