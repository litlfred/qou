import QOU.Transcendental.FluidDynamics.RightFields.SmoothInvariant

/-!
# The domain `{d > 0}` of a continuous multiplicative function

For `𝔸 = M₂(ℝ)` and `d = det` this is the group of matrices of positive determinant, on which every
subset of it acts by left multiplication.

Archimedean step: T3 isActionDomain_pos   the condition `d > 0` is open
-/

namespace QOU.FluidDynamics.RightFields

/-- `{d > 0}` is open and stable under left multiplication by its elements. -/
theorem isActionDomain_pos {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℝ 𝔸] (d : 𝔸 →* ℝ)
    (hd : Continuous d) {Γ : Set 𝔸} (hΓ : ∀ γ ∈ Γ, 0 < d γ) : IsActionDomain {m | 0 < d m} Γ :=
  ⟨isOpen_lt continuous_const hd, fun γ hγ m hm => by
    simpa only [Set.mem_setOf_eq, map_mul] using mul_pos (hΓ γ hγ) hm⟩

end QOU.FluidDynamics.RightFields
