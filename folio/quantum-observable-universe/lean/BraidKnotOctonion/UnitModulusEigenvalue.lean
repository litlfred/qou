import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Ring.Int.Defs
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.GroupWithZero.Basic

/-!
# Unit-modulus eigenvalues on V_{(2,1)} and Borromean fixed point

## Main results

1. **Hecke determinant**: `det(σ) = q·(−q⁻¹) = −1` on every 2-dim
   Wedderburn block (the eigenvalues of `σ` are `q`, `−q⁻¹`).
2. **Even-length determinant**: a product of `2k` generators has
   `det = (−1)^{2k} = 1`, so its eigenvalues satisfy `λ₁λ₂ = 1`
   (the unit-circle condition together with `|tr| ≤ 2`).
3. **Borromean trace (corrected 2026-11-16)**: on an explicit model of
   `V_{(2,1)}` the Borromean braid `β_Bor = (σ₁σ₂⁻¹)³` has
   `χ_{(2,1)}(β_Bor) = −(q⁴−q²+1)(q⁸−2q⁶−2q²+1)/q⁶`.  This is `+2` at
   `q = 1`, `≈ 1.994` at the substrate `q₀`, and `−1573/64` at `q = 2`.
   The earlier claim `χ_{(2,1)}(β_Bor) = −2` (eigenvalue `−1`) is false,
   and so is unit modulus for every even word: `σ₁²` has eigenvalues
   `q², q⁻²`.  Also `χ_{(2,1)}(σ₁σ₂) = −1` for every `q`, so with
   `det = 1` its eigenvalues are the primitive cube roots of unity.

## Disposition (integrity)

The previous version carried two `def … : True := trivial`
placeholders (`borromean_trace_21_eq_neg_two`,
`all_positive_trace_positive`) — vacuous, and forbidden by AGENTS.md
§1a. They are removed. The genuine algebraic content is proved:
`hecke_generator_det_neg_one` (generic field) and `even_braid_det_one`.
The later `borromean_eigenvalue_neg_one` concluded `λ = −1` from the
hypothesis `tr_{(2,1)}(β_Bor) = −2`.  That hypothesis is false (see
result 3), so the theorem was removed on 2026-11-16 and replaced by the
explicit-model computation `borromean_trace_standard`.

## Base ring (§7c)

The first two results need no field; they are stated over the weakest class that
admits them, and the previous `[Field R]` is gone.

* `hecke_generator_det_neg_one` is a **units** identity: the eigenvalue
  `−q⁻¹` only makes sense when `q` is invertible, so `q` is carried as a
  unit `q : Rˣ` over a `CommRing` and the inverse is `Units.inv`, not field
  division. Over a field this is exactly the old `q ≠ 0` hypothesis, so no
  generality is lost and `ℤ[q, q⁻¹]` (where `q` *is* a unit) is now in
  scope.
* The explicit model of `V_{(2,1)}` divides by `q` and `q² + 1`, so it is
  stated over a field with those two hypotheses.

Only the integer determinant `(−1)^{2k}` uses `ℤ`. No archimedean structure
is needed — `|λ| = 1` is the narrative reading of `λ₁λ₂ = 1` with
`|tr| ≤ 2`, not a Lean hypothesis here.

-- Ref: [leitner2026] Hecke algebra Wedderburn decomposition
-/

namespace QOU.BraidsAndKnots

/-! ## Hecke generator determinant -/

/-- The Hecke relation `σ² = h·σ + 1` forces `det(σ) = −1` on every
    2-dimensional Wedderburn block: the eigenvalues of `σ` are `q` and
    `−q⁻¹` (roots of `x² − h·x − 1`), with product `q·(−q⁻¹) = −1`.

    §7c: a **units** identity over a plain `CommRing` — the second
    eigenvalue is only defined when `q` is invertible, so `q` is carried as
    `q : Rˣ` and the inverse is `Units.inv`. Over a field this is exactly
    the old `q ≠ 0`; unlike the field version it also applies over
    `ℤ[q, q⁻¹]`, where `q` is a unit but no division is available. -/
-- Ref: [leitner2026] Iwahori-Hecke algebra, det on standard rep
theorem hecke_generator_det_neg_one {R : Type*} [CommRing R] (q : Rˣ) :
    (q : R) * (-(↑q⁻¹ : R)) = -1 := by
  rw [mul_neg, Units.mul_inv]

/-! ## Unit modulus for even-length braids -/

/-- A product of an even number `2k` of Hecke generators on `V_{(2,1)}`
    has determinant `(−1)^{2k} = 1` (each generator contributes `−1`).
    Together with `|tr| ≤ 2` this is the unit-circle condition
    `λ₁λ₂ = 1`. -/
-- Ref: [leitner2026] det(σ₁···σ_{2k}) = (−1)^{2k} = 1
theorem even_braid_det_one (n : ℕ) : (-1 : ℤ) ^ (2 * n) = 1 := by
  simp [pow_mul]

section UnitCircleCriterion

/-- **Algebraic unit-circle criterion for a quadratic `X² - χ X + 1` with `λ₁ λ₂ = 1`**
    over any strictly linearly ordered commutative ring `S`:
    1. Non-positive discriminant `χ² - 4 ≤ 0` holds if and only if `|χ| ≤ 2`
       (equivalently `-2 ≤ χ ∧ χ ≤ 2`);
    2. Whenever `2 a = χ` and `4 b² = 4 - χ²` (the real and imaginary parts of
       complex-conjugate roots `a ± i b`), `(2 a)² + (2 b)² = 4` (unit modulus `a² + b² = 1`). -/
