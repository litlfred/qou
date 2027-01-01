import Mathlib.Topology.Algebra.Module.FiniteDimension
import QOU.Transcendental.MathlibExt.InvariantFrames.Basic
import QOU.Transcendental.MathlibExt.InvariantFrames.ConnectionNatural

/-!
# The definition of the parallelism of the space of linear frames

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.frameField_apply`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology
open scoped ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The parallelism of the space of linear frames. -/
noncomputable def frameField (Γ : E → E →L[ℝ] E →L[ℝ] E) (u : E × (E →L[ℝ] E)) :
    E × (E →L[ℝ] E) →L[ℝ] E × (E →L[ℝ] E) :=
  (u.2.comp (ContinuousLinearMap.fst ℝ E (E →L[ℝ] E))).prod
    ((ContinuousLinearMap.compL ℝ E E E u.2).comp (ContinuousLinearMap.snd ℝ E (E →L[ℝ] E)) -
      (((ContinuousLinearMap.compL ℝ E E E).flip u.2).comp ((Γ u.1).comp u.2)).comp
        (ContinuousLinearMap.fst ℝ E (E →L[ℝ] E)))

/-- The linear frames over `T`. -/
def frames (T : Set E) : Set (E × (E →L[ℝ] E)) := {u | u.1 ∈ T ∧ u.2.IsInvertible}

theorem frameField_apply (Γ : E → E →L[ℝ] E →L[ℝ] E) (u : E × (E →L[ℝ] E)) (v : E) (A : E →L[ℝ] E) :
    frameField Γ u (v, A) = (u.2 v, u.2.comp A - (Γ u.1 (u.2 v)).comp u.2) := rfl

end MathlibExt.InvariantFrames
