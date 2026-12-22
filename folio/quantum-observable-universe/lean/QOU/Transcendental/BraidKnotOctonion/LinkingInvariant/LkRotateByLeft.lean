import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant.LkRotate
import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal

/-!
# `LinkingInvariant`, step 10 of 18: `lk_rotateBy_left`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingInvariant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingInvariant`. Names and namespaces are unchanged.

Archimedean step: `lk_rotateBy_left`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

theorem lk_rotateBy_left (r : ℕ) : lk (P.rotateBy r) Q = lk P Q := by
  induction r with
  | zero => rfl
  | succ r ih => rw [Polygon.rotateBy, lk_rotate, ih]

end QOU.MathlibExt.PL
