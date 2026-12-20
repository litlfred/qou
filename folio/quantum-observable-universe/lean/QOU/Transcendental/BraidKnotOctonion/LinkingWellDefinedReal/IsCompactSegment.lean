import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal.LkConeVEventually

/-!
# `LinkingWellDefinedReal`, step 7 of 20: `isCompact_segment'`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal`. Names and namespaces are unchanged.

Archimedean step: `isCompact_segment'`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

lemma isCompact_segment' (a b : E3) : IsCompact (segment ℝ a b) := by
  rw [← convexHull_pair]; exact (Set.toFinite _).isCompact_convexHull

end QOU.MathlibExt.PL
