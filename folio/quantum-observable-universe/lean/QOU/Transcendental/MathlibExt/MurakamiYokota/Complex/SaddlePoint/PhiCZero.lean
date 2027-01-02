import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.SaddlePoint.CosRootZero

/-!
# The saddle point: `phiC_zero`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `phiC_zero`
-/

set_option autoImplicit false

open Complex Filter Topology Set

namespace MathlibExt.MurakamiYokota

theorem phiC_zero : phiC 0 = -((Real.pi / 3 : ℝ) * I) := by
  have hpi := Real.pi_pos
  rw [phiC, cosRoot_zero, Complex.log_exp] <;> simp <;> linarith

end MathlibExt.MurakamiYokota
