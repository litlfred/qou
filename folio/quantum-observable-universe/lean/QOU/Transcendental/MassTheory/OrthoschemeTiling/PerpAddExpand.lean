import QOU.Transcendental.MassTheory.OrthoschemeLambdaSum

/-!
# `OrthoschemeTiling`, step 1 of 19: `perp_add_expand`

Split from `QOU.Transcendental.MassTheory.OrthoschemeTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeTiling.lean`.

Archimedean step: T1 perp_add_expand
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-! ### 1. Frame expansions

Rotating the test direction by `±ψ` re-expresses a perpendicular projection in
the frame at `θ`.  Both are pure `ring` after the addition formulas — no
Pythagorean identity is needed, because nothing here is being *rotated*; the
point is fixed and only the test direction moves. -/

/-- Projection on `v_{θ+ψ}`, in the frame at `θ`. -/
theorem perp_add_expand (θ ψ : ℝ) (w : ℝ × ℝ) :
    -(w.1 * Real.sin (θ + ψ)) + w.2 * Real.cos (θ + ψ)
      = -((w.1 * Real.cos θ + w.2 * Real.sin θ) * Real.sin ψ)
        + (-(w.1 * Real.sin θ) + w.2 * Real.cos θ) * Real.cos ψ := by
  simp only [Real.sin_add, Real.cos_add]; ring

end QOU.Archimedean.HyperbolicVolume
