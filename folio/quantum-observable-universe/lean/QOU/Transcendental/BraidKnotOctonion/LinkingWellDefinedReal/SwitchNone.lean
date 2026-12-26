import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal.PairSub

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `LinkingWellDefinedReal`, step 14 of 20: `switch_none`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal`. Names and namespaces are unchanged.

Archimedean step: `switch_none`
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

lemma switch_none (hs : s none = false) :
    lkConeV P Q (sel x (Function.update s none true)) = lkConeV P Q (sel x s) := by
  rw [sel_update]
  have e : lkConeV P Q (Function.update (sel x s) none (x (true, none))) =
      lkCone (x (true, none)) (P.withV fun i => sel x s (some (.inl i)))
        (Q.withV fun j => sel x s (some (.inr j))) := by
    simp [lkConeV]
  rw [e, lkConeV]
  refine (lkCone_indep _ _ _ _ fun i j => ?_).symm
  exact genPos6_of_generalPosition hx (i0 := (s (some (.inr j)), some (.inr j)))
    (i1 := (s (some (.inr (Q.next j))), some (.inr (Q.next j)))) (i2 := (s none, none))
    (i3 := (true, none)) (i4 := (s (some (.inl i)), some (.inl i)))
    (i5 := (s (some (.inl (P.next i))), some (.inl (P.next i))))
    (by simp [List.nodup_cons, hs, P.next_ne, (P.next_ne _).symm, Q.next_ne, (Q.next_ne _).symm])

end Joint
end QOU.MathlibExt.PL
