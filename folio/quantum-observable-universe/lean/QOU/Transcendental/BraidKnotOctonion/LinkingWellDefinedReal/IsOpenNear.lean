import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal.LkConeVEq

/-!
# `LinkingWellDefinedReal`, step 5 of 20: `isOpen_near`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal`. Names and namespaces are unchanged.

Archimedean step: `isOpen_near`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

lemma isOpen_near (ε : ℝ) : IsOpen {y : Idx P.n Q.n → E3 | Near P Q ε y} := by
  simp only [Near, setOf_and, setOf_forall]
  exact (isOpen_iInter_of_finite fun i =>
      isOpen_lt ((continuous_apply _).dist continuous_const) continuous_const).inter
    (isOpen_iInter_of_finite fun j =>
      isOpen_lt ((continuous_apply _).dist continuous_const) continuous_const)

end QOU.MathlibExt.PL
