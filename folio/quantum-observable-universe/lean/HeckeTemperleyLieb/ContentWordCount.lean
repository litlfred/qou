import HeckeTemperleyLieb.SYTBranchingBijection
import HeckeTemperleyLieb.SYTMaxCorner
import HeckeTemperleyLieb.SytRowSuperstandard
import MathlibExt.MisraMiwa.ContentWords
import MathlibExt.MisraMiwa.Diagram

/-!
# Standard tableaux are counted by their content words

Fix `e`. The content word of a standard tableau `s` with `n` boxes is the function that sends `l` to
the residue modulo `e` of column minus row of the box with the entry `l + 1`. The number of the
standard tableaux of shape `μ` with a given content word is `words W n β w`, where `β` is the bead
diagram of `μ` (`card_hasWord`): removing the box with the largest entry moves one bead a step to
the left.
-/

set_option autoImplicit false

namespace QOU.Mathlib

open YoungDiagram MisraMiwa MisraMiwa.Rows

variable {μ : YoungDiagram} {e : ℕ}

/-- `w` is the content word of `s`. -/
def HasWord (s : StandardYoungTableau μ) (w : ℕ → ZMod e) : Prop :=
  ∀ c ∈ μ, ((c.2 - c.1 : ℤ) : ZMod e) = w (s.entry c.1 c.2 - 1)

