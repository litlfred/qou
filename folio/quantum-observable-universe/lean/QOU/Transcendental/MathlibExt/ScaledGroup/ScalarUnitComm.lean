import Mathlib.GroupTheory.NoncommCoprod
import Mathlib.Topology.Algebra.IsUniformGroup.Basic
import QOU.Transcendental.MathlibExt.ConeNormalisation
import QOU.Transcendental.MathlibExt.SmoothFormsAcyclic

/-!
# A discrete group of units together with the powers of a homothety, step 1 of 8: `scalarUnit_comm`

The overview is in `QOU.Transcendental.MathlibExt.ScaledGroup`.

Archimedean step: T3 `HermitianSquares.scalarUnit_comm`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {Γ : Type} [Group Γ] (f : Γ →* Aˣ)

omit [StarRing A] [StarModule ℝ A] [ContinuousStar A] [CompleteSpace A] in
theorem scalarUnit_comm {r : ℝ} (hr : 0 < r) (g : Aˣ) : Commute g (scalarUnit r hr) :=
  Units.ext (Algebra.commutes _ (g : A)).symm

end MathlibExt.HermitianSquares
