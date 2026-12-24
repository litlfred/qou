/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexRelations.SqrtFactor

set_option autoImplicit false

/-!
# Relations between `6j` symbols with neighbouring labels at one vertex: `star_core`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open MathlibExt.QuantumSixJ

noncomputable section

/-- the common factor of the three square roots -/
theorem star_core {T₁ T₂ T₃ E U₁ U₂ V₁ V₂ T₃' c k i₃ j₃ i₂ j₂ i₁ j₁ I J x R₀ R₁ R₂ : ℝ} (hc : 0 < c) (hk : 0 ≤ k)
    (hi₃ : 0 ≤ i₃) (hj₃ : 0 ≤ j₃) (hi₂ : 0 ≤ i₂) (hj₂ : 0 ≤ j₂) (hi₁ : 0 ≤ i₁) (hj₁ : 0 ≤ j₁) (hI : 0 ≤ I) (hJ : 0 ≤ J)
    (e₁ : U₁ * i₂ = T₁ * i₃) (e₂ : U₂ * j₂ = T₂ * j₃) (e₃ : T₃' * c = T₃ * k) (e₄ : V₁ * I = T₁ * i₁) (e₅ : V₂ * J = T₂ * j₁)
    (rel : c * x * R₀ = i₃ * j₃ * R₁ - i₁ * j₁ * R₂) :
    √(c * k) * x * (√(T₁ * T₂ * E * T₃) * R₀) = √(i₃ * j₃ * i₂ * j₂) * (√(U₁ * U₂ * E * T₃') * R₁) -
      √(i₁ * I * j₁ * J) * (√(V₁ * V₂ * E * T₃') * R₂) := by
  have e₃' : T₃' = T₃ * k / c := by rw [← e₃]; field_simp
  have r0 := sqrt_factor (u := c * k) (v := c) (N' := T₁ * T₂ * E * T₃) (M := T₁ * T₂ * E * T₃') (by positivity) hc.le (by
    rw [e₃']; field_simp)
  have r1 := sqrt_factor (u := i₃ * j₃ * i₂ * j₂) (v := i₃ * j₃) (N' := U₁ * U₂ * E * T₃') (M := T₁ * T₂ * E * T₃')
    (by positivity) (by positivity) (by linear_combination i₃ * j₃ * E * T₃' * (U₂ * j₂ * e₁ + T₁ * i₃ * e₂))
  have r2 := sqrt_factor (u := i₁ * I * j₁ * J) (v := i₁ * j₁) (N' := V₁ * V₂ * E * T₃') (M := T₁ * T₂ * E * T₃')
    (by positivity) (by positivity) (by linear_combination i₁ * j₁ * E * T₃' * (V₂ * J * e₄ + T₁ * i₁ * e₅))
  linear_combination (x * R₀) * r0 - R₁ * r1 + R₂ * r2 + √(T₁ * T₂ * E * T₃') * rel

end

end QOU.TaylorWoodward
