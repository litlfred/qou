import QOU.Transcendental.MassTheory.OrthoschemeWedgePair.MeasurableSetWedge

/-!
# `OrthoschemeWedgePair`, step 5 of 13: `measurableSet_wedgeSpine`

Split from `QOU.Transcendental.MassTheory.OrthoschemeWedgePair` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeWedgePair.lean`.

Archimedean step: T1 measurableSet_wedgeSpine
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

theorem measurableSet_wedgeSpine (R ψ : ℝ) : MeasurableSet (wedgeSpine R ψ) :=
  measurableSet_Ioo.prod (measurableSet_singleton 0)

end QOU.Archimedean.HyperbolicVolume
