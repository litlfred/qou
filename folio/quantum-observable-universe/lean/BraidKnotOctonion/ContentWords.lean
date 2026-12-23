import MathlibExt.KLR.Structure
import BraidKnotOctonion.MarkovAssembly
import BraidKnotOctonion.JMProjector
import HeckeTemperleyLieb.YoungDiagramAddCell

/-!
# Admissible words are the content words of standard tableaux

The *content word* of a standard tableau `T` lists the contents of the cells labelled `1, 2, …`.

* `admissible_word`: every content word is admissible, in the sense of `MathlibExt.KLR.Admissible`:
  its letters are successive moves of particles on `ℤ`.
* `exists_word_eq`: every admissible word is the content word of a standard tableau.
* `shape_eq_of_perm`, `word_injective`: the letters determine the shape, and the word the tableau.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.ContentWords

open QOU.Mathlib TableauCells SeminormalRep JMProjector MathlibExt.KLR

variable {μ : YoungDiagram}

/-- The contents of the cells labelled `1, 2, …`. -/
noncomputable def word (T : StandardYoungTableau μ) : List ℤ :=
  (List.range μ.cells.card).map (contentVec T)

theorem length_word (T : StandardYoungTableau μ) : (word T).length = μ.cells.card := by
  simp [word]

/-- The number of cells of content `z`. -/
noncomputable def diagLen (μ : YoungDiagram) (z : ℤ) : ℕ := (diagOf μ z).card

theorem mem_iff (μ : YoungDiagram) (i j : ℕ) :
    (i, j) ∈ μ ↔ min i j < diagLen μ ((j : ℤ) - i) := mem_iff_diagIndex_lt μ i j

/-- A cell can be added on the diagonal `x` exactly when the letter `x` can follow a word with the
contents of the diagram. -/
theorem canAdd_of_addable {u : List ℤ} (hu : Admissible u) (hc : ∀ z, u.count z = diagLen μ z)
    {c : ℕ × ℕ} (h : IsAddableCell μ c) : CanAdd u ((c.2 : ℤ) - c.1) := by
  obtain ⟨i, j⟩ := c
  obtain ⟨h1, h2, h3⟩ := h
  have hcf := fun z => admFrom_count ((admissible_iff u).1 hu) z
  simp only [hc, ← config_eq] at hcf
  have a := hcf ((j : ℤ) - i)
  have b := hcf ((j : ℤ) - i - 1)
  rw [mem_iff] at h1
  simp only at h2 h3 ⊢
  rw [mem_iff] at h2 h3
  have h4 : i = 0 ∨ j = 0 ∨ min i j - 1 < diagLen μ ((j : ℤ) - i) := by
    rcases h2 with h2 | h2
    · exact .inl h2
    · by_cases hj : j = 0
      · exact .inr (.inl hj)
      · by_cases hi : i = 0
        · exact .inl hi
        · refine .inr (.inr ?_)
          have := μ.up_left_mem (i1 := i - 1) (j1 := j - 1) le_rfl (Nat.sub_le j 1)
            ((mem_iff μ _ _).2 h2)
          rw [mem_iff] at this
          rw [show ((j - 1 : ℕ) : ℤ) - (i - 1 : ℕ) = j - i by omega] at this
          omega
  rw [sub_add_cancel] at b
  unfold CanAdd
  generalize hD : diagLen μ ((j : ℤ) - i) = D at *
  have h2' : i = 0 ∨ min (i - 1) j < diagLen μ ((j : ℤ) - i + 1) := by
    by_cases hi : i = 0
    · exact .inl hi
    · refine .inr ?_
      have h := h2.resolve_left hi
      rwa [show (j : ℤ) - (i - 1 : ℕ) = j - i + 1 by omega] at h
  have h3' : j = 0 ∨ min i (j - 1) < diagLen μ ((j : ℤ) - i - 1) := by
    by_cases hj : j = 0
    · exact .inl hj
    · refine .inr ?_
      have h := h3.resolve_left hj
      rwa [show ((j - 1 : ℕ) : ℤ) - i = j - i - 1 by omega] at h
  revert a b
  by_cases s1 : (j : ℤ) - i < 0 <;> by_cases s2 : (j : ℤ) - i - 1 < 0 <;>
    cases config u ((j : ℤ) - i) <;> cases config u ((j : ℤ) - i - 1) <;>
    simp [s1, s2] <;> omega

