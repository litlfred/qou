import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic

/-!
# The bar-weight family, algebraic identity over any field

For a unit `X` of a field with `X + X⁻¹ ≠ 0`, the bar-symmetric weight
`w = X⁻¹/(X + X⁻¹)` and its bar image `w̄ = X/(X + X⁻¹)` satisfy `w̄ = 1 - w`.
No order, no real exponent: the real-exponent family `X = q^k` in
`QOU.Transcendental.HeckeTemperleyLieb.BarWeightFamily` specialises this.
-/

namespace QOU.Core.BarWeightAlgebra

variable {R : Type*} [CommRing R]

/-- **Bar invariance of the weight family**, over any commutative ring: with
`X * Y = 1` and `X + Y` a unit `s` (`(X + Y) * s = 1`), the bar image `X * s` of the
weight `Y * s` satisfies `X * s = 1 - Y * s`. -/
theorem weightBar_eq_one_sub {X Y s : R} (hs : (X + Y) * s = 1) :
    X * s = 1 - Y * s := by
  linear_combination hs

end QOU.Core.BarWeightAlgebra
