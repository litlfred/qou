import HeckeTemperleyLieb.ContentWordCount

/-!
# The lexicographic order and bead diagrams

`LowerB β γ` says that at the last place where they differ, `γ` has a bead and `β` has none. On the
bead diagrams of partitions this is the lexicographic order of the row lengths (`lowerB_of_lt`,
`lt_of_lowerB`). A bead diagram with a content word of length `n` belongs to a partition of `n`
(`exists_rows_of_words`), and adding a good node adds one box (`Chain.card`).
-/

set_option autoImplicit false

namespace MisraMiwa

open Finset Function

variable {e : ℕ}

theorem LowerB.irrefl {β : ℤ → Bool} : ¬ LowerB β β := by
  rintro ⟨y, h1, h2, -⟩
  rw [h1] at h2; cases h2

theorem LowerB.trans {α β γ : ℤ → Bool} (h : LowerB α β) (h' : LowerB β γ) : LowerB α γ := by
  obtain ⟨y, h1, h2, h3⟩ := h
  obtain ⟨z, g1, g2, g3⟩ := h'
  rcases lt_trichotomy y z with hyz | rfl | hyz
  · exact ⟨z, by rw [h3 z hyz, g1], g2, fun x hx => by rw [h3 x (by omega), g3 x hx]⟩
  · rw [g1] at h2; cases h2
  · exact ⟨y, h1, by rw [← g3 y hyz, h2], fun x hx => by rw [h3 x hx, g3 x (by omega)]⟩

namespace Rows

theorem lowerB_of_lt {l l' : Rows} {j : ℕ} (h : ∀ s < j, l.len s = l'.len s)
    (h' : l.len j < l'.len j) : LowerB l.maya.bead l'.maya.bead := by
  have hp : ∀ s < j, l.pos s = l'.pos s := fun s hs => by unfold pos; rw [h s hs]
  have h0 : l.pos j < l'.pos j := by unfold pos; omega
  refine ⟨l'.pos j, l.bead_false_iff.2 fun k hk => ?_, l'.bead_iff.2 ⟨j, rfl⟩, fun x hx => ?_⟩
  · rcases lt_trichotomy k j with h1 | rfl | h1
    · rw [hp k h1] at hk
      exact absurd (l'.pos_inj hk) h1.ne
    · omega
    · have := l.pos_lt h1; omega
  · rw [Bool.eq_iff_iff, l.bead_iff, l'.bead_iff]
    constructor
    · rintro ⟨k, rfl⟩
      have h1 : k < j := l.pos_lt_iff.1 (by omega)
      exact ⟨k, (hp k h1).symm⟩
    · rintro ⟨k, rfl⟩
      exact ⟨k, hp k (l'.pos_lt_iff.1 hx)⟩

/-- The lexicographic order of the row lengths. -/
theorem lt_of_lowerB {l l' : Rows} (h : LowerB l.maya.bead l'.maya.bead) :
    toLex l.len < toLex l'.len := by
  rcases lt_trichotomy (toLex l.len) (toLex l'.len) with h1 | h1 | h1
  · exact h1
  · rw [show l = l' from ext fun j => congrFun (toLex.injective h1) j] at h
    exact absurd h LowerB.irrefl
  · obtain ⟨j, h2, h3⟩ := h1
    exact absurd (h.trans (lowerB_of_lt h2 h3)) LowerB.irrefl

/-- The number of boxes. -/
def card (l : Rows) : ℕ := l.diagram.cells.card

theorem ofDiagram_diagram (l : Rows) : ofDiagram l.diagram = l := equivDiagram.symm_apply_apply l

theorem diagram_ofDiagram (μ : YoungDiagram) : (ofDiagram μ).diagram = μ :=
  equivDiagram.apply_symm_apply μ

theorem card_ofDiagram (μ : YoungDiagram) : (ofDiagram μ).card = μ.cells.card := by
  rw [card, diagram_ofDiagram]

theorem Adds.card {l l' : Rows} {j : ℕ} (h : Adds l j l') : l'.card = l.card + 1 := by
  have hm := h.moves
  have h1 : (ofDiagram l'.diagram).maya.bead (l.pos j) = false := by
    rw [ofDiagram_diagram]; exact hm.h1'
  have h2 : (ofDiagram l'.diagram).maya.bead (l.pos j + 1) = true := by
    rw [ofDiagram_diagram]; exact hm.h2'
  obtain ⟨c, hc, h3⟩ := QOU.Mathlib.corner_of_beads h1 h2
  obtain ⟨h4, h5⟩ := QOU.Mathlib.adds_eraseCorner hc
  have h6 := h4.moves
  rw [h5, h3, ofDiagram_diagram] at h6
  rw [← maya_injective (h6.unique_left hm), card_ofDiagram, Rows.card]
  exact (QOU.Mathlib.card_eraseCorner _ c hc).symm

theorem Chain.card {i : ZMod e} {l l' : Rows} {a : ℕ} (h : Chain i l a l') :
    l'.card = l.card + a := by
  induction h with
  | zero => rfl
  | succ _ h2 ih =>
    obtain ⟨j, h3, -⟩ := h2
    rw [h3.card, ih]; rfl

theorem Chain.restricted_iff (he : e ≠ 1) {i : ZMod e} {l l' : Rows} {a : ℕ}
    (h : Chain i l a l') : Restricted e l ↔ Restricted e l' := by
  induction h with
  | zero => rfl
  | succ _ h2 ih => exact ih.trans (h2.restricted_iff he)

theorem Chain.unique {i : ZMod e} {l l' l'' : Rows} {a : ℕ} (h : Chain i l a l')
    (h' : Chain i l a l'') : l' = l'' := by
  induction h generalizing l'' with
  | zero => cases h'; rfl
  | succ _ h2 ih =>
    cases h' with
    | succ g1 g2 =>
      obtain rfl := ih g1
      exact h2.unique g2

/-- Two maximal strings that end at the same partition are equal. -/
theorem Chain.unique_left (he : e ≠ 1) {i : ZMod e} {l₀ l l' : Rows} {a b : ℕ}
    (h : Chain i l₀ a l') (h0 : ¬ ∃ l, Low l i l₀) (h' : Chain i l b l')
    (h1 : ¬ ∃ l₁, Low l₁ i l) : a = b ∧ l₀ = l := by
  induction h generalizing b with
  | zero =>
    cases h' with
    | zero => exact ⟨rfl, rfl⟩
    | succ g1 g2 => exact absurd ⟨_, g2⟩ h0
  | succ g1 g2 ih =>
    cases h' with
    | zero => exact absurd ⟨_, g2⟩ h1
    | succ g3 g4 =>
      obtain rfl := g2.unique_left he g4
      obtain ⟨rfl, h2⟩ := ih g3
      exact ⟨rfl, h2⟩

theorem card_empty : empty.card = 0 := by
  rw [card, card_eq_zero, eq_empty_iff_forall_notMem]
  intro c hc
  have := mem_diagram.1 ((YoungDiagram.mem_cells _).1 hc)
  exact absurd this (Nat.not_lt_zero _)

theorem eq_empty_of_card {l : Rows} (h : l.card = 0) : l = empty := ext fun j => by
  by_contra h1
  have h2 : (j, 0) ∈ l.diagram := mem_diagram.2 (Nat.pos_of_ne_zero h1)
  rw [← YoungDiagram.mem_cells, card_eq_zero.1 h] at h2
  exact absurd h2 (notMem_empty _)

theorem bead_empty : empty.maya.bead = (Maya.vac 0).bead := by
  have h := QOU.Mathlib.bead_ofDiagram_zero (μ := empty.diagram) card_empty
  rwa [ofDiagram_diagram] at h

/-- A bead diagram with a content word belongs to a partition. -/
theorem exists_rows_of_words {W : Finset ℤ} (n : ℕ) : ∀ {β : ℤ → Bool} {w : ℕ → ZMod e},
    words W n β w ≠ 0 → ∃ l : Rows, l.maya.bead = β ∧ l.card = n := by
  induction n with
  | zero =>
    intro β w h
    exact ⟨empty, by rw [bead_empty]; exact (Set.mem_of_indicator_ne_zero h).symm, card_empty⟩
  | succ n ih =>
    intro β w h
    obtain ⟨x, -, h1⟩ := exists_ne_zero_of_sum_ne_zero h
    split_ifs at h1 with h2
    · obtain ⟨l, h3, h4⟩ := ih h1
      have h5 : l.maya.bead x = true := by rw [h3, rm, update_of_ne (by omega), update_self]
      have h6 : l.maya.bead (x + 1) = false := by rw [h3, rm, update_self]
      obtain ⟨M, hM⟩ := Maya.exists_moves h5 h6
      obtain ⟨j, l', -, h7, rfl⟩ := exists_adds hM
      refine ⟨l', funext fun y => ?_, by rw [h7.card, h4]⟩
      by_cases h8 : y = x + 1
      · rw [h8, hM.h2', h2.2.2]
      · by_cases h9 : y = x
        · rw [h9, hM.h1', h2.2.1]
        · rw [← hM.other y h9 h8, h3, rm, update_of_ne h8, update_of_ne h9]
    · exact absurd rfl h1

end Rows

end MisraMiwa
