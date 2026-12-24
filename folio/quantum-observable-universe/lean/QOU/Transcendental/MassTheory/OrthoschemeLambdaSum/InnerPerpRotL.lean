import QOU.Transcendental.MassTheory.OrthoschemeRotation

/-!
# `OrthoschemeLambdaSum`, step 1 of 7: `inner_perp_rotL`

Split from `QOU.Transcendental.MassTheory.OrthoschemeLambdaSum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeLambdaSum.lean`.

Archimedean step: T1 inner_perp_rotL
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-! ### 1. Each wedge sits strictly inside a half-plane through each edge

The identity that removes all angular reasoning from what follows. -/

/-- **Rotating, then testing against the perpendicular of the `(θ+ψ)`
direction, sees only `ψ`.**  The `θ` cancels — which is why the separation
below is a linear inequality rather than an angular comparison. -/
theorem inner_perp_rotL (θ ψ : ℝ) (v : ℝ × ℝ) :
    -((rotL θ v).1 * Real.sin (θ + ψ)) + (rotL θ v).2 * Real.cos (θ + ψ)
      = -(v.1 * Real.sin ψ) + v.2 * Real.cos ψ := by
  have hpyth := Real.sin_sq_add_cos_sq θ
  simp only [rotL_apply, Real.sin_add, Real.cos_add]
  linear_combination (-(v.1 * Real.sin ψ) + v.2 * Real.cos ψ) * hpyth

end QOU.Archimedean.HyperbolicVolume
