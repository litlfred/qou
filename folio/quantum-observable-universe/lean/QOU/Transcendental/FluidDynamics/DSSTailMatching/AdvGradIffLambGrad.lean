import QOU.Transcendental.FluidDynamics.DSSTailMatching.LambGradOfAdvGrad

/-! Chain step of `QOU.Transcendental.FluidDynamics.DSSTailMatching`: `adv_grad_iff_lambGrad`. Statement and proof unchanged. -/

namespace QOU.FluidDynamics.DSSTailMatching
open scoped InnerProductSpace
section BlowUpSet
open QOU.FluidDynamics.BeltramiSteadyEuler

/-- The advection is a gradient (so its Leray projection vanishes and `u` is a
projective zero of the nonlinearity) exactly when the Lamb vector is a
gradient. -/
theorem adv_grad_iff_lambGrad (u : VField) (hu : u.SlicesDiff) (ψ : SField) :
    (∀ x y z,
      u.adv u.u₁ x y z = px u.ke x y z - px ψ x y z ∧
      u.adv u.u₂ x y z = py u.ke x y z - py ψ x y z ∧
      u.adv u.u₃ x y z = pz u.ke x y z - pz ψ x y z) ↔ LambGrad u ψ :=
  ⟨lambGrad_of_adv_grad u hu, fun h x y z => adv_grad_of_lambGrad u hu h x y z⟩

end BlowUpSet
end QOU.FluidDynamics.DSSTailMatching
