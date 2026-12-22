import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal.IsCompactSegment

/-!
# `LinkingWellDefinedReal`, step 8 of 20: `disjoint_hulls_of_near`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal`. Names and namespaces are unchanged.

Archimedean step: `disjoint_hulls_of_near`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

lemma disjoint_hulls_of_near {ε : ℝ} {A B : Set E3} (hA : Convex ℝ A) (hB : Convex ℝ B)
    (h : Disjoint (thickening ε A) (thickening ε B)) {s t : Set E3}
    (hs : s ⊆ thickening ε A) (ht : t ⊆ thickening ε B) :
    Disjoint (convexHull ℝ s) (convexHull ℝ t) :=
  h.mono (convexHull_min hs (hA.thickening ε)) (convexHull_min ht (hB.thickening ε))

end QOU.MathlibExt.PL