theorem exists_addable {u : List ℤ} (hu : Admissible u) (hc : ∀ z, u.count z = diagLen μ z)
    {x : ℤ} (h : CanAdd u x) : ∃ c : ℕ × ℕ, (c.2 : ℤ) - c.1 = x ∧ IsAddableCell μ c := by
  have hcf := fun z => admFrom_count ((admissible_iff u).1 hu) z
  simp only [hc, ← config_eq] at hcf
  have a := hcf x
  have b := hcf (x - 1)
  rw [h.2] at a
  rw [h.1, sub_add_cancel] at b
  simp only [Bool.toNat_false, Bool.toNat_true] at a b
  have a' : (diagLen μ (x + 1) : ℤ) = diagLen μ x + if x < 0 then 1 else 0 := by
    split_ifs with s <;> simp [s] at a <;> omega
  have b' : (diagLen μ (x - 1) : ℤ) = diagLen μ x + if x ≤ 0 then 0 else 1 := by
    split_ifs with s
    · have : x - 1 < 0 := by omega
      simp [this] at b; omega
    · have : ¬ x - 1 < 0 := by omega
      simp [this] at b; omega
  refine ⟨(diagLen μ x + (-x).toNat, diagLen μ x + x.toNat), by simp only; omega, ?_, ?_, ?_⟩
  · rw [mem_iff, show ((diagLen μ x + x.toNat : ℕ) : ℤ) - (diagLen μ x + (-x).toNat : ℕ) = x by
      omega]
    omega
  · by_cases h0 : diagLen μ x + (-x).toNat = 0
    · exact .inl h0
    · refine .inr ?_
      simp only
      rw [mem_iff, show ((diagLen μ x + x.toNat : ℕ) : ℤ)
        - (diagLen μ x + (-x).toNat - 1 : ℕ) = x + 1 by omega]
      split_ifs at a' <;> omega
  · by_cases h0 : diagLen μ x + x.toNat = 0
    · exact .inl h0
    · refine .inr ?_
      simp only
      rw [mem_iff, show ((diagLen μ x + x.toNat - 1 : ℕ) : ℤ)
        - (diagLen μ x + (-x).toNat : ℕ) = x - 1 by omega]
      split_ifs at b' <;> omega

theorem card_eraseCorner_add_one (c : ℕ × ℕ) (hc : IsCornerCell μ c) :
    (eraseCorner μ c hc).cells.card + 1 = μ.cells.card := by
  have h1 := card_eraseCorner μ c hc
  have h2 : 0 < μ.cells.card := Finset.card_pos.2 ⟨c, hc.1⟩
  omega

/-- Adding a cell with the largest label adds its content to the word. -/
theorem word_insertMax (c : ℕ × ℕ) (hc : IsCornerCell μ c)
    (S : StandardYoungTableau (eraseCorner μ c hc)) :
    word (insertMax c hc S) = word S ++ [cellContent c] := by
  have hcard := card_eraseCorner_add_one c hc
  rw [word, ← hcard, List.range_succ, List.map_append, List.map_singleton, word]
  congr 1
  · refine List.map_congr_left fun l hl => ?_
    rw [List.mem_range] at hl
    rw [contentVec, contentVec, cellOf_insertMax c hc S ⟨by omega, by omega⟩]
  · rw [contentVec, hcard, cellOf_insertMax_top]

theorem diagLen_eraseCorner (c : ℕ × ℕ) (hc : IsCornerCell μ c) (z : ℤ) :
    diagLen μ z = diagLen (eraseCorner μ c hc) z + if cellContent c = z then 1 else 0 := by
  have h : ∀ x, x ∈ diagOf (eraseCorner μ c hc) z ↔ x ∈ (diagOf μ z).erase c := fun x => by
    rw [Finset.mem_erase, mem_diagOf, mem_diagOf, YoungDiagram.mem_cells, YoungDiagram.mem_cells,
      mem_eraseCorner]
    tauto
  rw [diagLen, diagLen, Finset.ext h]
  split_ifs with hz
  · exact (Finset.card_erase_add_one (mem_diagOf.2 ⟨(YoungDiagram.mem_cells _).2 hc.1, hz⟩)).symm
  · rw [Finset.erase_eq_of_notMem fun h => hz (mem_diagOf.1 h).2, add_zero]

