import QOU.Transcendental.MathlibExt.SingularModuli.ThetaInvariant.IsSerCompNeg

/-!
# The modular invariant in theta nullvalues: `isSer_ser3`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `isSer_ser3`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ}

theorem isSer_ser3 : IsSer A ser3 :=
  (isSer_const A.one_mem).add ((isSer_nat 2).mul isSer_serX)

end

end MathlibExt.SingularModuli
