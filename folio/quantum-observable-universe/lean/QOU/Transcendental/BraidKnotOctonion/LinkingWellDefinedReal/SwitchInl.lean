import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal.SwitchNone

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `LinkingWellDefinedReal`, step 15 of 20: `switch_inl`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal`. Names and namespaces are unchanged.

Archimedean step: `switch_inl`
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

lemma switch_inl (a : Fin (P.n + 1)) (hs : s (some (.inl a)) = false) :
    lkConeV P Q (sel x (Function.update s (some (.inl a)) true)) = lkConeV P Q (sel x s) := by
  obtain ⟨tP, tP', tPp, tQ, tQ', -⟩ := near_pt h0 h1
  rw [sel_update, lkConeV_update_inl, lkConeV]
  have key := lkCone_setV_left (sel x s none) (x (true, some (.inl a)))
    (P.withV fun i => sel x s (some (.inl i))) (Q.withV fun j => sel x s (some (.inr j))) a
  simp only [Polygon.withV_v, Polygon.withV_next, Polygon.withV_prev] at key
  refine key (fun j => ?_) (fun j => ?_) (fun j => ?_) (fun j => ?_)
  · exact genPos6_of_generalPosition hx (i0 := (s (some (.inr j)), some (.inr j)))
      (i1 := (s (some (.inr (Q.next j))), some (.inr (Q.next j)))) (i2 := (s none, none))
      (i3 := (s (some (.inl a)), some (.inl a))) (i4 := (true, some (.inl a)))
      (i5 := (s (some (.inl (P.next a))), some (.inl (P.next a))))
      (by simp [List.nodup_cons, hs, P.next_ne, (P.next_ne _).symm, Q.next_ne, (Q.next_ne _).symm])
  · refine not_crosses_of_disjoint (fun _ hx => hx.ne'.isUnit) ?_
    rw [← convexHull_pair]; simp only [sel, hs]
    exact (disjoint_hulls_of_near (convex_segment _ _) (convex_segment _ _) (hε a j)
      (triple_sub (tP false a) (tP true a) (tP' _ a)) (pair_sub (tQ _ j) (tQ' _ j))).symm
  · exact genPos6_of_generalPosition hx (i0 := (s (some (.inr j)), some (.inr j)))
      (i1 := (s (some (.inr (Q.next j))), some (.inr (Q.next j)))) (i2 := (s none, none))
      (i3 := (s (some (.inl (P.prev a))), some (.inl (P.prev a))))
      (i4 := (s (some (.inl a)), some (.inl a))) (i5 := (true, some (.inl a)))
      (by simp [List.nodup_cons, hs, P.prev_ne, (P.prev_ne _).symm, Q.next_ne,
        (Q.next_ne _).symm])
  · refine not_crosses_of_disjoint (fun _ hx => hx.ne'.isUnit) ?_
    rw [← convexHull_pair]; simp only [sel, hs]
    exact (disjoint_hulls_of_near (convex_segment _ _) (convex_segment _ _) (hε (P.prev a) j)
      (triple_sub (tP _ _) (tPp false a) (tPp true a)) (pair_sub (tQ _ j) (tQ' _ j))).symm

end Joint
end QOU.MathlibExt.PL
