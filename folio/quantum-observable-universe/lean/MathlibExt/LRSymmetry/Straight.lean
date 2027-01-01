import MathlibExt.LRSymmetry.Defs

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# LR tableaux of straight shape, and the link to `lrCoeff`

* `LRcount_bot`: a semistandard tableau of straight shape whose reverse reading
  word is a lattice word has every row `i` filled with `i` (the Yamanouchi
  tableau), so `#LR_n(κ, ρ) = [κ = ρ]`. See J. R. Stembridge, *A concise proof of
  the Littlewood–Richardson rule*, Electron. J. Combin. **9** (2002) N5, and
  I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed. (1995), I.9.
* `lrCoeff_eq_LRcount`: `lrCoeff` (entries in `Fin |μ|`) counts the same
  tableaux as `LRcount n` for any `n ≥ |μ|`, since content `μ` forbids entries
  `≥ |μ|`.
-/

namespace LittlewoodRichardson

open Finset

variable {n : ℕ}

private theorem mem_skewCells_bot {k : YoungDiagram} {x : ℕ × ℕ} : x ∈ skewCells k ⊥ ↔ x ∈ k := by
  simp [skewCells]

/-- Row `r` entries of a lattice semistandard tableau of straight shape equal `r`. -/
private theorem straight_row_eq {kappa : YoungDiagram} {T : Filling n kappa ⊥}
    (hT : IsSSYT T) (hL : IsLattice T) (r : ℕ) :
    ∀ c : SkewCell kappa ⊥, c.1.1 = r → (T c : ℕ) = r := by
  induction r using Nat.strong_induction_on with
  | _ r ih =>
  intro c hcr
  -- lower bound
  have hge : r ≤ (T c : ℕ) := by
    rcases Nat.eq_zero_or_pos r with h0 | hpos
    · omega
    · have hmem : (r - 1, c.1.2) ∈ skewCells kappa ⊥ := by
        rw [mem_skewCells_bot]
        have hc := mem_skewCells_bot.mp c.2
        exact kappa.up_left_mem (i2 := c.1.1) (j2 := c.1.2) (by omega) le_rfl hc
      have h1 := ih (r - 1) (by omega) ⟨_, hmem⟩ rfl
      have h2 := hT.2 ⟨_, hmem⟩ c rfl (by simp only; omega)
      rw [Fin.lt_iff_val_lt_val, h1] at h2
      omega
  -- upper bound, by the lattice condition at `c`
  by_contra hne
  have hv : r < (T c : ℕ) := by omega
  set v := (T c : ℕ) with hvdef
  have hi : v - 1 < n := by have := (T c).2; omega
  have hlat := hL c ⟨v - 1, hi⟩
  simp only at hlat
  have hzero : (univ.filter fun d : SkewCell kappa ⊥ =>
      readLE d.1 c.1 ∧ (T d : ℕ) = v - 1) = ∅ := by
    apply filter_false_of_mem
    rintro d _ ⟨hrd, hd⟩
    rcases hrd with hrd | ⟨hrd, hcol⟩
    · have := ih d.1.1 (by omega) d rfl
      omega
    · have := hT.1 c d hrd.symm hcol
      rw [Fin.le_iff_val_le_val] at this
      omega
  rw [hzero, card_empty, Nat.le_zero, card_eq_zero] at hlat
  have : c ∈ (univ.filter fun d : SkewCell kappa ⊥ =>
      readLE d.1 c.1 ∧ (T d : ℕ) = v - 1 + 1) :=
    mem_filter.mpr ⟨mem_univ _, Or.inr ⟨rfl, le_rfl⟩, by omega⟩
  rw [hlat] at this
  exact absurd this (notMem_empty _)

private theorem card_cells_row (kappa : YoungDiagram) (i : ℕ) :
    (univ.filter fun c : SkewCell kappa ⊥ => c.1.1 = i).card = kappa.rowLen i := by
  rw [card_filter_subtype (s := skewCells kappa ⊥) (fun c => c.1 = i), ← card_row]
  congr 1
  ext x
  simp [YoungDiagram.row, mem_skewCells_bot]

