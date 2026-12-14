import QOU.Transcendental.MassTheory.ObtuseTiling.HypVolumeChimneyInscribedTriangleRight

/-!
# `ObtuseTiling`, step 18 of 20: `idealTetVolume_of_vertices_right`

Split from `QOU.Transcendental.MassTheory.ObtuseTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseTiling.lean`.

Archimedean step: T3 idealTetVolume_of_vertices_right
-/

namespace QOU.Archimedean.HyperbolicVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set MeasureTheory

/-- **MILNOR'S IDENTITY FOR A RIGHT-ANGLED IDEAL TETRAHEDRON**, on the
vertex-defined region.  With this the acute, obtuse and right-angled theorems
cover the WHOLE open angle simplex. -/
theorem idealTetVolume_of_vertices_right {t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ : γ = π / 2) (hsum : α + β + γ = π) :
    hypVolume (idealTetrahedron (circlePoint 1 t) (circlePoint 1 (t + 2 * γ))
        (circlePoint 1 (t + 2 * γ + 2 * α)))
      = ENNReal.ofReal (Lob α + Lob β + Lob γ) := by
  have hγ0 : 0 < γ := by rw [hγ]; positivity
  rw [idealTet_eq_chimney hα0 hβ0 hγ0 hsum]
  exact hypVolume_chimney_inscribedTriangle_right (by norm_num) hα0 hβ0 hγ hsum

end QOU.Archimedean.HyperbolicVolume
