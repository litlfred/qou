import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal.TripleSub

/-!
# `LinkingWellDefinedReal`, step 13 of 20: `pair_sub`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal`. Names and namespaces are unchanged.

Archimedean step: `pair_sub`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)
section Joint
variable {P Q} {ε : ℝ} {x : Bool × Idx P.n Q.n → E3}

lemma pair_sub {a b : E3} {A : Set E3} (ha : a ∈ A) (hb : b ∈ A) : ({a, b} : Set E3) ⊆ A := by
  intro p hp
  simp only [mem_insert_iff, mem_singleton_iff] at hp
  rcases hp with rfl | rfl <;> assumption

end Joint
end QOU.MathlibExt.PL
