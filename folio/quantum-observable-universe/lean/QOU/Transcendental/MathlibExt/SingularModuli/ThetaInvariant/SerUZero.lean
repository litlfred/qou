import QOU.Transcendental.MathlibExt.SingularModuli.ThetaInvariant.SerXZero

/-!
# The modular invariant in theta nullvalues: `serU_zero`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `serU_zero`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ}

theorem serU_zero : serU 0 = 1 := by
  have h := hasSum_single (f := fun n : ℕ => (0 : ℂ) ^ (n * (n + 1))) 0 fun n hn => by
    simp [hn]
  simpa [serU] using h.tsum_eq

end

end MathlibExt.SingularModuli
