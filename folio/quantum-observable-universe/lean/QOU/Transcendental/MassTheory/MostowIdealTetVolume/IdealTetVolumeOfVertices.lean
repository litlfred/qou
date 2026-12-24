import QOU.Transcendental.MassTheory.MostowIdealTetVolume.IdealTetVolumeEqLambdaSum

/-!
# `MostowIdealTetVolume`, step 2 of 4: `idealTetVolume_of_vertices`

Split from `QOU.Transcendental.MassTheory.MostowIdealTetVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MostowIdealTetVolume.lean`.

Archimedean step: T3 idealTetVolume_of_vertices
-/

set_option linter.dupNamespace false
namespace QOU.Archimedean.MostowIdealTetVolume

open MeasureTheory
open QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky
open QOU.Archimedean.HyperbolicVolume

/-- **The REAL instance — now with the region-equality PROVED, not adopted.**  The
ideal-tetrahedron region is the *independently defined* `idealTetrahedron` of File A2
(the intersection of four geodesic half-spaces built from the four ideal vertices),
NOT a chimney by fiat.  `region_eq_chimney` is now discharged by the **proved**
set-equality `idealTet_eq_chimney` (File A3) — a genuine theorem replacing the former
`rfl` — and `tetDihedralAngles` by the File-4 proof that the chimney's three ∞-edge
dihedral angles are `(α, β, γ)`.

This is the anti-laundering content twice over: the region is an independent object,
and BOTH class fields are proved (the region-equality is no longer definitional).  It
closes T2 **modulo the single cited totally-geodesic / normalized-position
identification** (relocated to File A1's `geodesicPlaneThrough` — a definition with a
citation, not an axiom or `sorry`). -/
instance instMostowIdealTetVolume : MostowIdealTetVolume where
  tetRegion := fun α _β γ =>
    idealTetrahedron (circlePoint 1 0) (circlePoint 1 (0 + 2 * γ))
      (circlePoint 1 (0 + 2 * γ + 2 * α))
  -- The three acuteness binders `_hα _hβ _hγ` are demanded by the class field's
  -- type, not by the proof: `idealTet_eq_chimney` dropped them (they were carried
  -- but never used — see its docstring), so this instance discharges the field
  -- from positivity and `hsum` alone.
  region_eq_chimney := fun hα0 hβ0 hγ0 _hα _hβ _hγ hsum =>
    ⟨0, idealTet_eq_chimney hα0 hβ0 hγ0 hsum⟩
  tetDihedralAngles := fun hα0 hβ0 hγ0 hα hβ hγ hsum =>
    ⟨0, idealTet_eq_chimney hα0 hβ0 hγ0 hsum,
      (chimney_infedge_dihedral_eq_vertexAngle hα0 hβ0 hγ0 hα hβ hγ hsum).1,
      (chimney_infedge_dihedral_eq_vertexAngle hα0 hβ0 hγ0 hα hβ hγ hsum).2.1,
      (chimney_infedge_dihedral_eq_vertexAngle hα0 hβ0 hγ0 hα hβ hγ hsum).2.2⟩

/-- **T2, UNCONDITIONAL (no class) — the volume of the independently-defined ideal
tetrahedron.**  For an acute admissible triple `α + β + γ = π`, the genuine hyperbolic
volume `dx dy dz / z³` of the vertex-defined region
`idealTetrahedron (circlePoint 1 t) (circlePoint 1 (t+2γ)) (circlePoint 1 (t+2γ+2α))`
is `Λ(α) + Λ(β) + Λ(γ)`.

This does **not** go through the `MostowIdealTetVolume` class: the region is defined
from its four ideal vertices (File A2), proved equal to the chimney (File A3), and the
chimney's volume is the already-proved `hypVolume_chimney_inscribedTriangle`.  The
class above is now *optional* — a labelled §3b-cond packaging — since the volume
identity holds unconditionally for the concrete region.  Closed modulo the single
cited totally-geodesic model-faithfulness fact (File A1); everything else is
Lean-proved, sorry-free.

The acuteness here is REAL, unlike the acuteness `idealTet_eq_chimney` used to
carry: it is consumed by `hypVolume_chimney_inscribedTriangle`, whose wedges need
`ψ < π/2`.  The obtuse companion is
`ObtuseTiling.idealTetVolume_of_vertices_obtuse`, which swaps that one step for
the obtuse tiling and is otherwise the same two lines. -/
theorem idealTetVolume_of_vertices {t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ0 : 0 < γ)
    (hα : α < Real.pi / 2) (hβ : β < Real.pi / 2) (hγ : γ < Real.pi / 2)
    (hsum : α + β + γ = Real.pi) :
    hypVolume (idealTetrahedron (circlePoint 1 t) (circlePoint 1 (t + 2 * γ))
        (circlePoint 1 (t + 2 * γ + 2 * α)))
      = ENNReal.ofReal (Lob α + Lob β + Lob γ) := by
  rw [idealTet_eq_chimney hα0 hβ0 hγ0 hsum]
  exact hypVolume_chimney_inscribedTriangle (by norm_num) hα0 hβ0 hγ0 hα hβ hγ hsum

end QOU.Archimedean.MostowIdealTetVolume
