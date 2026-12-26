import QOU.Transcendental.HyperbolicVolume.Shape.OneSubShapeEq

set_option autoImplicit false

/-!
# The shape of an ideal tetrahedron: `inv_real_mul_exp`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Shape`.

Archimedean step: T3 `inv_real_mul_exp`
-/

open Complex QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

section
variable {o : ℂ} {R ψ1 ψ2 ψ3 : ℝ}

theorem inv_real_mul_exp (r θ : ℝ) :
    ((r : ℂ) * exp ((θ : ℂ) * I))⁻¹ = ((r⁻¹ : ℝ) : ℂ) * exp (((-θ : ℝ) : ℂ) * I) := by
  rw [mul_inv, ← Complex.exp_neg]; push_cast; ring_nf

end
end QOU.HyperbolicVolume
