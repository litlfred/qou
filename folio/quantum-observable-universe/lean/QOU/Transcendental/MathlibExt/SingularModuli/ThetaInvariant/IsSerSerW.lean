import QOU.Transcendental.MathlibExt.SingularModuli.ThetaInvariant.IsSerOct

/-!
# The modular invariant in theta nullvalues: `isSer_serW`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `isSer_serW`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ}

theorem isSer_serW : IsSer A serW :=
  (((isSer_const A.one_mem).add (isSer_oct isSer_serX)).add
    (isSer_oct isSer_serX.comp_neg)).add (((isSer_nat 128).mul (isSer_id.pow 2)).mul
      (isSer_serU.pow 8))

end

end MathlibExt.SingularModuli
