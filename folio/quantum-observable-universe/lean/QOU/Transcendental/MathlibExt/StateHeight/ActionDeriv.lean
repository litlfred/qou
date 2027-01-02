import QOU.Transcendental.MathlibExt.StateHeight.HeightDeriv
import QOU.Transcendental.MathlibExt.StateHeight.ReTanNeg

/-!
# The derivatives of the action

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 action_deriv
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

/-- **The first two derivatives of the action** on the strip `|Re z| < 1`. For `−1 < Re z < 0` the second one has positive real part. -/
theorem action_deriv (A D : ℕ) (m : ℝ) {z : ℂ} (hz : |z.re| < 1) : HasDerivAt (action A D m) (actionDer A D m z) z ∧
    HasDerivAt (actionDer A D m) ((A + D) / 2 * -(Real.pi / 2 * tan (Real.pi * z / 2)) - Real.pi * I * (A - D) / 4) z ∧
    (0 < A + D → z.re < 0 → 0 < ((A + D) / 2 * -(Real.pi / 2 * tan (Real.pi * z / 2)) - Real.pi * I * (A - D) / 4 : ℂ).re) := by
  refine ⟨?_, ?_, fun hAD hn => ?_⟩
  · unfold action
    refine ((((hasDerivAt_height hz).2.1.const_mul _).sub ((hasDerivAt_pow 2 _).const_mul _)).add
      ((hasDerivAt_id _).const_mul _)).congr_deriv ?_
    rw [actionDer]; push_cast; ring
  · unfold actionDer
    refine ((((hasDerivAt_height hz).2.2.const_mul _).sub ((hasDerivAt_id _).const_mul _)).add_const _).congr_deriv ?_
    ring
  · have t := re_tan_neg (abs_lt.1 hz).1 hn
    have n0 : (0 : ℝ) < A + D := by exact_mod_cast hAD
    have e : ((A + D) / 2 * -(Real.pi / 2 * tan (Real.pi * z / 2)) - Real.pi * I * (A - D) / 4 : ℂ) =
        ((-((A + D) * Real.pi / 4) : ℝ) : ℂ) * tan (Real.pi * z / 2) + ((-(Real.pi * (A - D) / 4) : ℝ) : ℂ) * I := by push_cast; ring
    rw [e, add_re, re_ofReal_mul, re_ofReal_mul, I_re, mul_zero, add_zero]
    have := mul_pos (mul_pos n0 Real.pi_pos) (neg_pos.2 t)
    linarith

end Complex.StateHeight
