import QOU.Transcendental.MathlibExt.SingularModuli.ThetaInvariant.DifferentiableAtTheta

/-!
# The modular invariant in theta nullvalues: `diff_th3`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `diff_th3`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

theorem diff_th3 {τ : ℂ} (h : 0 < τ.im) : DifferentiableAt ℂ th3 τ := by
  simpa [th3, funext_iff] using differentiableAt_theta 0 0 h

end

end MathlibExt.SingularModuli
