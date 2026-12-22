import QOU.Transcendental.MassTheory.ObtuseTiling.CirclePointAddTwoPi
import QOU.Transcendental.MassTheory.ObtuseTiling.IdealTetVolumeOfVerticesObtuse

/-!
# `ObtuseTiling`, step 3 of 4: `idealTetVolume_of_vertices_nonacute`

Split from `QOU.Transcendental.MassTheory.ObtuseTiling` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 idealTetVolume_of_vertices_nonacute
-/


namespace QOU.Archimedean.HyperbolicVolume

open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set MeasureTheory


/-- **The non-acute case in one statement** — obtuse and right-angled together,
`π/2 ≤ γ`. -/
theorem idealTetVolume_of_vertices_nonacute {t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ : π / 2 ≤ γ) (hsum : α + β + γ = π) :
    hypVolume (idealTetrahedron (circlePoint 1 t) (circlePoint 1 (t + 2 * γ))
        (circlePoint 1 (t + 2 * γ + 2 * α)))
      = ENNReal.ofReal (Lob α + Lob β + Lob γ) := by
  rcases eq_or_lt_of_le hγ with h | h
  · exact idealTetVolume_of_vertices_right hα0 hβ0 h.symm hsum
  · exact idealTetVolume_of_vertices_obtuse hα0 hβ0 h hsum


end QOU.Archimedean.HyperbolicVolume
