import QOU.Transcendental.FluidDynamics.DSSTailMatching.NormGeOfFluxSharp

/-! Chain step of `QOU.Transcendental.FluidDynamics.DSSTailMatching`: `zero_iff_inverted`. Statement and proof unchanged. -/

namespace QOU.FluidDynamics.DSSTailMatching
open scoped InnerProductSpace
section RadiusBounds
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Inverting the linear part: with `A` a linear equivalence, `A c + Q c = 0`
iff `c + A⁻¹ (Q c) = 0`. -/
theorem zero_iff_inverted (A : E ≃ₗ[ℝ] E) (Q : E → E) (c : E) :
    A c + Q c = 0 ↔ c + A.symm (Q c) = 0 := by
  constructor
  · intro h
    have := congrArg A.symm h
    rwa [map_add, LinearEquiv.symm_apply_apply, map_zero] at this
  · intro h
    have := congrArg A h
    rwa [map_add, LinearEquiv.apply_symm_apply, map_zero] at this

end RadiusBounds
end QOU.FluidDynamics.DSSTailMatching
