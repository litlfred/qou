import QOU.Transcendental.MassTheory.OrthoschemeWedgePair.IsOpenWedge

/-!
# `OrthoschemeWedgePair`, step 4 of 13: `measurableSet_wedge`

Split from `QOU.Transcendental.MassTheory.OrthoschemeWedgePair` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeWedgePair.lean`.

Archimedean step: T1 measurableSet_wedge
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

theorem measurableSet_wedge (R ψ : ℝ) : MeasurableSet (wedge R ψ) :=
  (isOpen_wedge R ψ).measurableSet

end QOU.Archimedean.HyperbolicVolume
