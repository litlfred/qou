import QOU.Transcendental.MassTheory.OrthoschemeTiling.PerpAddExpand

/-!
# `OrthoschemeTiling`, step 2 of 19: `perp_sub_expand`

Split from `QOU.Transcendental.MassTheory.OrthoschemeTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeTiling.lean`.

Archimedean step: T1 perp_sub_expand
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- Projection on `v_{θ−ψ}`, in the frame at `θ`. -/
theorem perp_sub_expand (θ ψ : ℝ) (w : ℝ × ℝ) :
    -(w.1 * Real.sin (θ - ψ)) + w.2 * Real.cos (θ - ψ)
      = (w.1 * Real.cos θ + w.2 * Real.sin θ) * Real.sin ψ
        + (-(w.1 * Real.sin θ) + w.2 * Real.cos θ) * Real.cos ψ := by
  simp only [Real.sin_sub, Real.cos_sub]; ring

end QOU.Archimedean.HyperbolicVolume
