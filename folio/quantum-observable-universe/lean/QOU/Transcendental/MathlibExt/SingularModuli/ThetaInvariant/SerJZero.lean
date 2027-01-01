import QOU.Transcendental.MathlibExt.SingularModuli.ThetaInvariant.IsSerSerJ

/-!
# The modular invariant in theta nullvalues: `serJ_zero`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `serJ_zero`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ}

theorem serJ_zero : serJ 0 = 1 := by
  simp [serJ, serW, serD, serU_zero, ser3, serX_zero, oct]

end

end MathlibExt.SingularModuli
