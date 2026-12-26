import QOU.Transcendental.HyperbolicVolume.Shape.InvRealMulExp

set_option autoImplicit false

/-!
# The shape of an ideal tetrahedron: `neg_real_mul_exp_div`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Shape`.

Archimedean step: T3 `neg_real_mul_exp_div`
-/

open Complex QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

section
variable {o : ℂ} {R ψ1 ψ2 ψ3 : ℝ}

theorem neg_real_mul_exp_div (a b θ φ : ℝ) :
    -((a : ℂ) * exp ((θ : ℂ) * I)) / ((b : ℂ) * exp ((φ : ℂ) * I)) =
      ((a / b : ℝ) : ℂ) * exp (((θ - φ + π : ℝ) : ℂ) * I) := by
  rw [neg_div, mul_div_mul_comm, exp_div_exp]
  have e : exp (((θ - φ + π : ℝ) : ℂ) * I) = -exp (((θ - φ : ℝ) : ℂ) * I) := by
    rw [show ((θ - φ + π : ℝ) : ℂ) * I = ((θ - φ : ℝ) : ℂ) * I + π * I by push_cast; ring,
      Complex.exp_add, exp_pi_mul_I]; ring
  rw [e]; push_cast; ring

end
end QOU.HyperbolicVolume
