import QOU.Transcendental.MassTheory.OrthoschemeTiling.ChordHalfplaneAddTwoPi

/-!
# `OrthoschemeTiling`, step 9 of 19: `measurableSet_inscribedTriangle`

Split from `QOU.Transcendental.MassTheory.OrthoschemeTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeTiling.lean`.

Archimedean step: T1 measurableSet_inscribedTriangle
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **The triangle inscribed in the circle of radius `R`** with inscribed
angles `(α, β, γ)` and first vertex at angle `t`, as the intersection of its
three chord half-planes.

See `inscribedTriangle_vertex_incidence` for the anchor that ties this
definition to the triangle with the three named vertices. -/
def inscribedTriangle (R t α β γ : ℝ) : Set (ℝ × ℝ) :=
  chordHalfplane R (t + γ) γ ∩ chordHalfplane R (t + 2 * γ + α) α ∩
    chordHalfplane R (t + 2 * γ + 2 * α + β) β

theorem measurableSet_inscribedTriangle (R t α β γ : ℝ) :
    MeasurableSet (inscribedTriangle R t α β γ) :=
  ((measurableSet_chordHalfplane _ _ _).inter
    (measurableSet_chordHalfplane _ _ _)).inter (measurableSet_chordHalfplane _ _ _)

end QOU.Archimedean.HyperbolicVolume
