import QOU.Transcendental.MassTheory.OrthoschemePolarReduction.IsOpenOrthoBase

/-!
# `OrthoschemePolarReduction`, step 4 of 9: `measurableSet_orthoBase`

Split from `QOU.Transcendental.MassTheory.OrthoschemePolarReduction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemePolarReduction.lean`.

Archimedean step: T1 measurableSet_orthoBase
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory intervalIntegral Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

theorem measurableSet_orthoBase (R ψ : ℝ) : MeasurableSet (orthoBase R ψ) :=
  (isOpen_orthoBase R ψ).measurableSet

end QOU.Archimedean.HyperbolicVolume
