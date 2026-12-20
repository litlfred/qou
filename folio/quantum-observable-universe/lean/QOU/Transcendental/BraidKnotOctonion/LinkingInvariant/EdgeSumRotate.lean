import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant.LkSymm
import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal

/-!
# `LinkingInvariant`, step 7 of 18: `edgeSum_rotate`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingInvariant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingInvariant`. Names and namespaces are unchanged.

Archimedean step: `edgeSum_rotate`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

/-- Rotating `P` re-indexes each edge sum. -/
lemma edgeSum_rotate (F : E3 → E3 → ℤ) : edgeSum P.rotate F = edgeSum P F :=
  Equiv.sum_comp (finRotate (P.n + 1)) (fun i => F (P.v i) (P.v (P.next i)))

end QOU.MathlibExt.PL
