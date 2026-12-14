import QOU.Transcendental.MassTheory.OrthoschemeRotation.InnerURotL

/-!
# `OrthoschemeRotation`, step 10 of 16: `inner_v_rotL`

Split from `QOU.Transcendental.MassTheory.OrthoschemeRotation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeRotation.lean`.

Archimedean step: T1 inner_v_rotL
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- …and projecting on the perpendicular returns the ordinate. -/
theorem inner_v_rotL (θ : ℝ) (w : ℝ × ℝ) :
    -((rotL θ w).1 * Real.sin θ) + (rotL θ w).2 * Real.cos θ = w.2 := by
  have hpyth := Real.sin_sq_add_cos_sq θ
  simp only [rotL_apply]
  linear_combination w.2 * hpyth

end QOU.Archimedean.HyperbolicVolume
