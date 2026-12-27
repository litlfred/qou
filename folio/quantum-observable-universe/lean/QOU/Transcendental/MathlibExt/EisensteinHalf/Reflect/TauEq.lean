import QOU.Transcendental.MathlibExt.EisensteinHalf.Reflect.HasSumCoth

/-!
# The jump of the double series: `tau_eq`

A step of `Reflect`.

Archimedean step: T2 tau_eq
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.EisensteinHalf

theorem tau_eq (b : ℂ) : tau b = I / b / 2 + I / (b + I) / 2 - log (1 + I / b) := by
  rw [tau, div_div, div_div, mul_comm b, mul_comm (b + I)]

end MathlibExt.EisensteinHalf
