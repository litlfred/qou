import QOU.Transcendental.MassTheory.OrthoschemeRotation.RotEApply

/-!
# `OrthoschemeRotation`, step 5 of 16: `rotE_injective`

Split from `QOU.Transcendental.MassTheory.OrthoschemeRotation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeRotation.lean`.

Archimedean step: T1 rotE_injective
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

theorem rotE_injective (θ : ℝ) : Function.Injective (rotL θ) :=
  (rotE θ).injective

end QOU.Archimedean.HyperbolicVolume