private theorem wt_of_row_eq {kappa : YoungDiagram} {T : Filling n kappa ⊥}
    (h : ∀ c : SkewCell kappa ⊥, (T c : ℕ) = c.1.1) : wt T = rowVec n kappa := by
  funext i
  rw [wt, rowVec, ← card_cells_row]
  congr 1
  ext c
  simp [Fin.ext_iff, h c, eq_comm]

private theorem rowLen_eq_zero_of_le {mu : YoungDiagram} {i : ℕ} (h : mu.card ≤ i) :
    mu.rowLen i = 0 := by
  by_contra h'
  exact absurd (lt_card_of_rowLen_pos (Nat.pos_of_ne_zero h')) (by omega)

private theorem eq_of_rowLen_eq {a b : YoungDiagram} (h : ∀ i, a.rowLen i = b.rowLen i) :
    a = b := by
  apply YoungDiagram.ext
  ext ⟨i, j⟩
  rw [YoungDiagram.mem_cells, YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen,
    YoungDiagram.mem_iff_lt_rowLen, h]

/-- The row-index filling of a straight shape with fewer than `n` rows. -/
private def rowFilling (kappa : YoungDiagram) (hk : kappa.card ≤ n) : Filling n kappa ⊥ :=
  fun c => ⟨c.1.1, lt_of_lt_of_le (fst_lt_card (mem_skewCells_bot.mp c.2)) hk⟩

private theorem rowFilling_mem (kappa : YoungDiagram) (hk : kappa.card ≤ n) :
    IsSSYT (rowFilling kappa hk) ∧ IsLattice (rowFilling kappa hk) ∧
      wt (rowFilling kappa hk) = rowVec n kappa := by
  refine ⟨⟨?_, ?_⟩, ?_, wt_of_row_eq (fun c => rfl)⟩
  · intro c d h _
    exact Fin.le_iff_val_le_val.mpr (le_of_eq h)
  · intro c d _ h
    exact Fin.lt_iff_val_lt_val.mpr h
  · intro c i
    simp only [rowFilling]
    by_cases hci : c.1.1 ≤ (i : ℕ)
    · have : (univ.filter fun d : SkewCell kappa ⊥ =>
          readLE d.1 c.1 ∧ d.1.1 = (i : ℕ) + 1) = ∅ := by
        apply filter_false_of_mem
        rintro d _ ⟨hr, hd⟩
        rcases hr with hr | hr <;> omega
      rw [this, card_empty]; exact Nat.zero_le _
    · have hR : (univ.filter fun d : SkewCell kappa ⊥ =>
          readLE d.1 c.1 ∧ d.1.1 = (i : ℕ)) =
          univ.filter fun d : SkewCell kappa ⊥ => d.1.1 = (i : ℕ) := by
        apply filter_congr
        intro d _
        constructor
        · exact fun h => h.2
        · intro h; exact ⟨Or.inl (by omega), h⟩
      have hL : (univ.filter fun d : SkewCell kappa ⊥ =>
          readLE d.1 c.1 ∧ d.1.1 = (i : ℕ) + 1) ⊆
          univ.filter fun d : SkewCell kappa ⊥ => d.1.1 = (i : ℕ) + 1 :=
        monotone_filter_right _ (fun _ _ h => h.2)
      rw [hR]
      refine (card_le_card hL).trans ?_
      rw [card_cells_row, card_cells_row]
      exact kappa.rowLen_anti _ _ (Nat.le_succ _)

/-- The only LR tableau of straight shape `κ` is the one with row `i` filled by
    `i`; so `#LR_n(κ, ρ) = [κ = ρ]` when `ρ` has at most `n` rows. -/
theorem LRcount_bot (kappa rho : YoungDiagram) (hrho : rho.card ≤ n) :
    LRcount n kappa ⊥ rho = if kappa = rho then 1 else 0 := by
  rw [LRcount]
  split_ifs with hk
  · subst hk
    rw [card_eq_one]
    refine ⟨rowFilling kappa hrho, ?_⟩
    ext T
    simp only [mem_filter, mem_univ, true_and, mem_singleton]
    constructor
    · rintro ⟨h1, h2, _⟩
      funext c
      exact Fin.ext (straight_row_eq h1 h2 _ c rfl)
    · rintro rfl
      exact rowFilling_mem kappa hrho
  · rw [card_eq_zero]
    apply filter_false_of_mem
    rintro T _ ⟨h1, h2, h3⟩
    have hrow : ∀ c : SkewCell kappa ⊥, (T c : ℕ) = c.1.1 :=
      fun c => straight_row_eq h1 h2 _ c rfl
    have hw := (wt_of_row_eq hrow).symm.trans h3
    apply hk
    apply eq_of_rowLen_eq
    intro i
    by_cases hi : i < n
    · exact congrFun hw ⟨i, hi⟩
    · rw [rowLen_eq_zero_of_le (mu := rho) (by omega)]
      by_contra hpos
      have hm : (i, 0) ∈ skewCells kappa ⊥ :=
        mem_skewCells_bot.mpr (YoungDiagram.mem_iff_lt_rowLen.mpr (Nat.pos_of_ne_zero hpos))
      have h1 : (T ⟨_, hm⟩ : ℕ) = i := hrow ⟨_, hm⟩
      have := (T ⟨_, hm⟩).2
      omega

private theorem lt_of_wt {nu la mu : YoungDiagram} (T : Filling n nu la)
    (hw : wt T = rowVec n mu) (c : SkewCell nu la) : (T c : ℕ) < mu.card := by
  apply lt_card_of_rowLen_pos
  have : wt T (T c) = mu.rowLen (T c) := congrFun hw (T c)
  rw [← this, wt]
  exact card_pos.mpr ⟨c, by simp⟩

/-- `lrCoeff` counts the same tableaux with entries in any `Fin n` large enough. -/
theorem lrCoeff_eq_LRcount {la mu nu : YoungDiagram} (hle : la ≤ nu) (hmu : mu.card ≤ n) :
    lrCoeff la mu nu = LRcount n nu la mu := by
  rw [lrCoeff, if_pos (YoungDiagram.cells_subset_iff.mpr hle), LRcount]
  apply card_bij (fun T _ => (fun c => Fin.castLE hmu (T c) : Filling n nu la))
  · intro T hT
    obtain ⟨h1, h2, h3, h4⟩ := (mem_filter.mp hT).2
    refine mem_filter.mpr ⟨mem_univ _, ⟨?_, ?_⟩, ?_, ?_⟩
    · intro c d hr hc
      exact h1 c d hr hc
    · intro c d hr hc
      exact h2 c d hr hc
    · intro c i
      simp only [Fin.coe_castLE]
      by_cases hi : (i : ℕ) < mu.card
      · exact h4 c ⟨i, hi⟩
      · have : (univ.filter fun d : SkewCell nu la =>
            readLE d.1 c.1 ∧ ((T d : ℕ)) = (i : ℕ) + 1) = ∅ := by
          apply filter_false_of_mem
          rintro d _ ⟨_, hd⟩
          have := (T d).2; omega
        rw [this, card_empty]; exact Nat.zero_le _
    · funext i
      rw [wt, rowVec]
      by_cases hi : (i : ℕ) < mu.card
      · rw [← card_row, ← h3 ⟨i, hi⟩]
        congr 1; try (ext c; simp [Fin.ext_iff])
      · rw [rowLen_eq_zero_of_le (by omega), card_eq_zero]
        apply filter_false_of_mem
        intro d _ hd
        have := (T d).2
        rw [Fin.ext_iff, Fin.coe_castLE] at hd; omega
  · intro T₁ _ T₂ _ h
    funext c
    have := congrFun h c
    exact Fin.castLE_injective hmu this
  · intro T' hT'
    obtain ⟨⟨h1, h2⟩, h4, h3⟩ := (mem_filter.mp hT').2
    have hlt := lt_of_wt T' h3
    refine ⟨fun c => ⟨T' c, hlt c⟩, mem_filter.mpr ⟨mem_univ _, ?_, ?_, ?_, ?_⟩, ?_⟩
    · intro c d hr hc
      exact h1 c d hr hc
    · intro c d hr hc
      exact h2 c d hr hc
    · intro i
      have := congrFun h3 ⟨i, lt_of_lt_of_le i.2 hmu⟩
      simp only [wt, rowVec] at this
      rw [card_row, ← this]
      congr 1; try (ext c; simp [Fin.ext_iff])
    · intro c i
      exact h4 c ⟨i, lt_of_lt_of_le i.2 hmu⟩
    · funext c; rfl
end LittlewoodRichardson
