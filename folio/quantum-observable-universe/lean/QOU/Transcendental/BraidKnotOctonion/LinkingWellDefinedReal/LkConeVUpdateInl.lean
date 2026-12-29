import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal.DisjointHullsOfNear

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `LinkingWellDefinedReal`, step 9 of 20: `lkConeV_update_inl`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal`. Names and namespaces are unchanged.

Archimedean step: `lkConeV_update_inl`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

lemma lkConeV_update_inl (c : Idx P.n Q.n → E3) (a : Fin (P.n + 1)) (z : E3) :
    lkConeV P Q (Function.update c (some (.inl a)) z) =
      lkCone (c none) ((P.withV fun i => c (some (.inl i))).setV a z)
        (Q.withV fun j => c (some (.inr j))) := by
  have h1 : (P.withV fun i => Function.update c (some (.inl a)) z (some (.inl i))) =
      (P.withV fun i => c (some (.inl i))).setV a z := by
    show (⟨P.n, P.two_le, _⟩ : Polygon ℝ E3) = ⟨P.n, P.two_le, _⟩
    congr 1; funext k
    by_cases hk : k = a
    · subst hk; simp
    · rw [Function.update_of_ne hk, Function.update_of_ne (by simpa using hk)]; rfl
  have h2 : (Q.withV fun j => Function.update c (some (.inl a)) z (some (.inr j))) =
      Q.withV fun j => c (some (.inr j)) := by
    congr 1
  have h3 : Function.update c (some (.inl a)) z none = c none :=
    Function.update_of_ne (by simp) _ _
  rw [lkConeV, h1, h2, h3]

end QOU.MathlibExt.PL
