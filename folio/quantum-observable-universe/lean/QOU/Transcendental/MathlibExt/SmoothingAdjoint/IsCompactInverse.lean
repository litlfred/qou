import MathlibExt.RingInverseSupport
import Mathlib.Topology.LocallyConstant.Basic
import QOU.Transcendental.MathlibExt.SmoothVectorsQuadratic

/-!
# The adjoint of a smoothing operator, and vectors that the Lie algebra annihilates, step 1 of 6: `isCompact_inverse`

The overview is in `QOU.Transcendental.MathlibExt.SmoothingAdjoint`.

Archimedean step: T3 `SmoothVectors.isCompact_inverse`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory UnitsMeasurable RingInverseSupport
open scoped ContDiff Topology InnerProductSpace

section

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} {f : A → ℝ} {K : Set A}

omit [NormedAlgebra ℝ A] in
theorem isCompact_inverse (hK : IsCompact K) (hKu : K ⊆ {x | IsUnit x}) :
    IsCompact (Ring.inverse '' K) := by
  refine hK.image_of_continuousOn fun x hx => ?_
  obtain ⟨g, hg⟩ := hKu hx
  rw [← hg]
  exact (NormedRing.inverse_continuousAt g).continuousWithinAt

end

end MathlibExt.SmoothVectors
