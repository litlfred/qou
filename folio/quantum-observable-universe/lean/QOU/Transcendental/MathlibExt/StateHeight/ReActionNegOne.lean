import QOU.Transcendental.MathlibExt.StateHeight.Defs

/-!
# The action with frequency -1

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 re_action_neg_one
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

/-- The frequency `m = −1` adds `π Im z` to the real part of the action. -/
theorem re_action_neg_one (A D : ℕ) (z : ℂ) : (action A D (-1) z).re = (action A D 0 z).re + Real.pi * z.im := by
  have e : action A D (-1) z = action A D 0 z + ((-Real.pi : ℝ) : ℂ) * (I * z) := by
    rw [action, action]; push_cast; ring
  rw [e, add_re, re_ofReal_mul, I_mul_re]; ring

end Complex.StateHeight
