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

/-- **The weight as a single fraction**: with `X * Y = 1`, `s` inverse to `X + Y` and `t`
inverse to `X * X + 1`, the weight `Y * s` equals `t`. Over `ℝ` with `X = q^k` this is
`w_k = 1/(q^{2k} + 1)`. -/
theorem weight_eq_inv_sq_add_one {X Y s t : R} (hXY : X * Y = 1) (hs : (X + Y) * s = 1)
    (ht : (X * X + 1) * t = 1) : Y * s = t := by
  linear_combination (-(Y * s)) * ht + t * hs + (t * X * s) * hXY

/-- **The interface in closed form.** With `A * Ā = 1` (`A = q`), `c` inverse to `A + Ā`,
`X * Y = 1` (`X = q^k`) and `s` inverse to `X + Y`, the weighted interface
`w·(A²c) + (1 − w)·(Ā²c)` with `w = Y s` is `(A²Y + Ā²X)·c·s`, the bracket
`[2]_{q^{2−k}} / ([2]_q [2]_{q^k})`. -/
theorem interface_closed_form {A Ab X Y c s : R} (hs : (X + Y) * s = 1) :
    Y * s * (A * A * c) + (1 - Y * s) * (Ab * Ab * c) = (A * A * Y + Ab * Ab * X) * c * s := by
  linear_combination (-(Ab * Ab * c)) * hs

/-- **The reflection `k ↦ 2 − k`.** Put `Z = A²Y`, `Z̄ = Ā²X` (so `Z Z̄ = 1` when `A Ā = 1`,
`X Y = 1`), and let `u` be inverse to `Z + Z̄`. The interface at `k` times the interface at
`2 − k` is `c²`, the squared loop value. -/
theorem interface_reflection {A Ab X Y c s u : R} (hs : (X + Y) * s = 1)
    (hu : (A * A * Y + Ab * Ab * X) * u = 1) :
    ((A * A * Y + Ab * Ab * X) * c * s) * ((X + Y) * c * u) = c * c := by
  linear_combination (c * c * s * (X + Y)) * hu + (c * c) * hs

/-- **`k = 1` gives the loop value.** At `X = A`, `Y = Ā` the interface is `c`, the loop value
`1/[2]_q`. -/
theorem interface_one_eq_loop_value {A Ab c s : R} (hA : A * Ab = 1) (hs : (A + Ab) * s = 1) :
    (A * A * Ab + Ab * Ab * A) * c * s = c := by
  linear_combination (c * s * (A + Ab)) * hA + c * hs

end QOU.Core.BarWeightAlgebra
