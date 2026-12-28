import QOU.Transcendental.MathlibExt.SingularModuli.Invariant.ExistsPoly

/-!
# The modular invariant in theta nullvalues: `differentiableAt_theta`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `differentiableAt_theta`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

/-- **The modular invariant** in theta nullvalues:
`j = 32 (θ₂⁸ + θ₃⁸ + θ₄⁸)³ / (θ₂ θ₃ θ₄)⁸`. -/
def jInv (τ : ℂ) : ℂ := 32 * (th2 τ ^ 8 + th3 τ ^ 8 + th4 τ ^ 8) ^ 3 / (th2 τ * th3 τ * th4 τ) ^ 8

theorem differentiableAt_theta (a b : ℂ) {τ : ℂ} (h : 0 < τ.im) :
    DifferentiableAt ℂ (fun τ => jacobiTheta₂ (a * τ + b) τ) τ := by
  have h1 := (hasFDerivAt_jacobiTheta₂ (a * τ + b) h).differentiableAt
  have h2 : DifferentiableAt ℂ (fun τ : ℂ => ((a * τ + b, τ) : ℂ × ℂ)) τ := by fun_prop
  exact DifferentiableAt.comp (f := fun t : ℂ => ((a * t + b, t) : ℂ × ℂ))
    (g := fun p : ℂ × ℂ => jacobiTheta₂ p.1 p.2) τ h1 h2

end

end MathlibExt.SingularModuli
