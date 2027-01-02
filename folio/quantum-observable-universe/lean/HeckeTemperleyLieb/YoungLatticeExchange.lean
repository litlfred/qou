import HeckeTemperleyLieb.YoungDiagramAddCell

/-!
# QOU.Mathlib.YoungLatticeExchange — corner and addable counts for the branching sum

The exchange `(λ, removable corner) ≃ (λ ∖ c, that corner, now addable)` and its
round-trips are `cornerAddEquiv` in `QOU.Mathlib.YoungDiagramAddCell`. This file relates
the finsets `cornerCells` and `addableCells` of `QOU.Mathlib.YoungDiagramAddable` to the
index type of the branching theorem, and shows that both are non-empty.

Pure combinatorics; nothing archimedean (§7c).
-/

namespace QOU.Mathlib

open YoungDiagram Finset

variable {μ : YoungDiagram}

/-! ## Bridge to the branching theorem's index type

`QOU.Mathlib.numStandardYoungTableaux_branching` sums over the SUBTYPE
`{c // IsCornerCell μ c}`; `YoungDiagramAddable` counts with the FINSET `cornerCells μ`.
`mem_cornerCells` makes the two agree. -/

theorem card_cornerCells_eq_card_subtype (μ : YoungDiagram)
    [Fintype {c : ℕ × ℕ // IsCornerCell μ c}] :
    (cornerCells μ).card = Fintype.card {c : ℕ × ℕ // IsCornerCell μ c} :=
  (Fintype.card_of_subtype (cornerCells μ) (fun _ => mem_cornerCells μ _)).symm

/-- The number of summands in the branching sum is one less than the number of addable
cells — the differential property in the form the branching sum sees it. -/
theorem card_subtype_corners_add_one (μ : YoungDiagram)
    [Fintype {c : ℕ × ℕ // IsCornerCell μ c}] :
    Fintype.card {c : ℕ × ℕ // IsCornerCell μ c} + 1 = (addableCells μ).card := by
  rw [← card_cornerCells_eq_card_subtype, card_addableCells_eq_card_cornerCells_succ]

/-! ## Non-vacuity

`card_addableCells_eq_card_cornerCells_succ` asserts nothing if both families are empty —
it would read `1 = 0 + 1` on every diagram. Both are shown inhabited structurally. -/

theorem addableCells_nonempty (μ : YoungDiagram) : (addableCells μ).Nonempty := by
  refine ⟨(0, μ.rowLen 0), ?_⟩
  rw [mem_addableCells]
  exact (addable_iff μ 0 (μ.rowLen 0)).mpr ⟨rfl, Or.inl rfl⟩

/-- Any non-empty diagram has a removable corner: the last non-empty row carries one. -/
theorem cornerCells_nonempty (μ : YoungDiagram) (h : 0 < μ.colLen 0) :
    (cornerCells μ).Nonempty := by
  refine ⟨(μ.colLen 0 - 1, μ.rowLen (μ.colLen 0 - 1) - 1), ?_⟩
  rw [mem_cornerCells]
  have h1 : 0 < μ.rowLen (μ.colLen 0 - 1) := (rowLen_pos_iff μ _).mpr (by omega)
  have h2 : ¬ (0 < μ.rowLen (μ.colLen 0 - 1 + 1)) := by
    rw [rowLen_pos_iff]; omega
  exact (corner_iff μ _ _).mpr ⟨by omega, by omega⟩

end QOU.Mathlib
