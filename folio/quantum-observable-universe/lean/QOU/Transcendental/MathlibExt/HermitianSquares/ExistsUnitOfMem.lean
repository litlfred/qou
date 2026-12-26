import QOU.Transcendental.MathlibExt.HermitianSquares.NonemptyLocalSection

/-!
# The open set of Hermitian squares of units, step 16 of 18: `exists_unit_of_mem`

The overview is in `QOU.Transcendental.MathlibExt.HermitianSquares`.

Archimedean step: T3 `HermitianSquares.exists_unit_of_mem`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped Topology ContDiff

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A]

variable {A}

variable [CompleteSpace A]

variable {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]

omit [CompleteSpace A] [ContinuousStar A] in
theorem exists_unit_of_mem {a : Herm A} (ha : a ∈ squares A) : ∃ u : Aˣ, (u : A) = a := by
  obtain ⟨g, hg⟩ := ha
  exact ⟨g * star g, by rw [hg, Units.val_mul, Units.coe_star]⟩

end MathlibExt.HermitianSquares
