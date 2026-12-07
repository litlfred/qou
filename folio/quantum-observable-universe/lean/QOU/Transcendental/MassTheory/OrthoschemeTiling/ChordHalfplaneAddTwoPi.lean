import QOU.Transcendental.MassTheory.OrthoschemeTiling.MeasurableSetChordHalfplane

/-!
# `OrthoschemeTiling`, step 8 of 19: `chordHalfplane_add_two_pi`

Split from `QOU.Transcendental.MassTheory.OrthoschemeTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeTiling.lean`.

Archimedean step: T1 chordHalfplane_add_two_pi
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- `2π`-periodicity of the chord half-plane, needed exactly twice below (the
two wedges whose neighbour lies past the first vertex). -/
theorem chordHalfplane_add_two_pi (R θ ψ : ℝ) :
    chordHalfplane R (θ + 2 * π) ψ = chordHalfplane R θ ψ := by
  simp [chordHalfplane, Real.cos_add_two_pi, Real.sin_add_two_pi]

end QOU.Archimedean.HyperbolicVolume
