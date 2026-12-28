import QOU.Transcendental.MathlibExt.SingularModuli.ThetaInvariant.IsSerSerW

/-!
# The modular invariant in theta nullvalues: `isSer_serD`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `isSer_serD`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ}

theorem isSer_serD : IsSer A serD := ((isSer_serU.mul isSer_ser3).mul isSer_ser3.comp_neg).pow 8

end

end MathlibExt.SingularModuli
