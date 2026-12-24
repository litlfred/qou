import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant.EdgeSumRotate
import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal

/-!
# `LinkingInvariant`, step 8 of 18: `lkCone_rotate`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingInvariant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingInvariant`. Names and namespaces are unchanged.

Archimedean step: `lkCone_rotate`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

lemma lkCone_rotate (o : E3) : lkCone o P.rotate Q = lkCone o P Q := by
  have hL : lkCone o P.rotate Q =
      ∑ j, edgeSum P.rotate (fun x y => iota (Q.v j) (Q.v (Q.next j)) o x y) := rfl
  have hR : lkCone o P Q = ∑ j, edgeSum P (fun x y => iota (Q.v j) (Q.v (Q.next j)) o x y) := rfl
  rw [hL, hR]
  simp only [edgeSum_rotate]

end QOU.MathlibExt.PL
