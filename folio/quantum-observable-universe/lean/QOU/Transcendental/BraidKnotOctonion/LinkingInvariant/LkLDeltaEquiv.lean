import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant.LkLMove
import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal

/-!
# `LinkingInvariant`, step 16 of 18: `lkL_deltaEquiv`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingInvariant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingInvariant`. Names and namespaces are unchanged.

Archimedean step: `lkL_deltaEquiv`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

/-- **The linking number is an invariant of Δ-equivalence.** -/
theorem lkL_deltaEquiv {L L' : PolygonalLink ℝ E3} (h : DeltaEquiv L L') : lkL L = lkL L' := by
  induction h with
  | rel _ _ h => exact lkL_move h
  | refl => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2

/-! ## The Hopf link and the unlink -/

end QOU.MathlibExt.PL
