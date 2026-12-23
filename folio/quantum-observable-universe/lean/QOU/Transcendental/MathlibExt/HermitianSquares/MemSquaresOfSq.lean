import QOU.Transcendental.MathlibExt.HermitianSquares.ExistsSqrt

/-!
# The open set of Hermitian squares of units, step 10 of 18: `mem_squares_of_sq`

The overview is in `QOU.Transcendental.MathlibExt.HermitianSquares`.

Archimedean step: T3 `HermitianSquares.mem_squares_of_sq`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped Topology ContDiff

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A]

variable {A}

variable [CompleteSpace A]

omit [CompleteSpace A] [ContinuousStar A] in
theorem mem_squares_of_sq {a b : Herm A} (h : sq b = a) (hb : IsUnit (b : A)) : a ∈ squares A := by
  obtain ⟨g, hg⟩ := hb
  refine ⟨g, ?_⟩
  rw [← h, coe_sq, hg, show star (b : A) = b from b.2]

end MathlibExt.HermitianSquares
