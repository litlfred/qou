import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal.LkConeVUpdateInl

/-!
# `LinkingWellDefinedReal`, step 10 of 20: `lkConeV_update_inr`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal`. Names and namespaces are unchanged.

Archimedean step: `lkConeV_update_inr`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

lemma lkConeV_update_inr (c : Idx P.n Q.n → E3) (a : Fin (Q.n + 1)) (z : E3) :
    lkConeV P Q (Function.update c (some (.inr a)) z) =
      lkCone (c none) (P.withV fun i => c (some (.inl i)))
        ((Q.withV fun j => c (some (.inr j))).setV a z) := by
  have h1 : (Q.withV fun j => Function.update c (some (.inr a)) z (some (.inr j))) =
      (Q.withV fun j => c (some (.inr j))).setV a z := by
    show (⟨Q.n, Q.two_le, _⟩ : Polygon ℝ E3) = ⟨Q.n, Q.two_le, _⟩
    congr 1; funext k
    by_cases hk : k = a
    · subst hk; rw [Function.update_self]; exact (Function.update_self k z (Q.withV fun j => c (some (Sum.inr j))).v).symm
    · rw [Function.update_of_ne (by simpa using hk)]; exact (Function.update_of_ne hk z (Q.withV fun j => c (some (Sum.inr j))).v).symm
  have h2 : (P.withV fun i => Function.update c (some (.inr a)) z (some (.inl i))) =
      P.withV fun i => c (some (.inl i)) := by
    congr 1
  have h3 : Function.update c (some (.inr a)) z none = c none :=
    Function.update_of_ne (by simp) _ _
  rw [lkConeV, h1, h2, h3]

end QOU.MathlibExt.PL
