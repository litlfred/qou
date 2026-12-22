import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport.FlatTransportEq
import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport`: `flat_transport_eq_of_endpoints`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Filter Topology Metric
variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A]
variable [CompleteSpace A]

/-- Transport between two points of a flat star-shaped domain does not depend on the path. -/
theorem flat_transport_eq_of_endpoints {ω : E → E →L[ℝ] A} {ω' : E → E →L[ℝ] E →L[ℝ] A}
    {D : Set E} {c : E} (hD : IsOpen D) (hstar : StarConvex ℝ c D) (hfl : IsFlatOn ω ω' D)
    {γ₁ γ₁' γ₂ γ₂' : ℝ → E} (h₁D : ∀ t ∈ Icc (0:ℝ) 1, γ₁ t ∈ D)
    (h₁d : ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt γ₁ (γ₁' t) (Icc 0 1) t)
    (h₁c : ContinuousOn γ₁' (Icc 0 1)) (h₂D : ∀ t ∈ Icc (0:ℝ) 1, γ₂ t ∈ D)
    (h₂d : ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt γ₂ (γ₂' t) (Icc 0 1) t)
    (h₂c : ContinuousOn γ₂' (Icc 0 1)) (h0 : γ₁ 0 = γ₂ 0) (h1 : γ₁ 1 = γ₂ 1)
    {U₁ U₂ : ℝ → A} (hU₁ : IsTransport ω γ₁ γ₁' U₁) (hU₂ : IsTransport ω γ₂ γ₂' U₂) :
    U₁ 1 = U₂ 1 := by
  have e₁ := flat_transport_eq hD hstar hfl h₁D h₁d h₁c hU₁
  have e₂ := flat_transport_eq hD hstar hfl h₂D h₂d h₂c hU₂
  rw [h0, h1] at e₁
  exact (isUnit_radialTransport hstar hfl (h₂D 0 ⟨le_rfl, zero_le_one⟩)).mul_right_cancel
    (e₁.trans e₂.symm)

end KZHolonomy
