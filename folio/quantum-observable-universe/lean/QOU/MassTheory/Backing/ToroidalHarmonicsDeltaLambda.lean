import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# `prop:toroidal-harmonics-delta-lambda` — change of variables and the loop-value identities

1. **Change of variables.** On a characteristic-zero field `K` with a derivation `D` (over any
   commutative `R`) and an element `w ≠ 0` with `D w = 1`, put `x = 1/(2w) - 1` and
   `E = -2w² · D`. Then `E x = 1` (so `E` is `d/dx`), `E (E f) = 4w⁴ D²f + 8w³ D f`, and
   `4 [(1 - x²) E²f - 2x E f + (n² - 1/4) f] = 4w²(4w - 1) D²f + 16 w² D f + (4n² - 1) f`.
   Here `E` and its square are derived from `D w = 1`, not set by definition.
2. **Loop values.** With `z = q³/(q² + 1)` and `z₋ = z - (q - q⁻¹)`: `z₋ = 1/(q(q² + 1))`,
   `z(q⁻¹) = z₋`, `z z₋ = 1/(q + q⁻¹)²`, and `1/(2 z z₋) - 1 = (q² + q⁻²)/2`;
   over `ℝ` with `q = e^η` this is `cosh 2η`.

The numerical comparisons of the block and the open identification with the Markov-parameter
recursion are not part of the proposition and are not formalised.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/toroidal-harmonics-delta-lambda.md
-/

namespace QOU.MassTheory.Backing.ToroidalHarmonicsDeltaLambda

section ChangeOfVariables

variable {R K : Type*} [CommRing R] [Field K] [CharZero K] [Algebra R K]

/-- `E x = 1` for `x = (2w)⁻¹ - 1` and `E = -2w² D`, when `D w = 1`. -/
theorem dx_coordinate (D : Derivation R K K) {w : K} (hw : D w = 1) (hw0 : w ≠ 0) :
    -2 * w ^ 2 * D ((2 * w)⁻¹ - 1) = 1 := by
  have h2w : D (2 * w) = 2 := by
    rw [Derivation.leibniz, hw, show (2 : K) = ((2 : ℕ) : K) by norm_num, D.map_natCast]
    simp
  rw [map_sub, D.map_one_eq_zero, sub_zero, Derivation.leibniz_inv, h2w, smul_eq_mul]
  field_simp

omit [CharZero K] in
/-- `E (E f) = 4w⁴ D²f + 8w³ D f` for `E = -2w² D`, when `D w = 1`. -/
theorem dx_sq (D : Derivation R K K) {w : K} (hw : D w = 1) (f : K) :
    -2 * w ^ 2 * D (-2 * w ^ 2 * D f) = 4 * w ^ 4 * D (D f) + 8 * w ^ 3 * D f := by
  have hc : D (-2 * w ^ 2) = -4 * w := by
    rw [show (-2 : K) * w ^ 2 = -(((2 : ℕ) : K) * w ^ 2) by push_cast; ring, map_neg,
      Derivation.leibniz, Derivation.leibniz_pow, D.map_natCast, hw]
    simp; ring
  rw [Derivation.leibniz, hc, smul_eq_mul, smul_eq_mul]
  ring

/-- **The toroidal change of variables.** -/
theorem toroidal_change_of_variables (D : Derivation R K K) {w : K} (hw : D w = 1)
    (hw0 : w ≠ 0) (n f : K) :
    let x := (2 * w)⁻¹ - 1
    let E : K → K := fun g => -2 * w ^ 2 * D g
    E x = 1 ∧
      4 * ((1 - x ^ 2) * E (E f) - 2 * x * E f + (n ^ 2 - 1 / 4) * f) =
        4 * w ^ 2 * (4 * w - 1) * D (D f) + 16 * w ^ 2 * D f + (4 * n ^ 2 - 1) * f := by
  intro x E
  refine ⟨dx_coordinate D hw hw0, ?_⟩
  simp only [E, x]
  rw [dx_sq D hw f]
  field_simp
  ring

end ChangeOfVariables

section LoopValues

variable {K : Type*} [Field K]

/-- The canonical Markov parameter `z(q) = q³/(q² + 1)`. -/
def zMarkov (q : K) : K := q ^ 3 / (q ^ 2 + 1)

