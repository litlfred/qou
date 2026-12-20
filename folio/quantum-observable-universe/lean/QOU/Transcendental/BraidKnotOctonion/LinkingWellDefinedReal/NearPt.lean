import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal.LkConeVUpdateInr

/-!
# `LinkingWellDefinedReal`, step 11 of 20: `near_pt`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal`. Names and namespaces are unchanged.

Archimedean step: `near_pt`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)
section Joint
variable {P Q} {ε : ℝ} {x : Bool × Idx P.n Q.n → E3}

lemma near_pt (h0 : Near P Q ε fun a => x (false, a)) (h1 : Near P Q ε fun a => x (true, a)) :
    (∀ b i, x (b, some (.inl i)) ∈ thickening ε (P.edge i)) ∧
      (∀ b i, x (b, some (.inl (P.next i))) ∈ thickening ε (P.edge i)) ∧
      (∀ b i, x (b, some (.inl i)) ∈ thickening ε (P.edge (P.prev i))) ∧
      (∀ b j, x (b, some (.inr j)) ∈ thickening ε (Q.edge j)) ∧
      (∀ b j, x (b, some (.inr (Q.next j))) ∈ thickening ε (Q.edge j)) ∧
      (∀ b j, x (b, some (.inr j)) ∈ thickening ε (Q.edge (Q.prev j))) := by
  have nP : ∀ b i, dist (x (b, some (.inl i))) (P.v i) < ε := by
    intro b; cases b
    · exact h0.1
    · exact h1.1
  have nQ : ∀ b j, dist (x (b, some (.inr j))) (Q.v j) < ε := by
    intro b; cases b
    · exact h0.2
    · exact h1.2
  refine ⟨fun b i => mem_thickening_iff.2 ⟨_, left_mem_segment ℝ _ _, nP b i⟩,
    fun b i => mem_thickening_iff.2 ⟨_, right_mem_segment ℝ _ _, nP b _⟩,
    fun b i => mem_thickening_iff.2 ⟨P.v i, ?_, nP b i⟩,
    fun b j => mem_thickening_iff.2 ⟨_, left_mem_segment ℝ _ _, nQ b j⟩,
    fun b j => mem_thickening_iff.2 ⟨_, right_mem_segment ℝ _ _, nQ b _⟩,
    fun b j => mem_thickening_iff.2 ⟨Q.v j, ?_, nQ b j⟩⟩
  · rw [Polygon.edge, P.next_prev]; exact right_mem_segment ℝ _ _
  · rw [Polygon.edge, Q.next_prev]; exact right_mem_segment ℝ _ _

end Joint
end QOU.MathlibExt.PL
