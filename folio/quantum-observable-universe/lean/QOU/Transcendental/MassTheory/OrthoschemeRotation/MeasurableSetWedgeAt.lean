import QOU.Transcendental.MassTheory.OrthoschemeRotation.WedgeAtEqImage

/-!
# `OrthoschemeRotation`, step 12 of 16: `measurableSet_wedgeAt`

Split from `QOU.Transcendental.MassTheory.OrthoschemeRotation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeRotation.lean`.

Archimedean step: T1 measurableSet_wedgeAt
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

theorem measurableSet_wedgeAt (R θ ψ : ℝ) : MeasurableSet (wedgeAt R θ ψ) := by
  rw [wedgeAt_eq_image]
  exact (rotE θ).measurableEmbedding.measurableSet_image.mpr (measurableSet_wedge R ψ)

end QOU.Archimedean.HyperbolicVolume
