import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
import Mathlib.Topology.Algebra.Module.Star
import MathlibExt.HermitianPart
import QOU.Transcendental.MathlibExt.HomogeneousForms

/-!
# The open set of Hermitian squares of units, step 1 of 18: `proj_coe`

The overview is in `QOU.Transcendental.MathlibExt.HermitianSquares`.

Archimedean step: T3 `HermitianSquares.proj_coe`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped Topology ContDiff

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A]

/-- The real normed space of self-adjoint elements. -/
abbrev Herm : Type := selfAdjoint.submodule ℝ A

/-- The projection `a ↦ (a + a*)/2` to the self-adjoint elements. -/
noncomputable def proj : A →L[ℝ] Herm A :=
  selfAdjointPartL ℝ A

variable {A}

theorem proj_coe (a : Herm A) : proj A (a : A) = a := by
  refine Subtype.ext ?_
  change (⅟2 : ℝ) • ((a : A) + star (a : A)) = a
  rw [show star (a : A) = a from a.2, ← two_smul ℝ (a : A), smul_smul, invOf_mul_self, one_smul]

end MathlibExt.HermitianSquares
