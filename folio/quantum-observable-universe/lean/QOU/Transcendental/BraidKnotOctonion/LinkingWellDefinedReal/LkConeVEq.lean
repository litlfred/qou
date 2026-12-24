import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal.WithVV

/-!
# `LinkingWellDefinedReal`, step 4 of 20: `lkConeV_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal`. Names and namespaces are unchanged.

Archimedean step: `lkConeV_eq`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

lemma lkConeV_eq (c : Idx P.n Q.n → E3) : lkConeV P Q c =
    ∑ j, ∑ i, iota (c (some (.inr j))) (c (some (.inr (Q.next j)))) (c none)
      (c (some (.inl i))) (c (some (.inl (P.next i)))) := rfl

/-- The vertices of the configuration `c` are within `ε` of those of `P` and `Q`. -/
def Near (ε : ℝ) (c : Idx P.n Q.n → E3) : Prop :=
  (∀ i, dist (c (some (.inl i))) (P.v i) < ε) ∧ ∀ j, dist (c (some (.inr j))) (Q.v j) < ε

end QOU.MathlibExt.PL
