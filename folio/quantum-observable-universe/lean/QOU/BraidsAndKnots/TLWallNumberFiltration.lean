import HeckeTemperleyLieb.RTL.Diagrams

/-!
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

# The wall-number filtration of `TL₅` along the split `{1,2} | {3,4,5}`

Bean qou-fst5 (filtration story, probe T9 of `computations/probes/filtration_story/`).
Cut the five strands of a Temperley–Lieb diagram into the left block `{1,2}` and the right
block `{3,4,5}`, on the top and on the bottom alike. The **wall number** of a diagram is the
number of its arcs with one end in each block.

Results, all for the 42 diagrams of `TL₅` (the `RTL` diagram model, kernel-checked by
`decide +kernel`, no extra axioms):

* `card_diagrams`: there are 42 diagrams (Catalan `C₅`).
* `wall_counts`: the wall numbers are `0, 2, 4` only, on `10, 27, 5` diagrams; so the wall
  number is always even.
* `comp_defined`: stacking two diagrams always gives a diagram (and some number of loops).
* `wall_subadditive`: the wall number of a stacked diagram is at most the sum of the wall numbers
  of the two factors. Since a product of diagrams is a power of the loop value times a diagram,
  the spans `F_k = span {wall ≤ k}` form an algebra filtration `F_j · F_k ⊆ F_{j+k}` of `TL₅`.
* `level_zero_closed`, `level_zero_count`: level `0` is closed under stacking and has
  `10 = 2 · 5 = C₂ · C₃` diagrams, the size of `TL₂ × TL₃`.

The overlap (`6j`) coefficients between this filtration and the cellular basis are not here.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.TLWallNumberFiltration

open RTL

/-- Number of arcs of `d` with one end at a point of index `< a` and the other at index `≥ a`
(indices on each side counted from the left). -/
def wallOf {n m : ℕ} (a : ℕ) (d : TLDiagram n m) : ℕ :=
  (d.arcs.filter fun e => decide (e.2.1 < a) != decide (e.2.2 < a)).length

/-- The diagrams of `TL₅`. -/
def diags : List (TLDiagram 5 5) := elemsList 5 5

/-- The wall number for the split `{1,2} | {3,4,5}`. -/
def wall (d : TLDiagram 5 5) : ℕ := wallOf 2 d

theorem diags_complete (d : TLDiagram 5 5) : d ∈ diags := mem_elemsList 5 5 d

set_option maxRecDepth 100000 in
theorem card_diagrams : diags.length = 42 := by decide +kernel

set_option maxRecDepth 100000 in
/-- Number of diagrams at wall numbers `0, 1, …, 5`. -/
theorem wall_counts :
    (List.range 6).map (fun k => (diags.filter fun d => wall d == k).length) =
      [10, 0, 27, 0, 5, 0] := by decide +kernel

set_option maxRecDepth 100000 in
theorem wall_even_check : diags.all (fun d => wall d % 2 == 0) = true := by decide +kernel

/-- **The wall number is even.** -/
theorem wall_even (d : TLDiagram 5 5) : wall d % 2 = 0 := by
  have h := List.all_eq_true.mp wall_even_check d (diags_complete d)
  simpa using h

/-- Checker for the stacking statements over all pairs. -/
def stackCheck (P : TLDiagram 5 5 → TLDiagram 5 5 → TLDiagram 5 5 → Bool) : Bool :=
  diags.all fun a => diags.all fun b =>
    match a.comp b with
    | some (c, _) => P a b c
    | none => false

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem subadditive_check :
    stackCheck (fun a b c => decide (wall c ≤ wall a + wall b)) = true := by decide +kernel

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem level_zero_check :
    stackCheck (fun a b c => !(wall a == 0 && wall b == 0) || wall c == 0) = true := by
  decide +kernel

theorem stack_spec {P : TLDiagram 5 5 → TLDiagram 5 5 → TLDiagram 5 5 → Bool}
    (h : stackCheck P = true) (a b : TLDiagram 5 5) :
    ∃ c k, a.comp b = some (c, k) ∧ P a b c = true := by
  have ha := List.all_eq_true.mp h a (diags_complete a)
  have hb := List.all_eq_true.mp ha b (diags_complete b)
  revert hb
  rcases hab : a.comp b with _ | ⟨c, k⟩
  · simp
  · intro hb; exact ⟨c, k, rfl, hb⟩

/-- **Stacking is always defined** (the result is a diagram, with some number of loops). -/
theorem comp_defined (a b : TLDiagram 5 5) : ∃ c k, a.comp b = some (c, k) := by
  obtain ⟨c, k, h, -⟩ := stack_spec subadditive_check a b
  exact ⟨c, k, h⟩

/-- **Sub-additivity:** `wall (a ∘ b) ≤ wall a + wall b`. -/
theorem wall_subadditive (a b c : TLDiagram 5 5) (k : ℕ) (h : a.comp b = some (c, k)) :
    wall c ≤ wall a + wall b := by
  obtain ⟨c', k', h', hP⟩ := stack_spec subadditive_check a b
  rw [h] at h'
  cases h'
  simpa using hP

/-- **Level 0 is closed under stacking.** -/
theorem level_zero_closed (a b c : TLDiagram 5 5) (k : ℕ) (h : a.comp b = some (c, k))
    (ha : wall a = 0) (hb : wall b = 0) : wall c = 0 := by
  obtain ⟨c', k', h', hP⟩ := stack_spec level_zero_check a b
  rw [h] at h'
  cases h'
  simpa [ha, hb] using hP

set_option maxRecDepth 100000 in
/-- **Level 0 has `C₂ · C₃ = 2 · 5 = 10` diagrams**, the size of `TL₂ × TL₃`. -/
theorem level_zero_count :
    (diags.filter fun d => wall d == 0).length = (elemsList 2 2).length * (elemsList 3 3).length ∧
      (elemsList 2 2).length = 2 ∧ (elemsList 3 3).length = 5 := by
  decide +kernel

end QOU.BraidsAndKnots.TLWallNumberFiltration
