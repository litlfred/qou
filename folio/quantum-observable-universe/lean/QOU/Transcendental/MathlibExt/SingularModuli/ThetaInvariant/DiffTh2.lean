import QOU.Transcendental.MathlibExt.SingularModuli.ThetaInvariant.DiffTh4

/-!
# The modular invariant in theta nullvalues: `diff_th2`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `diff_th2`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

theorem diff_th2 {τ : ℂ} (h : 0 < τ.im) : DifferentiableAt ℂ th2 τ := by
  have h1 := differentiableAt_theta (1 / 2) 0 h
  have h2 : (fun τ => jacobiTheta₂ (1 / 2 * τ + 0) τ) = fun τ => jacobiTheta₂ (τ / 2) τ := by
    funext τ; congr 1; ring
  rw [h2] at h1
  exact DifferentiableAt.mul (by fun_prop) h1

end

end MathlibExt.SingularModuli
