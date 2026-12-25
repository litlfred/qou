import QOU.Transcendental.StandardModel.QCDTwoLoopExactIntegralReal.Integrated

/-!
# `QCDTwoLoopExactIntegralReal`, step 2 of 4: `qcdTwoLoopExactPotential_integrated_mu`

Split from `QOU.Transcendental.StandardModel.QCDTwoLoopExactIntegralReal` so that each module carries one archimedean step
(transcendental per-theorem strangler). The file's overview is in
`QCDTwoLoopExactIntegralReal.lean`.

Archimedean step: T3 qcdTwoLoopExactPotential_integrated_mu
-/

set_option autoImplicit false

namespace QOU.Transcendental.StandardModel

/-- The integrated identity in terms of scales: with `t = ln μ² = 2 ln μ`,
`Φ(u(μ₂)) − Φ(u(μ₁)) = 2 β₀ ln(μ₂/μ₁)`. -/
theorem qcdTwoLoopExactPotential_integrated_mu {r β₀ : ℝ} (hr : 0 < r) (u : ℝ → ℝ)
    (hu : ∀ t, 0 < u t) (hode : ∀ t, HasDerivAt u (β₀ * (u t + r) / u t) t)
    {μ₁ μ₂ : ℝ} (h₁ : 0 < μ₁) (h₂ : 0 < μ₂) :
    qcdTwoLoopPotential r (u (2 * Real.log μ₂)) - qcdTwoLoopPotential r (u (2 * Real.log μ₁)) =
      2 * β₀ * Real.log (μ₂ / μ₁) := by
  rw [qcdTwoLoopExactPotential_integrated hr u hu hode, Real.log_div h₂.ne' h₁.ne']
  ring

end QOU.Transcendental.StandardModel
