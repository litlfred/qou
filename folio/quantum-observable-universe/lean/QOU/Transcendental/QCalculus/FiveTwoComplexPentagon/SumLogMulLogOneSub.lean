import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.SaddleSumCRogersL

/-! Chain step of `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon`: `sum_log_mul_log_one_sub`. Statement and proof unchanged. -/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Reflection
open FiveTwoRogersReflection

/-- **The log·log sum, from three branch equations.**

    Σ lⱼ·mⱼ = (2/3)·Σ lⱼ² − (2πi/3)·Σ εⱼ·lⱼ        given 2lⱼ − 3mⱼ = 2πi·εⱼ

`lⱼ` stands for `log yⱼ` and `mⱼ` for `log(1−yⱼ)`. Nothing quadratic in `m`
survives — that is the whole point, and it is why `A` inherits `Σ L`'s
elementary shape. -/
theorem sum_log_mul_log_one_sub {l₁ l₂ l₃ m₁ m₂ m₃ e₁ e₂ e₃ : ℂ}
    (h₁ : 2 * l₁ - 3 * m₁ = 2 * (Real.pi : ℂ) * Complex.I * e₁)
    (h₂ : 2 * l₂ - 3 * m₂ = 2 * (Real.pi : ℂ) * Complex.I * e₂)
    (h₃ : 2 * l₃ - 3 * m₃ = 2 * (Real.pi : ℂ) * Complex.I * e₃) :
    l₁ * m₁ + l₂ * m₂ + l₃ * m₃
      = (2 / 3) * (l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2)
        - (2 * (Real.pi : ℂ) * Complex.I / 3) * (e₁ * l₁ + e₂ * l₂ + e₃ * l₃) := by
  linear_combination (-(l₁ / 3)) * h₁ + (-(l₂ / 3)) * h₂ + (-(l₃ / 3)) * h₃

end Reflection
end QOU.QBeta.FiveTwoComplexPentagon
