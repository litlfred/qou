import QOU.Transcendental.MathlibExt.SingularModuli.ThetaInvariant.SerDNe

/-!
# The modular invariant in theta nullvalues: `isSer_serJ`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `isSer_serJ`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ}

theorem isSer_serJ : IsSer A serJ :=
  (isSer_serW.pow 3).mul (isSer_serD.inv (by
    simp [serD, serU_zero, ser3, serX_zero, A.one_mem]) fun _ h => serD_ne h)

end

end MathlibExt.SingularModuli
