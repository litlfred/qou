import QOU.Transcendental.MathlibExt.SingularModuli.ThetaInvariant.DiffTh3

/-!
# The modular invariant in theta nullvalues: `diff_th4`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `diff_th4`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

theorem diff_th4 {τ : ℂ} (h : 0 < τ.im) : DifferentiableAt ℂ th4 τ := by
  have := differentiableAt_theta 0 (1 / 2) h
  simp only [zero_mul, zero_add] at this
  exact this

end

end MathlibExt.SingularModuli
