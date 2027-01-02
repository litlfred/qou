import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# The quantum dimension and weight of the partition `[2,2]`

Over a commutative ring `R` with `q * qi = 1` (so `qi = q⁻¹`), with balanced quantum integers
`[2] = q + q⁻¹`, `[3] = q² + 1 + q⁻²`, `[4] = q³ + q + q⁻¹ + q⁻³`:

* `dimTwoTwo_mul_two`: `(q² + q⁻²) · [2] = [4]`, so `[4]/[2] = q² + q⁻²`;
* `hook_formula_two_two`: `(q² + q⁻²) · [3][2][2] = [4]!`, the quantum hook length formula for
  `[2,2]`, whose hook lengths are `3, 2, 2, 1`;
* `weight_two_two`: `(q² + q⁻²)² · [3]²[2]⁴ = ([4]!)²`, the fraction-free form of
  `dim_q([2,2])² / [4]! = [4]! / ([3]²[2]⁴)`;
* `weight_two_two_at_one`: at `q = 1`, `6 · dim² = [4]!` (that is `6 · 4 = 24`): the weight is
  `1/6`.

No division is used: each identity is stated with the denominators cleared.
-/

namespace QOU.EightfoldWay.HookWeightTwoTwo

variable {R : Type*} [CommRing R]

/-- Balanced quantum integer `[2]`. -/
def b2 (q qi : R) : R := q + qi
/-- Balanced quantum integer `[3]`. -/
def b3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2
/-- Balanced quantum integer `[4]`. -/
def b4 (q qi : R) : R := q ^ 3 + q + qi + qi ^ 3
/-- Balanced quantum factorial `[4]! = [4][3][2][1]`. -/
def fact4 (q qi : R) : R := b4 q qi * b3 q qi * b2 q qi
/-- The quantum dimension of `[2,2]`. -/
def dimTwoTwo (q qi : R) : R := q ^ 2 + qi ^ 2

theorem dimTwoTwo_mul_two (q qi : R) (hq : q * qi = 1) :
    dimTwoTwo q qi * b2 q qi = b4 q qi := by
  unfold dimTwoTwo b2 b4
  linear_combination (q + qi) * hq

/-- Quantum hook length formula for `[2,2]` (hook lengths `3, 2, 2, 1`). -/
theorem hook_formula_two_two (q qi : R) (hq : q * qi = 1) :
    dimTwoTwo q qi * (b3 q qi * b2 q qi * b2 q qi) = fact4 q qi := by
  unfold fact4
  linear_combination (b3 q qi * b2 q qi) * dimTwoTwo_mul_two q qi hq

/-- Fraction-free form of `dim_q([2,2])² / [4]! = [4]! / ([3]² [2]⁴)`. -/
theorem weight_two_two (q qi : R) (hq : q * qi = 1) :
    dimTwoTwo q qi ^ 2 * (b3 q qi ^ 2 * b2 q qi ^ 4) = fact4 q qi ^ 2 := by
  have h := hook_formula_two_two q qi hq
  rw [← h]; ring

/-- At `q = 1`: `dim = 2`, `[4]! = 24`, so the weight `dim² / [4]!` is `1/6`. -/
theorem weight_two_two_at_one :
    (6 : R) * dimTwoTwo 1 1 ^ 2 = fact4 1 1 := by
  unfold dimTwoTwo fact4 b4 b3 b2; norm_num

end QOU.EightfoldWay.HookWeightTwoTwo
