import QOU.Transcendental.MathlibExt.ScaledGroup.MemScaledGroup

/-!
# A discrete group of units together with the powers of a homothety, step 5 of 8: `scaledGroup_le`

The overview is in `QOU.Transcendental.MathlibExt.ScaledGroup`.

Archimedean step: T3 `HermitianSquares.HomogeneousFunction.scaledGroup_le`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {Γ : Type} [Group Γ] (f : Γ →* Aˣ)

namespace HomogeneousFunction

omit [StarRing A] [StarModule ℝ A] [ContinuousStar A] [CompleteSpace A] in
theorem scaledGroup_le : scaledGroup f ≤
    Subgroup.closure (range f ∪ {z | ∃ r hr, z = scalarUnit r hr}) := by
  intro g hg
  obtain ⟨γ, k, rfl⟩ := (mem_scaledGroup f).1 hg
  exact mul_mem (Subgroup.subset_closure (.inl ⟨γ, rfl⟩))
    (zpow_mem (Subgroup.subset_closure (.inr ⟨2, two_pos, rfl⟩)) k)

end HomogeneousFunction

end MathlibExt.HermitianSquares
