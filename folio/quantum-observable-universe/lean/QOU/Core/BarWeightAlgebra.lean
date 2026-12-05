import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic

/-!
# The bar-weight family, algebraic identity over any field

For a unit `X` of a field with `X + X⁻¹ ≠ 0`, the bar-symmetric weight
`w = X⁻¹/(X + X⁻¹)` and its bar image `w̄ = X/(X + X⁻¹)` satisfy `w̄ = 1 - w`.
No order, no real exponent: the real-exponent family `X = q^k` in
`QOU.Transcendental.HeckeTemperleyLieb.BarWeightFamily` specialises this.
-/

namespace QOU.Core.BarWeightAlgebra

variable {F : Type*} [Field F]

/-- `X⁻¹/(X + X⁻¹)`: the bar-symmetric weight at `X = q^k`. -/
def weight (X : F) : F := X⁻¹ / (X + X⁻¹)

/-- `X/(X + X⁻¹)`: its image under the bar involution. -/
def weightBar (X : F) : F := X / (X + X⁻¹)

/-- **Bar invariance of the weight family**, over any field. -/
theorem weightBar_eq_one_sub {X : F} (hs : X + X⁻¹ ≠ 0) :
    weightBar X = 1 - weight X := by
  simp only [weight, weightBar]
  rw [eq_sub_iff_add_eq, ← add_div, div_self hs]

end QOU.Core.BarWeightAlgebra
