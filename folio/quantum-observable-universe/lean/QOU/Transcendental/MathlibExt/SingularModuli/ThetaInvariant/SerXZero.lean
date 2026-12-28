import QOU.Transcendental.MathlibExt.SingularModuli.ThetaInvariant.IsSerSerD

/-!
# The modular invariant in theta nullvalues: `serX_zero`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `serX_zero`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ}

theorem serX_zero : serX 0 = 0 := by simp [serX]

end

end MathlibExt.SingularModuli
