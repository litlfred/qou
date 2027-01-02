import QOU.Transcendental.MathlibExt.SingularModuli.ThetaInvariant.IsSerNat

/-!
# The modular invariant in theta nullvalues: `isSer_serU`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `isSer_serU`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ}

theorem isSer_serU : IsSer A serU := isSer_sparse fun a b h => by
  have h' : a * (a + 1) = b * (b + 1) := h
  rcases lt_trichotomy a b with h | h | h
  · nlinarith
  · exact h
  · nlinarith

end

end MathlibExt.SingularModuli
