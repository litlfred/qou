import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Clausen.Cl2Nonneg

/-!
# The maximum of the Clausen function: `Cl_2_pi_div_three_pos`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `Cl_2_pi_div_three_pos`
-/

set_option autoImplicit false

open Filter Topology Set ClausenFunctionMathlibFiller

namespace MathlibExt.MurakamiYokota

theorem Cl_2_pi_div_three_pos : 0 < Cl_2 (Real.pi / 3) := by
  have := Cl_2_lt_of_mem le_rfl Real.pi_pos.le (by linarith [Real.pi_pos] : (0 : ℝ) ≠ _)
  rwa [Cl_2_zero] at this

end MathlibExt.MurakamiYokota
