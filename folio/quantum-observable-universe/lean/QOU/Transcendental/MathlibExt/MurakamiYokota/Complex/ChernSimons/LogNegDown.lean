/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.OffAxis.CLiTwoExtExp

/-!
# The logarithm of the negative of a point in the lower half plane

Archimedean step: T1 `log_neg_down`
-/

set_option autoImplicit false

open Complex QOU.MathlibExt

namespace MathlibExt.MurakamiYokota

theorem log_neg_down {z : ℂ} (hz : z.im < 0) : log (-z) = log z + Real.pi * I := by
  rw [log, log, norm_neg, Complex.arg_neg_eq_arg_add_pi_of_im_neg hz]; push_cast; ring

end MathlibExt.MurakamiYokota
