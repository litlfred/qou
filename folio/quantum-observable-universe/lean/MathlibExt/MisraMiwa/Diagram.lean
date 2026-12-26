import MathlibExt.MisraMiwa.Strings
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Data.List.GetD

/-!
# Sequences of row lengths and Young diagrams

`Rows.equivDiagram`: a partition in the sense of `MisraMiwa.Rows` is the same as a Young diagram.
-/

set_option autoImplicit false

namespace MisraMiwa

open Finset

namespace Rows

/-- The row lengths of a Young diagram. -/
def ofDiagram (μ : YoungDiagram) : Rows where
  len := μ.rowLen
  anti := fun _ _ h => μ.rowLen_anti _ _ h
  fin := ⟨μ.colLen 0, by
    by_contra h
    have h1 : (μ.colLen 0, 0) ∈ μ := YoungDiagram.mem_iff_lt_rowLen.2 (Nat.pos_of_ne_zero h)
    exact lt_irrefl _ (YoungDiagram.mem_iff_lt_colLen.1 h1)⟩

/-- The Young diagram with the given row lengths. -/
def diagram (l : Rows) : YoungDiagram where
  cells := (range (Nat.find l.fin) ×ˢ range (l.len 0)).filter fun c => c.2 < l.len c.1
  isLowerSet := fun a b hab ha => by
    simp only [coe_filter, mem_product, mem_range, Set.mem_setOf_eq] at ha ⊢
    have h1 := l.anti hab.1
    have h2 := l.anti (Nat.zero_le b.1)
    have h3 : b.2 ≤ a.2 := hab.2
    have h4 : b.1 ≤ a.1 := hab.1
    omega

theorem mem_diagram {l : Rows} {c : ℕ × ℕ} : c ∈ l.diagram ↔ c.2 < l.len c.1 := by
  show c ∈ ((range (Nat.find l.fin) ×ˢ range (l.len 0)).filter fun c => c.2 < l.len c.1) ↔ _
  rw [mem_filter, mem_product, mem_range, mem_range]
  refine ⟨fun h => h.2, fun h => ⟨⟨?_, ?_⟩, h⟩⟩
  · by_contra h1
    have h2 := l.anti (not_lt.1 h1)
    rw [Nat.find_spec l.fin] at h2
    omega
  · exact h.trans_le (l.anti (Nat.zero_le _))

theorem rowLen_diagram (l : Rows) (j : ℕ) : l.diagram.rowLen j = l.len j := by
  refine le_antisymm ?_ ?_ <;> by_contra h <;> rw [not_le] at h
  · exact lt_irrefl _ (mem_diagram.1 (YoungDiagram.mem_iff_lt_rowLen.2 h : (j, l.len j) ∈ _))
  · exact lt_irrefl _ (YoungDiagram.mem_iff_lt_rowLen.1
      (mem_diagram.2 h : (j, l.diagram.rowLen j) ∈ l.diagram))

/-- Partitions as sequences of row lengths are the same as Young diagrams. -/
def equivDiagram : Rows ≃ YoungDiagram where
  toFun := diagram
  invFun := ofDiagram
  left_inv l := ext l.rowLen_diagram
  right_inv μ := YoungDiagram.ext (Finset.ext fun c => by
    rw [YoungDiagram.mem_cells, YoungDiagram.mem_cells, mem_diagram]
    exact YoungDiagram.mem_iff_lt_rowLen.symm)

theorem restricted_ofDiagram_iff {e : ℕ} {μ : YoungDiagram} : Restricted e (ofDiagram μ) ↔
    e = 0 ∨ ∀ j, μ.rowLens.getD j 0 - μ.rowLens.getD (j + 1) 0 < e := by
  have h : ∀ j, μ.rowLens.getD j 0 = μ.rowLen j := fun j => by
    by_cases hj : j < μ.rowLens.length
    · rw [List.getD_eq_getElem _ _ hj]
      simp only [YoungDiagram.rowLens, List.getElem_map, List.getElem_range]
    · rw [List.getD_eq_default _ _ (not_lt.1 hj)]
      rw [YoungDiagram.length_rowLens, YoungDiagram.colLen] at hj
      by_contra h
      have h1 : (j, 0) ∈ μ := YoungDiagram.mem_iff_lt_rowLen.2 (Nat.pos_of_ne_zero (Ne.symm h))
      exact hj (YoungDiagram.mem_iff_lt_colLen.1 h1)
  simp only [h]; rfl

end Rows

end MisraMiwa
