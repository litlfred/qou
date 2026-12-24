import BraidKnotOctonion.Topology.PL.LinkingWellDefined
import BraidKnotOctonion.Topology.PL.VertexMove
import QOU.Transcendental.BraidKnotOctonion.Topology.PL.ThinTriangle
import QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal.IotaEqOfIsPreconnected

/-!
# `LinkingWellDefinedReal`, step 1 of 20: `Polygon.withV_next`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal`. Names and namespaces are unchanged.

Archimedean step: `Polygon.withV_next`
-/

set_option autoImplicit false



namespace QOU.MathlibExt.PL

open Finset Polygon Metric Set Filter Topology

local notation "E3" => Fin 3 → ℝ

/-- The polygon with the same vertex count as `P` and vertices `w`. -/
def Polygon.withV (P : Polygon ℝ E3) (w : Fin (P.n + 1) → E3) : Polygon ℝ E3 :=
  ⟨P.n, P.two_le, w⟩

@[simp] lemma Polygon.withV_next (P : Polygon ℝ E3) (w : Fin (P.n + 1) → E3) :
    (P.withV w).next = P.next := rfl

end QOU.MathlibExt.PL