/-- Two corners with the same content are equal. -/
theorem corner_unique {c c' : ℕ × ℕ} (hc : IsCornerCell μ c) (hc' : IsCornerCell μ c')
    (h : (c.2 : ℤ) - c.1 = c'.2 - c'.1) : c = c' := by
  have key : ∀ {c c' : ℕ × ℕ}, IsCornerCell μ c → IsCornerCell μ c' →
      (c.2 : ℤ) - c.1 = c'.2 - c'.1 → ¬ c.1 < c'.1 := fun hc hc' h hlt =>
    hc.2.2 (μ.up_left_mem hlt.le (by omega) hc'.1)
  have h1 := key hc hc' h
  have h2 := key hc' hc h.symm
  exact Prod.ext (by omega) (by omega)

/-- Removing a corner removes a node. -/
theorem adds_eraseCorner {c : ℕ × ℕ} (hc : IsCornerCell μ c) :
    Adds (ofDiagram (eraseCorner μ c hc)) c.1 (ofDiagram μ) ∧
      (ofDiagram (eraseCorner μ c hc)).pos c.1 = c.2 - c.1 := by
  have h1 : μ.rowLen c.1 = c.2 + 1 := by
    have h2 := mem_iff_lt_rowLen.1 (show (c.1, c.2) ∈ μ from hc.1)
    have h3 : ¬ c.2 + 1 < μ.rowLen c.1 := fun h => hc.2.2 (mem_iff_lt_rowLen.2 h)
    omega
  have h0 : ∀ i j, j < (eraseCorner μ c hc).rowLen i ↔ j < μ.rowLen i ∧ (i, j) ≠ c := fun i j => by
    rw [← mem_iff_lt_rowLen, mem_eraseCorner, mem_iff_lt_rowLen]
  have h2 : (eraseCorner μ c hc).rowLen c.1 = c.2 := by
    refine le_antisymm ?_ ?_ <;> by_contra h <;> rw [not_le] at h
    · exact ((h0 _ _).1 h).2 rfl
    · exact lt_irrefl _ ((h0 c.1 _).2 ⟨by omega, fun h3 => by
        have := (Prod.ext_iff.1 h3).2; dsimp only at this; omega⟩)
  refine ⟨⟨?_, fun k hk => ?_⟩, ?_⟩
  · show μ.rowLen c.1 = (eraseCorner μ c hc).rowLen c.1 + 1
    rw [h1, h2]
  · show μ.rowLen k = (eraseCorner μ c hc).rowLen k
    have h3 : ∀ j, j < (eraseCorner μ c hc).rowLen k ↔ j < μ.rowLen k := fun j => by
      rw [h0]; exact ⟨fun h => h.1, fun h => ⟨h, fun h4 => hk (Prod.ext_iff.1 h4).1⟩⟩
    refine le_antisymm ?_ ?_ <;> by_contra h <;> rw [not_le] at h
    · exact lt_irrefl _ ((h3 _).2 h)
    · exact lt_irrefl _ ((h3 _).1 h)
  · show (((eraseCorner μ c hc).rowLen c.1 : ℕ) : ℤ) - c.1 = _
    rw [h2]

theorem beads_of_corner {c : ℕ × ℕ} (hc : IsCornerCell μ c) :
    (ofDiagram μ).maya.bead (c.2 - c.1) = false ∧
      (ofDiagram μ).maya.bead (c.2 - c.1 + 1) = true ∧
      rm (ofDiagram μ).maya.bead (c.2 - c.1) = (ofDiagram (eraseCorner μ c hc)).maya.bead := by
  obtain ⟨h1, h2⟩ := adds_eraseCorner hc
  have h := h1.moves
  rw [h2] at h
  refine ⟨h.h1', h.h2', funext fun x => ?_⟩
  by_cases h4 : x = (c.2 - c.1 + 1 : ℤ)
  · subst h4; rw [h.h2, rm, Function.update_self]
  · by_cases h5 : x = (c.2 - c.1 : ℤ)
    · subst h5; rw [h.h1, rm, Function.update_of_ne h4, Function.update_self]
    · rw [rm, Function.update_of_ne h4, Function.update_of_ne h5, h.other x h5 h4]

theorem corner_of_beads {x : ℤ} (h1 : (ofDiagram μ).maya.bead x = false)
    (h2 : (ofDiagram μ).maya.bead (x + 1) = true) :
    ∃ c, IsCornerCell μ c ∧ (c.2 : ℤ) - c.1 = x := by
  obtain ⟨M, hM⟩ := Maya.exists_moves' h1 h2
  obtain ⟨j, l, h3, h4, -⟩ := exists_adds' hM
  have h5 : μ.rowLen j = l.len j + 1 := h4.1
  refine ⟨(j, l.len j), ⟨?_, ?_, ?_⟩, h3⟩
  · exact mem_iff_lt_rowLen.2 (by omega)
  · intro h
    have h6 := mem_iff_lt_rowLen.1 h
    have h7 : μ.rowLen (j + 1) = l.len (j + 1) := h4.2 (j + 1) (by omega)
    have h8 : l.len (j + 1) ≤ l.len j := l.anti (Nat.le_succ j)
    dsimp only at h6
    omega
  · intro h
    have := mem_iff_lt_rowLen.1 h
    dsimp only at this
    omega

theorem hasWord_insertMax {c : ℕ × ℕ} (hc : IsCornerCell μ c)
    (S : StandardYoungTableau (eraseCorner μ c hc)) (w : ℕ → ZMod e) :
    HasWord (insertMax c hc S) w ↔
      HasWord S w ∧ ((c.2 - c.1 : ℤ) : ZMod e) = w (μ.cells.card - 1) := by
  have h1 : ∀ d : ℕ × ℕ, d ≠ c → (insertMax c hc S).entry d.1 d.2 = S.entry d.1 d.2 :=
      fun d hd => by
    show (if (d.1, d.2) = c then μ.cells.card else S.entry d.1 d.2) = _
    exact if_neg hd
  constructor
  · refine fun h => ⟨fun d hd => ?_, ?_⟩
    · obtain ⟨h2, h3⟩ := (mem_eraseCorner μ c hc d).1 hd
      rw [h d h2, h1 d h3]
    · rw [h c hc.1, entry_insertMax_corner]
  · rintro ⟨h2, h3⟩ d hd
    by_cases h4 : d = c
    · subst h4; rw [entry_insertMax_corner, h3]
    · rw [h1 d h4]; exact h2 d ((mem_eraseCorner μ c hc d).2 ⟨hd, h4⟩)

/-- The tableaux whose largest entry is in the corner `c`. -/
theorem card_fiber {c : ℕ × ℕ} (hc : IsCornerCell μ c) (w : ℕ → ZMod e)
    (hw : ((c.2 - c.1 : ℤ) : ZMod e) = w (μ.cells.card - 1)) :
    Nat.card {s : StandardYoungTableau μ // HasWord s w ∧
        ∃ d ∈ μ, s.entry d.1 d.2 = μ.cells.card ∧ (d.2 : ℤ) - d.1 = c.2 - c.1}
      = Nat.card {s : StandardYoungTableau (eraseCorner μ c hc) // HasWord s w} := by
  symm
  refine Nat.card_congr (Equiv.ofBijective (fun s => ⟨insertMax c hc s.1,
    (hasWord_insertMax hc s.1 w).2 ⟨s.2, hw⟩, c, hc.1, entry_insertMax_corner c hc s.1, rfl⟩)
    ⟨fun s t h => ?_, ?_⟩)
  · have h1 : insertMax c hc s.1 = insertMax c hc t.1 := congrArg Subtype.val h
    refine Subtype.ext (syt_ext fun i j => ?_)
    have h2 := eraseMax_insertMax c hc s.1
    have h3 := eraseMax_insertMax c hc t.1
    rw [← h2, ← h3]
    show (if _ then (insertMax c hc s.1).entry i j else 0) = if _ then _ else 0
    rw [h1]
  · rintro ⟨s, h1, d, hd, h2, h3⟩
    obtain rfl := corner_unique (isCornerCell_of_entry_eq_card s d hd h2) hc h3
    refine ⟨⟨eraseMax s d hc h2, ?_⟩, Subtype.ext (insertMax_eraseMax s d hc h2)⟩
    have := (hasWord_insertMax hc (eraseMax s d hc h2) w).1
    rw [insertMax_eraseMax] at this
    exact (this h1).1

/-- The content of a box is smaller than the number of boxes. -/
theorem natAbs_content_lt {c : ℕ × ℕ} (hc : c ∈ μ) :
    ((c.2 : ℤ) - c.1).natAbs < μ.cells.card := by
  have h1 : (Finset.range (c.1 + 1) ×ˢ {0} ∪ {0} ×ˢ Finset.range (c.2 + 1)) ⊆ μ.cells := by
    intro d hd
    simp only [Finset.mem_union, Finset.mem_product, Finset.mem_range, Finset.mem_singleton] at hd
    exact (mem_cells _).2 (μ.up_left_mem (show d.1 ≤ c.1 by omega) (show d.2 ≤ c.2 by omega) hc)
  have h2 : c.1 + 1 ≤ μ.cells.card := by
    refine le_trans ?_ (Finset.card_le_card (Finset.subset_union_left.trans h1))
    simp
  have h3 : c.2 + 1 ≤ μ.cells.card := by
    refine le_trans ?_ (Finset.card_le_card (Finset.subset_union_right.trans h1))
    simp
  omega

theorem bead_ofDiagram_zero (h : μ.cells.card = 0) :
    (ofDiagram μ).maya.bead = (Maya.vac 0).bead := funext fun x => by
  have h0 : ∀ j, (ofDiagram μ).pos j = -j := fun j => by
    have : μ.rowLen j = 0 := by
      by_contra h1
      have h2 : (j, 0) ∈ μ := mem_iff_lt_rowLen.2 (Nat.pos_of_ne_zero h1)
      rw [← mem_cells, Finset.card_eq_zero.1 h] at h2
      exact absurd h2 (Finset.notMem_empty _)
    show ((μ.rowLen j : ℕ) : ℤ) - j = -j
    rw [this]; simp
  rw [Bool.eq_iff_iff, Rows.bead_iff]
  show _ ↔ decide (x ≤ 0) = true
  rw [decide_eq_true_iff]
  exact ⟨fun ⟨j, hj⟩ => by rw [h0] at hj; omega, fun hx => ⟨x.natAbs, by rw [h0]; omega⟩⟩

/-- **The number of standard tableaux with a given content word.** -/
theorem card_hasWord (W : Finset ℤ) (n : ℕ) : ∀ μ : YoungDiagram, μ.cells.card = n →
    (∀ x : ℤ, x.natAbs < n → x ∈ W) → ∀ w : ℕ → ZMod e,
    words W n (ofDiagram μ).maya.bead w
      = Nat.card {s : StandardYoungTableau μ // HasWord s w} := by
  induction n with
  | zero =>
    intro μ h _ w
    have h1 : ∀ c, c ∉ μ := fun c hc => by
      rw [← mem_cells, Finset.card_eq_zero.1 h] at hc
      exact absurd hc (Finset.notMem_empty _)
    have h2 : Subsingleton {s : StandardYoungTableau μ // HasWord s w} := ⟨fun s t =>
      Subtype.ext (syt_ext fun i j => by
        rw [show s.1.entry i j = 0 from s.1.toSsyt.zeros (h1 _),
          show t.1.entry i j = 0 from t.1.toSsyt.zeros (h1 _)])⟩
    obtain ⟨s⟩ : Nonempty (StandardYoungTableau μ) := inferInstance
    have h3 : Nonempty {s : StandardYoungTableau μ // HasWord s w} :=
      ⟨s, fun c hc => absurd hc (h1 c)⟩
    rw [Nat.card_eq_one_iff_unique.2 ⟨h2, h3⟩, words, bead_ofDiagram_zero h,
      Set.indicator_of_mem (Set.mem_singleton _)]
    rfl
  | succ n ih =>
    intro μ h hW w
    have hcW : ∀ c ∈ μ, (c.2 - c.1 : ℤ) ∈ W := fun c hc => hW _ (h ▸ natAbs_content_lt hc)
    have e1 : Nat.card {s : StandardYoungTableau μ // HasWord s w}
        = Nat.card (Σ x : W, {s : StandardYoungTableau μ // HasWord s w ∧
            ∃ d ∈ μ, s.entry d.1 d.2 = μ.cells.card ∧ (d.2 : ℤ) - d.1 = x}) := by
      symm
      refine Nat.card_congr (Equiv.ofBijective (fun s => ⟨s.2.1, s.2.2.1⟩) ⟨?_, ?_⟩)
      · rintro ⟨x, s, h1, d, hd, h2, h3⟩ ⟨x', s', h1', d', hd', h2', h3'⟩ h4
        obtain rfl : s = s' := congrArg Subtype.val h4
        have h5 : d = d' := s.injOn_cells (StandardYoungTableau.mem_coe_cells hd)
          (StandardYoungTableau.mem_coe_cells hd') (h2.trans h2'.symm)
        subst h5
        obtain rfl : x = x' := Subtype.ext (h3.symm.trans h3')
        rfl
      · rintro ⟨s, h1⟩
        obtain ⟨d, hd, -, h2⟩ := exists_corner_entry_eq_card s (by omega)
        exact ⟨⟨⟨_, hcW d hd⟩, s, h1, d, hd, h2, rfl⟩, rfl⟩
    rw [e1, Nat.card_sigma, words, ← Finset.sum_coe_sort W, Nat.cast_sum]
    refine Finset.sum_congr rfl fun x _ => ?_
    split_ifs with hx
    · obtain ⟨c, hc, hcx⟩ := corner_of_beads hx.2.1 hx.2.2
      obtain ⟨-, -, h3⟩ := beads_of_corner hc
      have h4 := card_eraseCorner μ c hc
      rw [← hcx, h3, ih _ (by omega) (fun y hy => hW y (by omega)) w,
        card_fiber hc w (by rw [h, hcx]; exact hx.1)]
    · symm
      rw [Nat.cast_eq_zero, Nat.card_eq_zero]
      refine .inl ⟨?_⟩
      rintro ⟨s, h1, d, hd, h2, h3⟩
      obtain ⟨h4, h5, -⟩ := beads_of_corner (isCornerCell_of_entry_eq_card s d hd h2)
      rw [h3] at h4 h5
      refine hx ⟨?_, h4, h5⟩
      rw [← h3, h1 d hd, h2, h]; rfl

end QOU.Mathlib
