import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal.SwitchInr

/-!
# `LinkingWellDefinedReal`, step 17 of 20: `lkConeV_eq_of_joint`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal`. Names and namespaces are unchanged.

Archimedean step: `lkConeV_eq_of_joint`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)
section Joint
variable {P Q} {ε : ℝ} {x : Bool × Idx P.n Q.n → E3}
variable (hε : ∀ i j, Disjoint (thickening ε (P.edge i)) (thickening ε (Q.edge j)))
  (hx : GeneralPosition x) (h0 : Near P Q ε fun a => x (false, a))
  (h1 : Near P Q ε fun a => x (true, a)) (s : Idx P.n Q.n → Bool)
include hε hx h0 h1

theorem lkConeV_eq_of_joint :
    lkConeV P Q (fun a => x (false, a)) = lkConeV P Q (fun a => x (true, a)) :=
  joint_switch_invariant x (lkConeV P Q)
    (fun s hs => switch_none hε hx h0 h1 s hs)
    (fun s i hs => switch_inl hε hx h0 h1 s i hs)
    (fun s j hs => switch_inr hε hx h0 h1 s j hs)

end Joint
end QOU.MathlibExt.PL
