import QOU.Transcendental.MassTheory.OrthoschemeTiling.IsOpenChordHalfplane

/-!
# `OrthoschemeTiling`, step 7 of 19: `measurableSet_chordHalfplane`

Split from `QOU.Transcendental.MassTheory.OrthoschemeTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeTiling.lean`.

Archimedean step: T1 measurableSet_chordHalfplane
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

theorem measurableSet_chordHalfplane (R θ ψ : ℝ) :
    MeasurableSet (chordHalfplane R θ ψ) :=
  (isOpen_chordHalfplane R θ ψ).measurableSet

end QOU.Archimedean.HyperbolicVolume
