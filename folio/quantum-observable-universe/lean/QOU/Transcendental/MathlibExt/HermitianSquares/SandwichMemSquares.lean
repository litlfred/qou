import QOU.Transcendental.MathlibExt.HermitianSquares.SandwichMul

/-!
# The open set of Hermitian squares of units, step 6 of 18: `sandwich_mem_squares`

The overview is in `QOU.Transcendental.MathlibExt.HermitianSquares`.

Archimedean step: T3 `HermitianSquares.sandwich_mem_squares`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped Topology ContDiff

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A]

variable {A}

theorem sandwich_mem_squares (g : Aˣ) {a : Herm A} (ha : a ∈ squares A) :
    sandwich (g : A) (star (g : A)) a ∈ squares A := by
  obtain ⟨h, hh⟩ := ha
  refine ⟨g * h, ?_⟩
  rw [coe_sandwich, hh, Units.val_mul, star_mul]
  simp only [mul_assoc]

end MathlibExt.HermitianSquares
