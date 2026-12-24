import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal.WithVNext

/-!
# `LinkingWellDefinedReal`, step 2 of 20: `Polygon.withV_prev`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal`. Names and namespaces are unchanged.

Archimedean step: `Polygon.withV_prev`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ

@[simp] lemma Polygon.withV_prev (P : Polygon ℝ E3) (w : Fin (P.n + 1) → E3) :
    (P.withV w).prev = P.prev := rfl

end QOU.MathlibExt.PL
