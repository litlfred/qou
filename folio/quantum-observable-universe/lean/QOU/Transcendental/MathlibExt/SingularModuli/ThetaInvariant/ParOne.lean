import QOU.Transcendental.MathlibExt.SingularModuli.ThetaInvariant.SerUZero

/-!
# The modular invariant in theta nullvalues: `par_one`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `par_one`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ}

theorem par_one (τ : ℂ) : par 1 τ = nome τ := by simp [par, nome]

end

end MathlibExt.SingularModuli
