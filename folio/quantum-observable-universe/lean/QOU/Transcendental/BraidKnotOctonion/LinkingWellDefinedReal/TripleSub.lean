import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal.NearPt

/-!
# `LinkingWellDefinedReal`, step 12 of 20: `triple_sub`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal`. Names and namespaces are unchanged.

Archimedean step: `triple_sub`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)
section Joint
variable {P Q} {ε : ℝ} {x : Bool × Idx P.n Q.n → E3}

lemma triple_sub {a b c : E3} {A : Set E3} (ha : a ∈ A) (hb : b ∈ A) (hc : c ∈ A) :
    ({a, b, c} : Set E3) ⊆ A := by
  intro p hp
  simp only [mem_insert_iff, mem_singleton_iff] at hp
  rcases hp with rfl | rfl | rfl <;> assumption

end Joint
end QOU.MathlibExt.PL
