import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal.SwitchInl

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `LinkingWellDefinedReal`, step 16 of 20: `switch_inr`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal`. Names and namespaces are unchanged.

Archimedean step: `switch_inr`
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

lemma switch_inr (a : Fin (Q.n + 1)) (hs : s (some (.inr a)) = false) :
    lkConeV P Q (sel x (Function.update s (some (.inr a)) true)) = lkConeV P Q (sel x s) := by
  obtain ⟨tP, tP', -, tQ, tQ', tQp⟩ := near_pt h0 h1
  rw [sel_update, lkConeV_update_inr, lkConeV]
  have key := lkCone_setV_right (sel x s none) (x (true, some (.inr a)))
    (P.withV fun i => sel x s (some (.inl i))) (Q.withV fun j => sel x s (some (.inr j))) a
  simp only [Polygon.withV_v, Polygon.withV_next, Polygon.withV_prev] at key
  refine key (fun i => ?_) (fun i => ?_) (fun i => ?_) (fun i => ?_)
  · exact genPos6_of_generalPosition hx (i0 := (s (some (.inr a)), some (.inr a)))
      (i1 := (true, some (.inr a))) (i2 := (s (some (.inr (Q.next a))), some (.inr (Q.next a))))
      (i3 := (s none, none)) (i4 := (s (some (.inl i)), some (.inl i)))
      (i5 := (s (some (.inl (P.next i))), some (.inl (P.next i))))
      (by simp [List.nodup_cons, hs, P.next_ne, (P.next_ne _).symm, Q.next_ne, (Q.next_ne _).symm])
  · refine not_crosses_of_disjoint (fun _ hx => hx.ne'.isUnit) ?_
    rw [← convexHull_pair]; simp only [sel, hs]
    exact disjoint_hulls_of_near (convex_segment _ _) (convex_segment _ _) (hε i a)
      (pair_sub (tP _ i) (tP' _ i)) (triple_sub (tQ false a) (tQ true a) (tQ' _ a))
  · exact genPos6_of_generalPosition hx
      (i0 := (s (some (.inr (Q.prev a))), some (.inr (Q.prev a))))
      (i1 := (s (some (.inr a)), some (.inr a))) (i2 := (true, some (.inr a)))
      (i3 := (s none, none)) (i4 := (s (some (.inl i)), some (.inl i)))
      (i5 := (s (some (.inl (P.next i))), some (.inl (P.next i))))
      (by simp [List.nodup_cons, hs, P.next_ne, (P.next_ne _).symm, Q.prev_ne,
        (Q.prev_ne _).symm])
  · refine not_crosses_of_disjoint (fun _ hx => hx.ne'.isUnit) ?_
    rw [← convexHull_pair]; simp only [sel, hs]
    exact disjoint_hulls_of_near (convex_segment _ _) (convex_segment _ _) (hε i (Q.prev a))
      (pair_sub (tP _ i) (tP' _ i)) (triple_sub (tQ _ _) (tQp false a) (tQp true a))

end Joint
end QOU.MathlibExt.PL