/-- **Content words are admissible**, and count the cells on each diagonal. -/
theorem admissible_word_aux (n : ℕ) : ∀ (μ : YoungDiagram) (T : StandardYoungTableau μ),
    μ.cells.card = n → Admissible (word T) ∧ ∀ z, (word T).count z = diagLen μ z := by
  induction n with
  | zero =>
    intro μ T h
    have h0 : word T = [] := List.length_eq_zero_iff.1 (by rw [length_word, h])
    rw [h0]
    refine ⟨fun u x v hu => by simp at hu, fun z => ?_⟩
    have h1 : diagLen μ z ≤ μ.cells.card :=
      Finset.card_le_card fun x hx => (mem_diagOf.1 hx).1
    rw [List.count_nil]; omega
  | succ n ih =>
    intro μ T h
    have hc := isCornerCell_cellOf_card T (by omega)
    obtain ⟨S, hS⟩ := exists_insertMax_of_cellOf_top _ hc T rfl
    generalize cellOf T μ.cells.card = c at hc S hS
    subst hS
    obtain ⟨h1, h2⟩ := ih _ S (by have := card_eraseCorner_add_one c hc; omega)
    rw [word_insertMax]
    constructor
    · rw [admissible_iff, admFrom_append, ← config_eq]
      exact ⟨(admissible_iff _).1 h1,
        canAdd_of_addable h1 h2 (isAddableCell_eraseCorner c hc), trivial⟩
    · intro z
      rw [List.count_append, h2, diagLen_eraseCorner c hc, List.count_singleton]
      simp

theorem admissible_word (T : StandardYoungTableau μ) : Admissible (word T) :=
  (admissible_word_aux _ μ T rfl).1

theorem count_word (T : StandardYoungTableau μ) (z : ℤ) : (word T).count z = diagLen μ z :=
  (admissible_word_aux _ μ T rfl).2 z

/-- **Every admissible word is a content word.** -/
theorem exists_word_eq {i : List ℤ} (hi : Admissible i) :
    ∃ (μ : YoungDiagram) (T : StandardYoungTableau μ), word T = i := by
  induction i using List.reverseRecOn with
  | nil =>
    exact ⟨⊥, ⟨SemistandardYoungTableau.highestWeight ⊥, by simp⟩, by simp [word]⟩
  | append_singleton u x ih =>
    obtain ⟨ν, S, hS⟩ := ih hi.of_append
    obtain ⟨c, hcx, hc⟩ := exists_addable hi.of_append (fun z => hS ▸ count_word S z)
      (hi u x [] rfl)
    have he : eraseCorner (addCell ν c hc) c (isCornerCell_addCell c hc) = ν :=
      eraseCorner_addCell c hc
    obtain ⟨S', hS'⟩ : ∃ S' : StandardYoungTableau (eraseCorner (addCell ν c hc) c
        (isCornerCell_addCell c hc)), word S' = u := by
      rw [he]; exact ⟨S, hS⟩
    refine ⟨addCell ν c hc, insertMax c (isCornerCell_addCell c hc) S', ?_⟩
    rw [word_insertMax, hS', ← hcx]; rfl

/-- Words with the same letters come from the same diagram. -/
theorem shape_eq_of_perm {ν : YoungDiagram} (T : StandardYoungTableau μ)
    (S : StandardYoungTableau ν) (h : (word T).Perm (word S)) : μ = ν :=
  youngDiagram_eq_of_contentCount_eq fun z => by
    have := h.count_eq z
    rwa [count_word, count_word] at this

theorem perm_word (S T : StandardYoungTableau μ) : (word S).Perm (word T) :=
  List.perm_iff_count.2 fun z => by rw [count_word, count_word]

theorem word_injective : Function.Injective (word (μ := μ)) := by
  intro S T h
  refine syt_eq_of_cellContent_eq S T fun k hk1 hkn => ?_
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  exact List.map_inj_left.1 h j (List.mem_range.2 (by omega))

end QOU.SchurWeyl.ContentWords
