import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-!
# Spin-orbit premise `(q-1)/2` versus `tanh(λ/2) = (q-1)/(q+1)` (N43 readings (a), (f))

Generic over a field, no measured value. With `q = s²` (`s = e^{λ/2}`), `tanh(λ/2) = (s-s⁻¹)/(s+s⁻¹)`.
Proves `tanh(λ/2) = (q-1)/(q+1)`, premise `= tanh · (q+1)/2`, and premise − tanh `= (q-1)²/(2(q+1))`,
so the two readings agree to first order in `q-1` and differ at second order. Scope (a): this
relates the two readings; it does not derive either.
-/
set_option autoImplicit false

namespace QOU.Nuclear.SpinOrbitPremiseTanh
variable {F : Type*} [Field F]

/-- `tanh(λ/2)` with `s = e^{λ/2}`. -/
def tanhHalf (s : F) : F := (s - s⁻¹) / (s + s⁻¹)

theorem tanhHalf_eq (s : F) (hs : s ≠ 0) (hq : s * s + 1 ≠ 0) :
    tanhHalf s = (s * s - 1) / (s * s + 1) := by
  unfold tanhHalf
  have h2 : s + s⁻¹ = (s * s + 1) / s := by field_simp
  have h1 : s - s⁻¹ = (s * s - 1) / s := by field_simp
  rw [h1, h2]; field_simp

theorem premise_eq (q : F) (hq : q + 1 ≠ 0) :
    (q - 1) / 2 = (q - 1) / (q + 1) * ((q + 1) / 2) := by field_simp

theorem premise_sub_tanh (q : F) (hq : q + 1 ≠ 0) (h2 : (2 : F) ≠ 0) :
    (q - 1) / 2 - (q - 1) / (q + 1) = (q - 1) ^ 2 / (2 * (q + 1)) := by
  field_simp; ring

end QOU.Nuclear.SpinOrbitPremiseTanh
