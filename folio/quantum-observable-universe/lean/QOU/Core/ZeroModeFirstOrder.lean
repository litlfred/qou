import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# A zero mode of `D²` that decays has first-order energy

Bean `qou-amvo`. Over an ordered commutative ring: if `E ≥ 0`, `w, k ≥ 0` and `E² = w² k²`,
then `E = w k`. This is the algebraic step behind the linear dispersion of
`QOU.Archimedean.FormCMasslessBoseLine`: a mode decaying in Reeb time is a zero mode of the
square of the first-order Dirac operator `D_∇`, and the nonnegative root is first order.
No field, no limit, no measured value.
-/

set_option autoImplicit false

namespace QOU.Core.ZeroModeFirstOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Dispersion from the zero-mode condition.** `E² = w²k²` with `E, w, k ≥ 0` gives
`E = w k`: first order. -/
theorem energy_eq_of_zero_mode {w E k : R} (hw : 0 ≤ w) (hk : 0 ≤ k) (hE : 0 ≤ E)
    (h : E ^ 2 = w ^ 2 * k ^ 2) : E = w * k := by
  have : E ^ 2 = (w * k) ^ 2 := by rw [h]; ring
  exact (pow_left_inj₀ hE (mul_nonneg hw hk) two_ne_zero).mp this

end QOU.Core.ZeroModeFirstOrder
