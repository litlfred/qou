import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity.OctahedralMemAngleSimplex

/-!
# `IdealTetrahedronVolumeConcavity`, step 11 of 11: `volChart_maximiser_unique`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity` so that each module carries one archimedean step.
The file's overview is in `IdealTetrahedronVolumeConcavity.lean`. Statement and proof unchanged.

Archimedean step: T3 volChart_maximiser_unique
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set

/-- **At most one maximiser.**  The immediate consequence, and the shape
`qou-krvm` needs on the polytope (there, for the polytope's own functional --
see the header: this is the single-tetrahedron simplex, not that polytope). -/
theorem volChart_maximiser_unique {x y : ℝ × ℝ}
    (hx : IsMaxOn volChart angleSimplex x) (hy : IsMaxOn volChart angleSimplex y)
    (hxs : x ∈ angleSimplex) (hys : y ∈ angleSimplex) : x = y :=
  strictConcaveOn_volChart.eq_of_isMaxOn hx hy hxs hys

end IdealTetrahedronConcavity