/-- **Loop-value identities.** -/
theorem loop_values {q : K} (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) (h2 : (2 : K) ≠ 0) :
    zMarkov q - (q - q⁻¹) = 1 / (q * (q ^ 2 + 1)) ∧
    zMarkov q⁻¹ = zMarkov q - (q - q⁻¹) ∧
    zMarkov q * (zMarkov q - (q - q⁻¹)) = 1 / (q + q⁻¹) ^ 2 ∧
    1 / (2 * (zMarkov q * (zMarkov q - (q - q⁻¹)))) - 1 = (q ^ 2 + q⁻¹ ^ 2) / 2 := by
  have hs : q + q⁻¹ ≠ 0 := by
    intro h; apply hq2
    have : q * (q + q⁻¹) = q ^ 2 + 1 := by field_simp
    rw [← this, h, mul_zero]
  have hzm : zMarkov q - (q - q⁻¹) = 1 / (q * (q ^ 2 + 1)) := by
    unfold zMarkov; field_simp; ring
  have hprod : zMarkov q * (zMarkov q - (q - q⁻¹)) = 1 / (q + q⁻¹) ^ 2 := by
    rw [hzm]; unfold zMarkov
    have : q + q⁻¹ = (q ^ 2 + 1) / q := by field_simp
    rw [this]; field_simp
  refine ⟨hzm, ?_, hprod, ?_⟩
  · rw [hzm]; unfold zMarkov
    have hq2' : q⁻¹ ^ 2 + 1 ≠ 0 := by
      rw [inv_pow]; intro h; apply hq2
      have : q ^ 2 * ((q ^ 2)⁻¹ + 1) = 1 + q ^ 2 := by field_simp
      rw [h, mul_zero] at this; linear_combination -this
    have hq2'' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
    field_simp
    ring_nf
  · rw [hprod]; field_simp; ring

/-- Over `ℝ` with `q = e^η`, the toroidal coordinate `(q² + q⁻²)/2` is `cosh 2η`. -/
theorem toroidal_coordinate_cosh (η : ℝ) :
    (Real.exp η ^ 2 + (Real.exp η)⁻¹ ^ 2) / 2 = Real.cosh (2 * η) := by
  rw [Real.cosh_eq, ← Real.exp_neg, ← Real.exp_nat_mul, ← Real.exp_nat_mul]
  push_cast; ring_nf

end LoopValues

/-- **`prop:toroidal-harmonics-delta-lambda`**: the change of variables and the loop-value
identities, `x = 1/(2 z z₋) - 1 = (q² + q⁻²)/2`, together. -/
theorem toroidal_harmonics_delta_lambda
    {R K : Type*} [CommRing R] [Field K] [CharZero K] [Algebra R K]
    (D : Derivation R K K) {w : K} (hw : D w = 1) (hw0 : w ≠ 0) (n f : K)
    {q : K} (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    (-2 * w ^ 2 * D ((2 * w)⁻¹ - 1) = 1 ∧
      4 * ((1 - ((2 * w)⁻¹ - 1) ^ 2) * (-2 * w ^ 2 * D (-2 * w ^ 2 * D f))
          - 2 * ((2 * w)⁻¹ - 1) * (-2 * w ^ 2 * D f) + (n ^ 2 - 1 / 4) * f) =
        4 * w ^ 2 * (4 * w - 1) * D (D f) + 16 * w ^ 2 * D f + (4 * n ^ 2 - 1) * f) ∧
    (zMarkov q - (q - q⁻¹) = 1 / (q * (q ^ 2 + 1)) ∧
      zMarkov q⁻¹ = zMarkov q - (q - q⁻¹) ∧
      zMarkov q * (zMarkov q - (q - q⁻¹)) = 1 / (q + q⁻¹) ^ 2 ∧
      1 / (2 * (zMarkov q * (zMarkov q - (q - q⁻¹)))) - 1 = (q ^ 2 + q⁻¹ ^ 2) / 2) :=
  ⟨toroidal_change_of_variables D hw hw0 n f, loop_values hq hq2 two_ne_zero⟩

end QOU.MassTheory.Backing.ToroidalHarmonicsDeltaLambda
