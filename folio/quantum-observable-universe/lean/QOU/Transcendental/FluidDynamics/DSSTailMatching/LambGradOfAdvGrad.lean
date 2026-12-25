import QOU.Transcendental.FluidDynamics.DSSTailMatching.TendstoKDirZero

/-! Chain step of `QOU.Transcendental.FluidDynamics.DSSTailMatching`: `lambGrad_of_adv_grad`. Statement and proof unchanged. -/

namespace QOU.FluidDynamics.DSSTailMatching
open scoped InnerProductSpace
section BlowUpSet
open QOU.FluidDynamics.BeltramiSteadyEuler

/-- If the advection is `∇(|u|²/2) − ∇ψ` componentwise, the Lamb vector is
`∇ψ`. Converse of `adv_grad_of_lambGrad`. -/
theorem lambGrad_of_adv_grad (u : VField) (hu : u.SlicesDiff) {ψ : SField}
    (h : ∀ x y z,
      u.adv u.u₁ x y z = px u.ke x y z - px ψ x y z ∧
      u.adv u.u₂ x y z = py u.ke x y z - py ψ x y z ∧
      u.adv u.u₃ x y z = pz u.ke x y z - pz ψ x y z) :
    LambGrad u ψ := by
  intro x y z
  obtain ⟨h1, h2, h3⟩ := h x y z
  have l1 := lamb₁ u hu x y z
  have l2 := lamb₂ u hu x y z
  have l3 := lamb₃ u hu x y z
  refine ⟨?_, ?_, ?_⟩ <;> linarith

end BlowUpSet
end QOU.FluidDynamics.DSSTailMatching
