import QOU.Transcendental.MathlibExt.HermitianSquares.IsOpenSquares

/-!
# The open set of Hermitian squares of units, step 12 of 18: `action_transitive`

The overview is in `QOU.Transcendental.MathlibExt.HermitianSquares`.

Archimedean step: T3 `HermitianSquares.action_transitive`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped Topology ContDiff

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A]

variable {A}

variable [CompleteSpace A]

variable (A) in
/-- The open set of the elements `g g*`. -/
def cone : Opens (Herm A) := ⟨squares A, isOpen_squares A⟩

variable (A) in
/-- The action `a ↦ g a g*` of the unit group. -/
noncomputable def action : SmoothAction Aˣ (cone A) where
  act g := sandwich (g : A) (star (g : A))
  mapsTo g _ ha := sandwich_mem_squares g ha
  one_act a _ := sandwich_one_one a
  mul_act g h a _ := sandwich_mul (g : A) h a
  contDiffOn _ := (ContinuousLinearMap.contDiff _).contDiffOn

theorem action_transitive (a : Herm A) (ha : a ∈ cone A) : ∃ g, (action A).act g 1 = a := by
  obtain ⟨g, hg⟩ := ha
  exact ⟨g, Subtype.ext ((sandwich_one (g : A)).trans hg.symm)⟩

end MathlibExt.HermitianSquares
