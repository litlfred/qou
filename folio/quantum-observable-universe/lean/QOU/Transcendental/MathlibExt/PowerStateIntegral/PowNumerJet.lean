import QOU.Transcendental.MathlibExt.PowerStateIntegral.GaussJet
import QOU.Transcendental.MathlibExt.PowerStateIntegral.Coef2CubeMul
import QOU.Transcendental.MathlibExt.PowerStateIntegral.Coef2Mul
import QOU.Transcendental.MathlibExt.PowerStateIntegral.RegJet

/-!
# The Taylor coefficients of the numerator

One step of `PowerStateIntegral.lean`.

The cube of the regularised function times a Gaussian.

Archimedean step: T3 powNumer_jet
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- The Taylor coefficients of the numerator, in terms of those of the regularised function `r₀(1 + r₁s + r₂s²)`. -/
theorem powNumer_jet {A D : ℕ} (hAD : A + D = 3) {b : ℂ} (hR : AnalyticAt ℂ (regExtension b) 0) (ζ : ℂ) {r₁ r₂ : ℂ}
    (h1 : deriv (regExtension b) 0 = regExtension b 0 * r₁) (h2 : coef2 (regExtension b) = regExtension b 0 * r₂) :
    AnalyticAt ℂ (powNumer A D b ζ) 0 ∧ powNumer A D b ζ 0 = regExtension b 0 ^ 3 ∧
    deriv (powNumer A D b ζ) 0 = regExtension b 0 ^ 3 *
      (3 * r₁ + Real.pi * I * (A * (b + b⁻¹) + 2 * ζ)) ∧
    coef2 (powNumer A D b ζ) = regExtension b 0 ^ 3 * (3 * r₂ + 3 * r₁ ^ 2 +
      3 * r₁ * (Real.pi * I * (A * (b + b⁻¹) + 2 * ζ)) + (Real.pi * I * (A * (b + b⁻¹) + 2 * ζ)) ^ 2 / 2 -
        A * (Real.pi * I)) := by
  have e : powNumer A D b ζ = fun s => (regExtension b s * regExtension b s * regExtension b s) *
      exp (Real.pi * I * (A * (b + b⁻¹) + 2 * ζ) * s + -(A * (Real.pi * I)) * s ^ 2) := funext fun s => by
    rw [powNumer, hAD, mul_assoc, ← Complex.exp_add]
    congr 1
    · ring
    · congr 1; ring
  obtain ⟨g1, g2, g3⟩ := gauss_jet (Real.pi * I * (A * (b + b⁻¹) + 2 * ζ)) (-(A * (Real.pi * I)))
  have R2 := hR.fun_mul hR
  have R3 := R2.fun_mul hR
  have z : exp (Real.pi * I * (A * (b + b⁻¹) + 2 * ζ) * 0 + -(A * (Real.pi * I)) * 0 ^ 2) = 1 := by simp
  refine ⟨e ▸ R3.fun_mul g1, by rw [e]; dsimp only; rw [z]; ring, ?_, ?_⟩
  · rw [e, deriv_fun_mul R3.differentiableAt g1.differentiableAt, deriv_fun_mul R2.differentiableAt hR.differentiableAt,
      deriv_fun_mul hR.differentiableAt hR.differentiableAt, g2, z, h1]
    ring
  · rw [e, coef2_mul R3 g1, coef2_mul R2 hR, coef2_mul hR hR, deriv_fun_mul R2.differentiableAt hR.differentiableAt,
      deriv_fun_mul hR.differentiableAt hR.differentiableAt, g2, g3, z, h1, h2]
    ring

end Complex.Faddeev
