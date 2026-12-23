import QOU.Transcendental.MathlibExt.HermitianSquares.CoeSandwich

/-!
# The open set of Hermitian squares of units, step 3 of 18: `one_mem_squares`

The overview is in `QOU.Transcendental.MathlibExt.HermitianSquares`.

Archimedean step: T3 `HermitianSquares.one_mem_squares`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped Topology ContDiff

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A]

variable {A}

variable (A) in
/-- The set of the elements `g g*`, with `g` a unit. -/
def squares : Set (Herm A) :=
  {a | ∃ g : Aˣ, (a : A) = g * star (g : A)}

omit [ContinuousStar A] in
theorem one_mem_squares : (1 : Herm A) ∈ squares A :=
  ⟨1, by rw [coe_one, Units.val_one, star_one, mul_one]⟩

end MathlibExt.HermitianSquares
