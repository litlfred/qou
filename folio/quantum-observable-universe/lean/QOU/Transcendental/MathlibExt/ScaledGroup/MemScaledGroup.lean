import QOU.Transcendental.MathlibExt.ScaledGroup.ScaledHomApply

/-!
# A discrete group of units together with the powers of a homothety, step 4 of 8: `mem_scaledGroup`

The overview is in `QOU.Transcendental.MathlibExt.ScaledGroup`.

Archimedean step: T3 `HermitianSquares.HomogeneousFunction.mem_scaledGroup`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {Γ : Type} [Group Γ] (f : Γ →* Aˣ)

namespace HomogeneousFunction

omit [StarRing A] [StarModule ℝ A] [ContinuousStar A] [CompleteSpace A] in
theorem mem_scaledGroup {g : Aˣ} :
    g ∈ scaledGroup f ↔ ∃ γ, ∃ k : ℤ, f γ * scalarUnit 2 two_pos ^ k = g :=
  ⟨fun ⟨⟨γ, k⟩, h⟩ => ⟨γ, k.toAdd, h⟩, fun ⟨γ, k, h⟩ => ⟨(γ, Multiplicative.ofAdd k), h⟩⟩

end HomogeneousFunction

end MathlibExt.HermitianSquares
