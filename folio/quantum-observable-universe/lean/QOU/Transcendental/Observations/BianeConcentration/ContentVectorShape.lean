/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.Observations.BianeConcentration.GelfandZetlinTrace
import HeckeTemperleyLieb.SeminormalBlockEquality

/-!
# The content vector determines the standard tableau, shape included

The contents of the cells labelled `1, …, n` in a standard tableau determine first the number of
cells on each diagonal, hence the shape, and then the tableau.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.GelfandZetlinTrace

open Finset QOU.Mathlib
open QOU.BraidKnot.JucysMurphy (cellContent)
open QOU.SchurWeyl.TableauCells

/-- A diagram is determined by the number of its cells on each diagonal. -/
theorem le_of_card_diagonal {μ ν : YoungDiagram}
    (h : ∀ c : ℤ, (μ.cells.filter fun x => cellContent x = c).card =
      (ν.cells.filter fun x => cellContent x = c).card) : μ ≤ ν := by
  intro x hx
  by_contra hn
  have hss : (ν.cells.filter fun y => cellContent y = cellContent x) ⊂
      μ.cells.filter fun y => cellContent y = cellContent x := by
    refine Finset.ssubset_iff_subset_ne.2 ⟨fun y hy => ?_, fun he => ?_⟩
    · obtain ⟨hy, hc⟩ := mem_filter.1 hy
      refine mem_filter.2 ⟨?_, hc⟩
      simp only [JucysMurphy.cellContent] at hc
      rcases le_total x.1 y.1 with h1 | h1
      · exact absurd (ν.isLowerSet (show x ≤ y from ⟨h1, by omega⟩) hy) hn
      · exact μ.isLowerSet (show y ≤ x from ⟨h1, by omega⟩) hx
    · have : x ∈ μ.cells.filter fun y => cellContent y = cellContent x := mem_filter.2 ⟨hx, rfl⟩
      rw [← he] at this
      exact hn (mem_filter.1 this).1
  exact (card_lt_card hss).ne (h _).symm

theorem card_diagonal {μ : YoungDiagram} (T : SYT μ) (c : ℤ) :
    (μ.cells.filter fun x => cellContent x = c).card =
      ((range μ.cells.card).filter fun l => contentVec T l = c).card := by
  refine card_nbij' (fun x => T.entry x.1 x.2 - 1) (fun l => cellOf T (l + 1)) ?_ ?_ ?_ ?_
  · intro x hx
    obtain ⟨hx, hc⟩ := mem_filter.1 hx
    have h1 := T.mapsTo_cells hx
    simp only [Set.mem_Icc] at h1
    refine mem_filter.2 ⟨mem_range.2 (by dsimp only; omega), ?_⟩
    rw [contentVec, Nat.sub_add_cancel h1.1, cellOf_unique T hx rfl, hc]
  · intro l hl
    obtain ⟨hl, hc⟩ := mem_filter.1 hl
    have := mem_range.1 hl
    exact mem_filter.2 ⟨cellOf_mem T ⟨by omega, by omega⟩, hc⟩
  · intro x hx
    obtain ⟨hx, hc⟩ := mem_filter.1 hx
    have h1 := T.mapsTo_cells hx
    simp only [Set.mem_Icc] at h1
    dsimp only
    rw [Nat.sub_add_cancel h1.1, cellOf_unique T hx rfl]
  · intro l hl
    have := mem_range.1 (mem_filter.1 hl).1
    dsimp only
    rw [entry_cellOf T ⟨by omega, by omega⟩, Nat.add_sub_cancel]

/-- **The content vector determines shape and tableau.** -/
theorem eq_of_contentVec_eq {μ ν : YoungDiagram} (hc : μ.cells.card = ν.cells.card)
    (T : SYT μ) (S : SYT ν) (h : ∀ l < μ.cells.card, contentVec T l = contentVec S l) :
    ∃ e : μ = ν, e ▸ T = S := by
  have hd : ∀ c : ℤ, (μ.cells.filter fun x => cellContent x = c).card =
      (ν.cells.filter fun x => cellContent x = c).card := fun c => by
    rw [card_diagonal T, card_diagonal S, ← hc]
    exact congrArg card (filter_congr fun l hl => by rw [h l (mem_range.1 hl)])
  obtain rfl : μ = ν := le_antisymm (le_of_card_diagonal hd) (le_of_card_diagonal fun c => (hd c).symm)
  refine ⟨rfl, QOU.SchurWeyl.syt_eq_of_cellContent_eq T S fun l h1 h2 => ?_⟩
  have h3 := h (l - 1) (by omega)
  rw [contentVec, contentVec, Nat.sub_add_cancel h1] at h3
  exact h3

/-- Adding a cell with the largest label does not change the contents of the others. -/
theorem contentVec_insertMax {μ : YoungDiagram} (c : ℕ × ℕ) (hc : IsCornerCell μ c)
    (S : SYT (eraseCorner μ c hc)) {l : ℕ} (hl : l < (eraseCorner μ c hc).cells.card) :
    contentVec (QOU.Mathlib.insertMax c hc S) l = contentVec S l := by
  rw [contentVec, cellOf_insertMax c hc S ⟨by omega, by omega⟩]; rfl

theorem contentVec_insertMax_top {μ : YoungDiagram} (c : ℕ × ℕ) (hc : IsCornerCell μ c)
    (S : SYT (eraseCorner μ c hc)) {l : ℕ} (hl : l + 1 = μ.cells.card) :
    contentVec (QOU.Mathlib.insertMax c hc S) l = cellContent c := by
  rw [contentVec, hl, QOU.SchurWeyl.SeminormalRep.cellOf_insertMax_top]

end QOU.BraidKnot.GelfandZetlinTrace
