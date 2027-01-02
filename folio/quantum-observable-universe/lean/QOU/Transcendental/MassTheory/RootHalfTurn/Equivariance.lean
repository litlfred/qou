import QOU.Transcendental.MassTheory.RootHalfTurn.TranspPerm

/-!
# The KZ transport and the permutations of the points

For every path `γ` of configurations and every permutation `π` of the three points,
`T(γ ∘ π) = ρ(π)⁻¹ T(γ) ρ(π)` (`transp_perm`). At the coupling `κ = 0` every transport is `1`
(`transp_zero`). Both hold for straight segments by the transport equation, and both pass to
compositions and inverses.

Archimedean step: T1 transp_zero
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set CategoryTheory _root_.KZHolonomy _root_.MathlibExt

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ)

/-- **No transport at `κ = 0`.** -/
lemma transp_zero {x y : confSet 3} (γ : Path x y) : transp ρ 0 c γ = 1 :=
  (mem_goodArrows ρ 0 c 1 γ).2 rfl

end QOU.Mass.RootHalfTurn
