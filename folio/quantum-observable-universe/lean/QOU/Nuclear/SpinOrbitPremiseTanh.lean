import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination

/-!
# Spin-orbit premise `(q-1)/2` versus `tanh(λ/2) = (q-1)/(q+1)` (N43 readings (a), (f))

Generic over a commutative ring, no measured value; every division is a named inverse. With
`q = s²` (`s = e^{λ/2}`, inverse `s̄`), `tanh(λ/2) = (s - s̄)·u` where `u` inverts `s + s̄`.
Proves `tanh(λ/2) = (q-1)/(q+1)`, premise `= tanh · (q+1)/2`, and premise − tanh `= (q-1)²/(2(q+1))`,
so the two readings agree to first order in `q-1` and differ at second order. Scope (a): this
relates the two readings; it does not derive either.
-/
set_option autoImplicit false

namespace QOU.Nuclear.SpinOrbitPremiseTanh
variable {R : Type*} [CommRing R]

/-- `tanh(λ/2)` with `s = e^{λ/2}`, `sb = s⁻¹` and `u = (s + sb)⁻¹`. -/
def tanhHalf (s sb u : R) : R := (s - sb) * u

/-- `tanh(λ/2) = (q-1)/(q+1)` at `q = s²`: with `v` inverse to `s·s + 1`. -/
theorem tanhHalf_eq {s sb u v : R} (hs : s * sb = 1) (hu : (s + sb) * u = 1)
    (hv : (s * s + 1) * v = 1) :
    tanhHalf s sb u = (s * s - 1) * v := by
  unfold tanhHalf
  linear_combination (-((s - sb) * u)) * hv + ((s * s - 1) * v) * hu - (2 * s * u * v) * hs

/-- The premise is `tanh · (q+1)/2`: with `h` inverse to `2` and `w` inverse to `q + 1`. -/
theorem premise_eq {q h w : R} (hw : (q + 1) * w = 1) :
    (q - 1) * h = (q - 1) * w * ((q + 1) * h) := by
  linear_combination (-((q - 1) * h)) * hw

/-- Premise minus `tanh` is `(q-1)²/(2(q+1))`. -/
theorem premise_sub_tanh {q h w : R} (hh : 2 * h = 1) (hw : (q + 1) * w = 1) :
    (q - 1) * h - (q - 1) * w = (q - 1) ^ 2 * h * w := by
  linear_combination (-((q - 1) * h)) * hw + ((q - 1) * w) * hh

end QOU.Nuclear.SpinOrbitPremiseTanh
