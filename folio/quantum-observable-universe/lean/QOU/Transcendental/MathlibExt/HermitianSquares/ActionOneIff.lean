import QOU.Transcendental.MathlibExt.HermitianSquares.ActionTransitive

/-!
# The open set of Hermitian squares of units, step 13 of 18: `action_one_iff`

The overview is in `QOU.Transcendental.MathlibExt.HermitianSquares`.

Archimedean step: T3 `HermitianSquares.action_one_iff`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped Topology ContDiff

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A]

variable {A}

variable [CompleteSpace A]

/-- The stabiliser of `1` is the unitary group. -/
theorem action_one_iff (g : Aˣ) : (action A).act g 1 = 1 ↔ (g : A) * star (g : A) = 1 := by
  rw [← Subtype.coe_inj, ← sandwich_one (g : A)]
  rfl

end MathlibExt.HermitianSquares
