import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant.LkLDeltaEquiv
import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal

/-!
# `LinkingInvariant`, step 17 of 18: `lkL_unlink₂`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingInvariant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingInvariant`. Names and namespaces are unchanged.

Archimedean step: `lkL_unlink₂`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

theorem lkL_unlink₂ : lkL unlink₂ = 0 := by
  rw [lkL, dif_pos (show unlink₂.k = 2 from rfl)]
  exact lk_eq_zero_of_sep _ _ (unlink₂.disjoint (by decide))
    (fun i => by fin_cases i <;> simp [unlink₂, stdTriangle])
    (fun j => by fin_cases j <;> simp [unlink₂, stdTriangle])

end QOU.MathlibExt.PL