theorem unit_circle_discriminant_iff {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] (χ : S) :
    (χ ^ 2 - 4 ≤ 0 ↔ |χ| ≤ 2) ∧
    (|χ| ≤ 2 ↔ -2 ≤ χ ∧ χ ≤ 2) ∧
    (∀ a b : S, 2 * a = χ → 4 * b ^ 2 = 4 - χ ^ 2 →
      (2 * a) ^ 2 + (2 * b) ^ 2 = 4) := by
  refine ⟨?_, abs_le, fun a b ha hb => ?_⟩
  · rw [abs_le]
    constructor
    · intro h
      have hfac : (χ + 2) * (χ - 2) ≤ 0 := by
        linarith [show (χ + 2) * (χ - 2) = χ ^ 2 - 4 by ring]
      constructor
      · by_contra hlt
        push_neg at hlt
        have h1 : χ + 2 < 0 := by linarith
        have h2 : χ - 2 < 0 := by linarith
        have hpos : 0 < (χ + 2) * (χ - 2) := mul_pos_of_neg_of_neg h1 h2
        linarith
      · by_contra hgt
        push_neg at hgt
        have h1 : 0 < χ + 2 := by linarith
        have h2 : 0 < χ - 2 := by linarith
        have hpos : 0 < (χ + 2) * (χ - 2) := mul_pos h1 h2
        linarith
    · rintro ⟨hlo, hhi⟩
      have h1 : 0 ≤ χ + 2 := by linarith
      have h2 : χ - 2 ≤ 0 := by linarith
      have hprod : (χ + 2) * (χ - 2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h1 h2
      linarith [show χ ^ 2 - 4 = (χ + 2) * (χ - 2) by ring]
  · calc
      (2 * a) ^ 2 + (2 * b) ^ 2 = (2 * a) ^ 2 + 4 * b ^ 2 := by ring
      _ = χ ^ 2 + (4 - χ ^ 2) := by rw [ha, hb]
      _ = 4 := by ring

end UnitCircleCriterion

/-! ## Explicit model of `V_{(2,1)}` and the Borromean trace

`σ₁` is diagonal with eigenvalues `q, −q⁻¹`; `σ₂` is the matrix below.
`unitMod_braid` and `unitMod_s2_mul_s2inv` show this is a representation
of `H_3(q)` with `σ₂⁻¹ = σ₂ − (q − q⁻¹)`.  It is the 2-dimensional block,
since `σ₁` has both Hecke eigenvalues. -/

section StandardRep

variable {R : Type*} [Field R]

/-- `σ₁` on `V_{(2,1)}`. -/
def unitModS1 (q : R) : Matrix (Fin 2) (Fin 2) R := !![q, 0; 0, -q⁻¹]

/-- `σ₂` on `V_{(2,1)}`. -/
def unitModS2 (q : R) : Matrix (Fin 2) (Fin 2) R :=
  !![-1 / (q * (q ^ 2 + 1)), 1;
     (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2, q ^ 3 / (q ^ 2 + 1)]

/-- `σ₂⁻¹ = σ₂ − h`, from the Hecke relation. -/
def unitModS2inv (q : R) : Matrix (Fin 2) (Fin 2) R :=
  unitModS2 q - (q - q⁻¹) • (1 : Matrix (Fin 2) (Fin 2) R)

theorem unitMod_s2_mul_s2inv (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    unitModS2 q * unitModS2inv q = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [unitModS2, unitModS2inv, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply] <;>
    (simp only [div_eq_mul_inv, mul_inv, ← inv_pow]) <;>
    (first
      | ring1
      | linear_combination ((q ^ 2 + 1)⁻¹^2*q*(-q⁻¹ + q)) * mul_inv_cancel₀ hq + (q⁻¹^2*(q ^ 2 + 1)⁻¹ - q⁻¹*(q ^ 2 + 1)⁻¹*q + (q ^ 2 + 1)⁻¹*q^2 + (q ^ 2 + 1)⁻¹ + 1) * mul_inv_cancel₀ hq2
      | linear_combination ((q ^ 2 + 1)⁻¹*q) * mul_inv_cancel₀ hq + (-q⁻¹ + q) * mul_inv_cancel₀ hq2
      | linear_combination ((q ^ 2 + 1)⁻¹^2*q⁻¹*(q - 1)*(q + 1)*(q^2 - q + 1)*(q^2 + q + 1)) * mul_inv_cancel₀ hq2 + (-(q ^ 2 + 1)⁻¹^2*q*((q ^ 2 + 1)⁻¹*q^2 - 1)*(q^2 - q + 1)*(q^2 + q + 1)) * mul_inv_cancel₀ hq
      | linear_combination (q⁻¹*q*((q ^ 2 + 1)⁻¹*q^4 + (q ^ 2 + 1)⁻¹ + 1)) * mul_inv_cancel₀ hq2 + (-(q ^ 2 + 1)⁻¹^2*q^6 - (q ^ 2 + 1)⁻¹^2*q^4 - (q ^ 2 + 1)⁻¹^2*q^2 - (q ^ 2 + 1)⁻¹^2 + (q ^ 2 + 1)⁻¹*q^4 + 1) * mul_inv_cancel₀ hq
      | linear_combination (-q⁻¹*(q ^ 2 + 1)⁻¹^2) * mul_inv_cancel₀ hq + (q⁻¹*(q ^ 2 + 1)⁻¹*q^2) * mul_inv_cancel₀ hq2
      | linear_combination (q⁻¹*q) * mul_inv_cancel₀ hq2
      | linear_combination (q⁻¹*(q ^ 2 + 1)⁻¹^2*q*(q^2 - q + 1)*(q^2 + q + 1)) * mul_inv_cancel₀ hq2
      | linear_combination ((q ^ 2 + 1)⁻¹^2*q*(q⁻¹*q^3 + q⁻¹*q + q^4 + q^2 + 1)) * mul_inv_cancel₀ hq + (-q⁻¹^2*(q ^ 2 + 1)⁻¹*q^3) * mul_inv_cancel₀ hq2
      | linear_combination (-(q ^ 2 + 1)⁻¹*(q^2 + 1)) * mul_inv_cancel₀ hq + (-1) * mul_inv_cancel₀ hq2
      | linear_combination ((q ^ 2 + 1)⁻¹*q^2) * mul_inv_cancel₀ hq + (q*(-q⁻¹ + q)) * mul_inv_cancel₀ hq2
      | linear_combination (-q⁻¹*(q ^ 2 + 1)⁻¹*q) * mul_inv_cancel₀ hq + (-q⁻¹*(-q⁻¹ + q)) * mul_inv_cancel₀ hq2)

/-- The braid relation `σ₁σ₂σ₁ = σ₂σ₁σ₂` holds in the model. -/
theorem unitMod_braid (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    unitModS1 q * unitModS2 q * unitModS1 q = unitModS2 q * unitModS1 q * unitModS2 q := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [unitModS1, unitModS2, Matrix.mul_apply, Fin.sum_univ_two] <;>
    (simp only [div_eq_mul_inv, mul_inv, ← inv_pow]) <;>
    (first
      | ring1
      | linear_combination ((q ^ 2 + 1)⁻¹^2*q*(-q⁻¹ + q)) * mul_inv_cancel₀ hq + (q⁻¹^2*(q ^ 2 + 1)⁻¹ - q⁻¹*(q ^ 2 + 1)⁻¹*q + (q ^ 2 + 1)⁻¹*q^2 + (q ^ 2 + 1)⁻¹ + 1) * mul_inv_cancel₀ hq2
      | linear_combination ((q ^ 2 + 1)⁻¹*q) * mul_inv_cancel₀ hq + (-q⁻¹ + q) * mul_inv_cancel₀ hq2
      | linear_combination ((q ^ 2 + 1)⁻¹^2*q⁻¹*(q - 1)*(q + 1)*(q^2 - q + 1)*(q^2 + q + 1)) * mul_inv_cancel₀ hq2 + (-(q ^ 2 + 1)⁻¹^2*q*((q ^ 2 + 1)⁻¹*q^2 - 1)*(q^2 - q + 1)*(q^2 + q + 1)) * mul_inv_cancel₀ hq
      | linear_combination (q⁻¹*q*((q ^ 2 + 1)⁻¹*q^4 + (q ^ 2 + 1)⁻¹ + 1)) * mul_inv_cancel₀ hq2 + (-(q ^ 2 + 1)⁻¹^2*q^6 - (q ^ 2 + 1)⁻¹^2*q^4 - (q ^ 2 + 1)⁻¹^2*q^2 - (q ^ 2 + 1)⁻¹^2 + (q ^ 2 + 1)⁻¹*q^4 + 1) * mul_inv_cancel₀ hq
      | linear_combination (-q⁻¹*(q ^ 2 + 1)⁻¹^2) * mul_inv_cancel₀ hq + (q⁻¹*(q ^ 2 + 1)⁻¹*q^2) * mul_inv_cancel₀ hq2
      | linear_combination (q⁻¹*q) * mul_inv_cancel₀ hq2
      | linear_combination (q⁻¹*(q ^ 2 + 1)⁻¹^2*q*(q^2 - q + 1)*(q^2 + q + 1)) * mul_inv_cancel₀ hq2
      | linear_combination ((q ^ 2 + 1)⁻¹^2*q*(q⁻¹*q^3 + q⁻¹*q + q^4 + q^2 + 1)) * mul_inv_cancel₀ hq + (-q⁻¹^2*(q ^ 2 + 1)⁻¹*q^3) * mul_inv_cancel₀ hq2
      | linear_combination (-(q ^ 2 + 1)⁻¹*(q^2 + 1)) * mul_inv_cancel₀ hq + (-1) * mul_inv_cancel₀ hq2
      | linear_combination ((q ^ 2 + 1)⁻¹*q^2) * mul_inv_cancel₀ hq + (q*(-q⁻¹ + q)) * mul_inv_cancel₀ hq2
      | linear_combination (-q⁻¹*(q ^ 2 + 1)⁻¹*q) * mul_inv_cancel₀ hq + (-q⁻¹*(-q⁻¹ + q)) * mul_inv_cancel₀ hq2)

/-- `χ_{(2,1)}(σ₁σ₂) = −1` for every `q`. -/
theorem unitMod_trace_s1s2 (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    Matrix.trace (unitModS1 q * unitModS2 q) = -1 := by
  simp [unitModS1, unitModS2, Matrix.trace, Fin.sum_univ_two]
  simp only [div_eq_mul_inv, mul_inv, ← inv_pow]
  first
    | ring1
    | linear_combination ((q ^ 2 + 1)⁻¹^2*q*(-q⁻¹ + q)) * mul_inv_cancel₀ hq + (q⁻¹^2*(q ^ 2 + 1)⁻¹ - q⁻¹*(q ^ 2 + 1)⁻¹*q + (q ^ 2 + 1)⁻¹*q^2 + (q ^ 2 + 1)⁻¹ + 1) * mul_inv_cancel₀ hq2
    | linear_combination ((q ^ 2 + 1)⁻¹*q) * mul_inv_cancel₀ hq + (-q⁻¹ + q) * mul_inv_cancel₀ hq2
    | linear_combination ((q ^ 2 + 1)⁻¹^2*q⁻¹*(q - 1)*(q + 1)*(q^2 - q + 1)*(q^2 + q + 1)) * mul_inv_cancel₀ hq2 + (-(q ^ 2 + 1)⁻¹^2*q*((q ^ 2 + 1)⁻¹*q^2 - 1)*(q^2 - q + 1)*(q^2 + q + 1)) * mul_inv_cancel₀ hq
    | linear_combination (q⁻¹*q*((q ^ 2 + 1)⁻¹*q^4 + (q ^ 2 + 1)⁻¹ + 1)) * mul_inv_cancel₀ hq2 + (-(q ^ 2 + 1)⁻¹^2*q^6 - (q ^ 2 + 1)⁻¹^2*q^4 - (q ^ 2 + 1)⁻¹^2*q^2 - (q ^ 2 + 1)⁻¹^2 + (q ^ 2 + 1)⁻¹*q^4 + 1) * mul_inv_cancel₀ hq
    | linear_combination (-q⁻¹*(q ^ 2 + 1)⁻¹^2) * mul_inv_cancel₀ hq + (q⁻¹*(q ^ 2 + 1)⁻¹*q^2) * mul_inv_cancel₀ hq2
    | linear_combination (q⁻¹*q) * mul_inv_cancel₀ hq2
    | linear_combination (q⁻¹*(q ^ 2 + 1)⁻¹^2*q*(q^2 - q + 1)*(q^2 + q + 1)) * mul_inv_cancel₀ hq2
    | linear_combination ((q ^ 2 + 1)⁻¹^2*q*(q⁻¹*q^3 + q⁻¹*q + q^4 + q^2 + 1)) * mul_inv_cancel₀ hq + (-q⁻¹^2*(q ^ 2 + 1)⁻¹*q^3) * mul_inv_cancel₀ hq2
    | linear_combination (-(q ^ 2 + 1)⁻¹*(q^2 + 1)) * mul_inv_cancel₀ hq + (-1) * mul_inv_cancel₀ hq2
    | linear_combination ((q ^ 2 + 1)⁻¹*q^2) * mul_inv_cancel₀ hq + (q*(-q⁻¹ + q)) * mul_inv_cancel₀ hq2
    | linear_combination (-q⁻¹*(q ^ 2 + 1)⁻¹*q) * mul_inv_cancel₀ hq + (-q⁻¹*(-q⁻¹ + q)) * mul_inv_cancel₀ hq2

/-- `σ₁σ₂⁻¹` in the model. -/
def unitModBor (q : R) : Matrix (Fin 2) (Fin 2) R :=
  !![-q ^ 4 / (q ^ 2 + 1), q;
     -(q ^ 4 + q ^ 2 + 1) / (q * (q ^ 2 + 1) ^ 2), -1 / (q ^ 2 * (q ^ 2 + 1))]

theorem unitMod_s1_mul_s2inv (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    unitModS1 q * unitModS2inv q = unitModBor q := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [unitModS1, unitModS2, unitModS2inv, unitModBor, Matrix.mul_apply,
      Fin.sum_univ_two, Matrix.one_apply] <;>
    (simp only [div_eq_mul_inv, mul_inv, ← inv_pow]) <;>
    (first
      | ring1
      | linear_combination ((q ^ 2 + 1)⁻¹^2*q*(-q⁻¹ + q)) * mul_inv_cancel₀ hq + (q⁻¹^2*(q ^ 2 + 1)⁻¹ - q⁻¹*(q ^ 2 + 1)⁻¹*q + (q ^ 2 + 1)⁻¹*q^2 + (q ^ 2 + 1)⁻¹ + 1) * mul_inv_cancel₀ hq2
      | linear_combination ((q ^ 2 + 1)⁻¹*q) * mul_inv_cancel₀ hq + (-q⁻¹ + q) * mul_inv_cancel₀ hq2
      | linear_combination ((q ^ 2 + 1)⁻¹^2*q⁻¹*(q - 1)*(q + 1)*(q^2 - q + 1)*(q^2 + q + 1)) * mul_inv_cancel₀ hq2 + (-(q ^ 2 + 1)⁻¹^2*q*((q ^ 2 + 1)⁻¹*q^2 - 1)*(q^2 - q + 1)*(q^2 + q + 1)) * mul_inv_cancel₀ hq
      | linear_combination (q⁻¹*q*((q ^ 2 + 1)⁻¹*q^4 + (q ^ 2 + 1)⁻¹ + 1)) * mul_inv_cancel₀ hq2 + (-(q ^ 2 + 1)⁻¹^2*q^6 - (q ^ 2 + 1)⁻¹^2*q^4 - (q ^ 2 + 1)⁻¹^2*q^2 - (q ^ 2 + 1)⁻¹^2 + (q ^ 2 + 1)⁻¹*q^4 + 1) * mul_inv_cancel₀ hq
      | linear_combination (-q⁻¹*(q ^ 2 + 1)⁻¹^2) * mul_inv_cancel₀ hq + (q⁻¹*(q ^ 2 + 1)⁻¹*q^2) * mul_inv_cancel₀ hq2
      | linear_combination (q⁻¹*q) * mul_inv_cancel₀ hq2
      | linear_combination (q⁻¹*(q ^ 2 + 1)⁻¹^2*q*(q^2 - q + 1)*(q^2 + q + 1)) * mul_inv_cancel₀ hq2
      | linear_combination ((q ^ 2 + 1)⁻¹^2*q*(q⁻¹*q^3 + q⁻¹*q + q^4 + q^2 + 1)) * mul_inv_cancel₀ hq + (-q⁻¹^2*(q ^ 2 + 1)⁻¹*q^3) * mul_inv_cancel₀ hq2
      | linear_combination (-(q ^ 2 + 1)⁻¹*(q^2 + 1)) * mul_inv_cancel₀ hq + (-1) * mul_inv_cancel₀ hq2
      | linear_combination ((q ^ 2 + 1)⁻¹*q^2) * mul_inv_cancel₀ hq + (q*(-q⁻¹ + q)) * mul_inv_cancel₀ hq2
      | linear_combination (-q⁻¹*(q ^ 2 + 1)⁻¹*q) * mul_inv_cancel₀ hq + (-q⁻¹*(-q⁻¹ + q)) * mul_inv_cancel₀ hq2)

/-- **Borromean trace on `V_{(2,1)}`.**
    `χ_{(2,1)}((σ₁σ₂⁻¹)³) = −(q⁴−q²+1)(q⁸−2q⁶−2q²+1)/q⁶`.
    At `q = 1` this is `2`, so the eigenvalues are near `+1`, not `−1`. -/
-- Ref: [leitner2026] prop:unit-modulus-eigenvalue (corrected 2026-11-16)
theorem borromean_trace_standard (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    Matrix.trace ((unitModS1 q * unitModS2inv q) * (unitModS1 q * unitModS2inv q)
        * (unitModS1 q * unitModS2inv q))
      = -((q ^ 4 - q ^ 2 + 1) * (q ^ 8 - 2 * q ^ 6 - 2 * q ^ 2 + 1)) / q ^ 6 := by
  rw [unitMod_s1_mul_s2inv q hq hq2]
  simp only [unitModBor, Matrix.trace, Matrix.diag, Fin.sum_univ_two, Matrix.mul_apply,
    Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.empty_val', Matrix.cons_val_fin_one]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (q^23*q⁻¹^11*(q ^ 2 + 1)⁻¹^3 + q^22*q⁻¹^10*(q ^ 2 + 1)⁻¹^3
      + q^21*q⁻¹^9*(q ^ 2 + 1)⁻¹^3 + q^20*q⁻¹^8*(q ^ 2 + 1)⁻¹^3 - 3*q^19*q⁻¹^11*(q ^ 2 + 1)⁻¹^3
      + q^19*q⁻¹^7*(q ^ 2 + 1)⁻¹^3 - 3*q^18*q⁻¹^10*(q ^ 2 + 1)⁻¹^3 + q^18*q⁻¹^6*(q ^ 2
      + 1)⁻¹^3 - 3*q^17*q⁻¹^11*(q ^ 2 + 1)⁻¹^3 - q^17*q⁻¹^11 - 3*q^17*q⁻¹^9*(q ^ 2 + 1)⁻¹^3
      + q^17*q⁻¹^5*(q ^ 2 + 1)⁻¹^3 - 3*q^16*q⁻¹^10*(q ^ 2
      + 1)⁻¹^3 - q^16*q⁻¹^10 - 3*q^16*q⁻¹^8*(q ^ 2 + 1)⁻¹^3 + q^16*q⁻¹^4*(q ^ 2
      + 1)⁻¹^3 - 3*q^15*q⁻¹^11*(q ^ 2 + 1)⁻¹^3 + 3*q^15*q⁻¹^11 - 3*q^15*q⁻¹^9*(q ^ 2
      + 1)⁻¹^3 - q^15*q⁻¹^9 - 3*q^15*q⁻¹^7*(q ^ 2 + 1)⁻¹^3 + q^15*q⁻¹^3*(q ^ 2
      + 1)⁻¹^3 - 3*q^14*q⁻¹^10*(q ^ 2 + 1)⁻¹^3 + 3*q^14*q⁻¹^10 - 3*q^14*q⁻¹^8*(q ^ 2
      + 1)⁻¹^3 - q^14*q⁻¹^8 - 3*q^14*q⁻¹^6*(q ^ 2 + 1)⁻¹^3 + q^14*q⁻¹^2*(q ^ 2
      + 1)⁻¹^3 - 3*q^13*q⁻¹^11*(q ^ 2 + 1)⁻¹^3 - 3*q^13*q⁻¹^11 - 3*q^13*q⁻¹^9*(q ^ 2 + 1)⁻¹^3
      + 3*q^13*q⁻¹^9 - 3*q^13*q⁻¹^7*(q ^ 2 + 1)⁻¹^3 - q^13*q⁻¹^7 - 3*q^13*q⁻¹^5*(q ^ 2 + 1)⁻¹^3
      + q^13*q⁻¹*(q ^ 2 + 1)⁻¹^3 - 3*q^12*q⁻¹^10*(q ^ 2
      + 1)⁻¹^3 - 3*q^12*q⁻¹^10 - 3*q^12*q⁻¹^8*(q ^ 2 + 1)⁻¹^3
      + 3*q^12*q⁻¹^8 - 3*q^12*q⁻¹^6*(q ^ 2 + 1)⁻¹^3 - q^12*q⁻¹^6 - 3*q^12*q⁻¹^4*(q ^ 2 + 1)⁻¹^3
      + q^12*(q ^ 2 + 1)⁻¹^3 - 3*q^11*q⁻¹^11*(q ^ 2 + 1)⁻¹^3
      + 4*q^11*q⁻¹^11 - 3*q^11*q⁻¹^9*(q ^ 2 + 1)⁻¹^3 - 3*q^11*q⁻¹^9 - 3*q^11*q⁻¹^7*(q ^ 2
      + 1)⁻¹^3 + 3*q^11*q⁻¹^7 - 3*q^11*q⁻¹^5*(q ^ 2 + 1)⁻¹^3 - 3*q^11*q⁻¹^3*(q ^ 2
      + 1)⁻¹^3 - 3*q^10*q⁻¹^10*(q ^ 2 + 1)⁻¹^3 + 4*q^10*q⁻¹^10 - 3*q^10*q⁻¹^8*(q ^ 2
      + 1)⁻¹^3 - 3*q^10*q⁻¹^8 - 3*q^10*q⁻¹^6*(q ^ 2 + 1)⁻¹^3 + 3*q^10*q⁻¹^6 - 3*q^10*q⁻¹^4*(q ^ 2
      + 1)⁻¹^3 - 3*q^10*q⁻¹^2*(q ^ 2 + 1)⁻¹^3 - 3*q^9*q⁻¹^11*(q ^ 2
      + 1)⁻¹^3 - 3*q^9*q⁻¹^11 - 3*q^9*q⁻¹^9*(q ^ 2 + 1)⁻¹^3 + 4*q^9*q⁻¹^9 - 3*q^9*q⁻¹^7*(q ^ 2
      + 1)⁻¹^3 - 3*q^9*q⁻¹^7 - 3*q^9*q⁻¹^5*(q ^ 2 + 1)⁻¹^3 - 3*q^9*q⁻¹^3*(q ^ 2
      + 1)⁻¹^3 - 3*q^9*q⁻¹*(q ^ 2 + 1)⁻¹^3 - 3*q^8*q⁻¹^10*(q ^ 2
      + 1)⁻¹^3 - 3*q^8*q⁻¹^10 - 3*q^8*q⁻¹^8*(q ^ 2 + 1)⁻¹^3 + 4*q^8*q⁻¹^8 - 3*q^8*q⁻¹^6*(q ^ 2
      + 1)⁻¹^3 - 3*q^8*q⁻¹^6 - 3*q^8*q⁻¹^4*(q ^ 2 + 1)⁻¹^3 - 3*q^8*q⁻¹^2*(q ^ 2 + 1)⁻¹^3
      + 3*q^7*q⁻¹^11 - 3*q^7*q⁻¹^9*(q ^ 2 + 1)⁻¹^3 - 3*q^7*q⁻¹^9 - 3*q^7*q⁻¹^7*(q ^ 2 + 1)⁻¹^3
      + 4*q^7*q⁻¹^7 - 3*q^7*q⁻¹^5*(q ^ 2 + 1)⁻¹^3 - 3*q^7*q⁻¹^3*(q ^ 2
      + 1)⁻¹^3 - 3*q^7*q⁻¹*(q ^ 2 + 1)⁻¹^3 + 3*q^6*q⁻¹^10 - 3*q^6*q⁻¹^8*(q ^ 2
      + 1)⁻¹^3 - 3*q^6*q⁻¹^8 - 3*q^6*q⁻¹^6*(q ^ 2 + 1)⁻¹^3 + 4*q^6*q⁻¹^6 - 3*q^6*q⁻¹^4*(q ^ 2
      + 1)⁻¹^3 - 3*q^6*q⁻¹^2*(q ^ 2 + 1)⁻¹^3 + q^5*q⁻¹^11*(q ^ 2 + 1)⁻¹^3 - q^5*q⁻¹^11
      + 3*q^5*q⁻¹^9 - 3*q^5*q⁻¹^7*(q ^ 2 + 1)⁻¹^3 - 3*q^5*q⁻¹^7 - 3*q^5*q⁻¹^5*(q ^ 2
      + 1)⁻¹^3 - 3*q^5*q⁻¹^3*(q ^ 2 + 1)⁻¹^3 - 3*q^5*q⁻¹*(q ^ 2 + 1)⁻¹^3 + q^4*q⁻¹^10*(q ^ 2
      + 1)⁻¹^3 - q^4*q⁻¹^10 + 3*q^4*q⁻¹^8 - 3*q^4*q⁻¹^6*(q ^ 2
      + 1)⁻¹^3 - 3*q^4*q⁻¹^6 - 3*q^4*q⁻¹^4*(q ^ 2 + 1)⁻¹^3 + q^3*q⁻¹^9*(q ^ 2
      + 1)⁻¹^3 - q^3*q⁻¹^9 + 3*q^3*q⁻¹^7 - 3*q^3*q⁻¹^5*(q ^ 2 + 1)⁻¹^3 - 3*q^3*q⁻¹^3*(q ^ 2
      + 1)⁻¹^3 + q^2*q⁻¹^8*(q ^ 2 + 1)⁻¹^3 - q^2*q⁻¹^8 + 3*q^2*q⁻¹^6 - 3*q^2*q⁻¹^4*(q ^ 2
      + 1)⁻¹^3 + q*q⁻¹^7*(q ^ 2 + 1)⁻¹^3 - q*q⁻¹^7 - 3*q*q⁻¹^3*(q ^ 2 + 1)⁻¹^3 + q⁻¹^6*(q ^ 2
      + 1)⁻¹^3 - q⁻¹^6) * (mul_inv_cancel₀ hq) + (-q^6*q⁻¹^12*(q^4 - q^2
      + 1)*(q^8 - 2*q^6 - 2*q^2 + 1)*(q^4*(q ^ 2 + 1)⁻¹^2 + 2*q^2*(q ^ 2 + 1)⁻¹^2 + q^2*(q ^ 2
      + 1)⁻¹ + (q ^ 2 + 1)⁻¹^2 + (q ^ 2 + 1)⁻¹ + 1)) * (mul_inv_cancel₀ hq2)

/-- `σ₁⁻¹ = σ₁ − (q − q⁻¹)` on `V_{(2,1)}`. -/
def unitModS1inv (q : R) : Matrix (Fin 2) (Fin 2) R := !![q⁻¹, 0; 0, -q]

theorem unitMod_s1_mul_s1inv (q : R) (hq : q ≠ 0) :
    unitModS1 q * unitModS1inv q = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [unitModS1, unitModS1inv, Matrix.mul_apply, Fin.sum_univ_two,
      mul_inv_cancel₀ hq, inv_mul_cancel₀ hq]

/-- Evaluation of a signed 3-strand generator `(i, ε)` (`i ∈ Fin 2`, `ε = true` for `σ_{i+1}`,
    `ε = false` for `σ_{i+1}⁻¹`) on the standard representation `V_{(2,1)}`. -/
def unitModLetter (q : R) (p : Fin 2 × Bool) : Matrix (Fin 2) (Fin 2) R :=
  match p.1.val, p.2 with
  | 0, true  => unitModS1 q
  | 0, false => unitModS1inv q
  | _, true  => unitModS2 q
  | _, false => unitModS2inv q

/-- Evaluation `ρ_{(2,1)}(β)` of any signed 3-strand braid word `β` on `V_{(2,1)}`. -/
def unitModEval (q : R) : List (Fin 2 × Bool) → Matrix (Fin 2) (Fin 2) R
  | [] => 1
  | p :: rest => unitModLetter q p * unitModEval q rest

theorem unitMod_det_s2 (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    Matrix.det (unitModS2 q) = -1 := by
  have hq1 : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  have hq2i : (q ^ 2 + 1) * (q ^ 2 + 1)⁻¹ = 1 := mul_inv_cancel₀ hq2
  rw [unitModS2, Matrix.det_fin_two]
  simp only [Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons,
    div_eq_mul_inv, mul_inv, ← inv_pow]
  linear_combination (-q ^ 2 * ((q ^ 2 + 1)⁻¹) ^ 2) * hq1 -
    ((q ^ 2 + 1) * (q ^ 2 + 1)⁻¹ + 1) * hq2i

theorem unitMod_det_s2inv (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    Matrix.det (unitModS2inv q) = -1 := by
  have hdet := congrArg Matrix.det (unitMod_s2_mul_s2inv q hq hq2)
  rw [Matrix.det_mul, unitMod_det_s2 q hq hq2, Matrix.det_one] at hdet
  linear_combination -hdet

/-- Each signed generator on `V_{(2,1)}` has determinant `-1`. -/
theorem unitMod_det_letter (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (p : Fin 2 × Bool) :
    Matrix.det (unitModLetter q p) = -1 := by
  obtain ⟨i, b⟩ := p
  fin_cases i <;> cases b
  · simp [unitModLetter, unitModS1inv, Matrix.det_fin_two, mul_neg, inv_mul_cancel₀ hq]
  · simp [unitModLetter, unitModS1, Matrix.det_fin_two, mul_neg, mul_inv_cancel₀ hq]
  · simpa [unitModLetter] using unitMod_det_s2inv q hq hq2
  · simpa [unitModLetter] using unitMod_det_s2 q hq hq2

/-- The determinant of `ρ_{(2,1)}(β)` on any signed braid word `β` is `(-1)^{|β|}`. -/
theorem unitMod_det_eval (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (w : List (Fin 2 × Bool)) :
    Matrix.det (unitModEval q w) = (-1 : R) ^ w.length := by
  induction w with
  | nil => simp [unitModEval]
  | cons p rest ih =>
    simp only [unitModEval, List.length_cons, Matrix.det_mul,
      unitMod_det_letter q hq hq2 p, ih, pow_succ]
    ring

/-- **Even-length braid determinant on `V_{(2,1)}`:** if `w` has even length,
    `det ρ_{(2,1)}(w) = 1` (so any eigenvalue factorisation `(X - λ₁)(X - λ₂) =
    X² - χ_{(2,1)}(w) X + det ρ_{(2,1)}(w)` satisfies `λ₁ λ₂ = 1`). -/
theorem unitMod_det_even (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (w : List (Fin 2 × Bool)) (hw : Even w.length) :
    Matrix.det (unitModEval q w) = 1 := by
  rw [unitMod_det_eval q hq hq2 w]
  rcases hw with ⟨k, hk⟩
  rw [hk, ← two_mul, pow_mul]
  norm_num

/-- Non-automatic witness: the even word `σ₁²` has trace `q² + q⁻²` (whose discriminant
    `(q² + q⁻²)² - 4` equals `(q² - q⁻²)²`, strictly positive over an ordered field whenever
    `q² ≠ q⁻²`). -/
theorem unitMod_trace_s1_sq (q : R) (hq : q ≠ 0) :
    Matrix.trace (unitModS1 q * unitModS1 q) = q ^ 2 + (q⁻¹) ^ 2 ∧
    (q ^ 2 + (q⁻¹) ^ 2) ^ 2 - 4 = (q ^ 2 - (q⁻¹) ^ 2) ^ 2 := by
  have hqi : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  refine ⟨?_, ?_⟩
  · simp [unitModS1, Matrix.trace, Fin.sum_univ_two]
    ring
  · linear_combination (4 * (q * q⁻¹ + 1)) * hqi

/-- The Borromean signed braid word `β_Bor = (σ₁ σ₂⁻¹)³`. -/
def borromeanWord : List (Fin 2 × Bool) :=
  [(0, true), (1, false), (0, true), (1, false), (0, true), (1, false)]

theorem unitModEval_borromean (q : R) :
    unitModEval q borromeanWord =
      (unitModS1 q * unitModS2inv q) * (unitModS1 q * unitModS2inv q)
        * (unitModS1 q * unitModS2inv q) := by
  simp [borromeanWord, unitModEval, unitModLetter, mul_assoc]

/-- At `q = 1` (in any ring/field), the Borromean trace formula evaluates to `2`. -/
theorem borromean_trace_formula_at_one :
    -(((1 : R) ^ 4 - (1 : R) ^ 2 + 1) * ((1 : R) ^ 8 - 2 * (1 : R) ^ 6 - 2 * (1 : R) ^ 2 + 1))
      / (1 : R) ^ 6 = 2 := by
  norm_num

/-- **Complete formal package for `prop:unit-modulus-eigenvalue`:**
    1. Every even-length 3-strand braid word `w` satisfies `det ρ_{(2,1)}(w) = 1`;
    2. For a monic quadratic `X² - χ X + 1` (`λ₁ λ₂ = 1`) over an ordered ring,
       non-positive discriminant `χ² - 4 ≤ 0` holds iff `|χ| ≤ 2` (`-2 ≤ χ ≤ 2`, with
       complex-conjugate norm `(2a)² + (2b)² = 4`), while `χ_{(2,1)}(σ₁²) = q² + q⁻²`
       witnesses that `|χ| ≤ 2` is not automatic;
    3. On the Borromean braid `β_Bor = (σ₁ σ₂⁻¹)³`,
       `χ_{(2,1)}(β_Bor) = -(q⁴ - q² + 1)(q⁸ - 2q⁶ - 2q² + 1) / q⁶`, evaluating to `2` at `q = 1`. -/
theorem unit_modulus_eigenvalue_package
    (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] (χ : S) :
    (∀ w : List (Fin 2 × Bool), Even w.length → Matrix.det (unitModEval q w) = 1) ∧
    ((χ ^ 2 - 4 ≤ 0 ↔ |χ| ≤ 2) ∧ (|χ| ≤ 2 ↔ -2 ≤ χ ∧ χ ≤ 2)) ∧
    Matrix.trace (unitModS1 q * unitModS1 q) = q ^ 2 + (q⁻¹) ^ 2 ∧
    Matrix.trace (unitModEval q borromeanWord)
      = -((q ^ 4 - q ^ 2 + 1) * (q ^ 8 - 2 * q ^ 6 - 2 * q ^ 2 + 1)) / q ^ 6 ∧
    -(((1 : R) ^ 4 - (1 : R) ^ 2 + 1) * ((1 : R) ^ 8 - 2 * (1 : R) ^ 6 - 2 * (1 : R) ^ 2 + 1))
      / (1 : R) ^ 6 = 2 := by
  refine ⟨unitMod_det_even q hq hq2,
    ⟨(unit_circle_discriminant_iff χ).1, (unit_circle_discriminant_iff χ).2.1⟩,
    (unitMod_trace_s1_sq q hq).1, ?_, borromean_trace_formula_at_one⟩
  rw [unitModEval_borromean]
  exact borromean_trace_standard q hq hq2

end StandardRep

end QOU.BraidsAndKnots
