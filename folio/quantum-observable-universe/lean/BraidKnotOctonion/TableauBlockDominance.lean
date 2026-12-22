import HeckeTemperleyLieb.TableauCells

/-!
# Blocks moving right force dominance

Bean `qou-img9`, plan §7 step 2 brick 2a (issue #14857): the combinatorial half of the
vanishing of `x_λ` on the seminormal module `S(μ)` unless `μ ⊵ λ`.

Split the entries `1, …, n` of a standard tableau `T` of shape `μ` into consecutive blocks,
recorded by a monotone block index `blk` (the entries of block `j` are the `e` with
`blk e = j`). Suppose that inside each block the entries move **strictly right**: whenever
`k` and `k + 1` lie in the same block, the column of `k + 1` is larger than the column of `k`.

* `col_lt_of_blk_eq`: then any two entries `e' < e` of one block have `col e' < col e`.
* `row_le_blk`: every entry `e` sits in a row `≤ blk e`. The cell above `e` holds a smaller
  entry `e'` in the same column, so `e'` is in an earlier block, and induction applies.
* `card_blk_lt_le`: hence the entries of the first `j` blocks fit injectively into the cells of
  the first `j` rows: `#{e : blk e < j} ≤ #{c ∈ μ : row c < j}`.

With `blk` the block index of a composition `λ`, the left side is `λ₁ + ⋯ + λ_j` and the right
side is `μ₁ + ⋯ + μ_j`, so this is `μ ⊵ λ`.

Pure combinatorics on `ℕ`: no parameter, no ring.

-- Ref: [james1978] James, *The Representation Theory of the Symmetric Groups*, LNM 682 (1978),
-- Lemma 3.7 and §13 (Kostka numbers vanish unless `μ ⊵ λ`); [mathas1999] Mathas (1999), §3.1
-/

namespace QOU.BraidKnot.TableauBlockDominance

open QOU.Mathlib (StandardYoungTableau)
open QOU.SchurWeyl QOU.SchurWeyl.TableauCells

variable {μ : YoungDiagram}

/-- The entries `1, …, |μ|`. -/
abbrev InRange (μ : YoungDiagram) (e : ℕ) : Prop := e ∈ Set.Icc 1 μ.cells.card

/-- Entries move strictly right inside each block. -/
def BlocksMoveRight (T : StandardYoungTableau μ) (blk : ℕ → ℕ) : Prop :=
  ∀ k, 1 ≤ k → k + 1 ≤ μ.cells.card → blk k = blk (k + 1) →
    (cellOf T k).2 < (cellOf T (k + 1)).2

/-- **Inside a block, columns increase with the entry.** -/
theorem col_lt_of_blk_eq (T : StandardYoungTableau μ) {blk : ℕ → ℕ} (hmono : Monotone blk)
    (hT : BlocksMoveRight T blk) {e' e : ℕ} (he' : 1 ≤ e') (he : e ≤ μ.cells.card)
    (hlt : e' < e) (hb : blk e' = blk e) : (cellOf T e').2 < (cellOf T e).2 := by
  induction e, hlt using Nat.le_induction with
  | base => exact hT e' he' he hb
  | succ m hm ih =>
    have hbm : blk e' = blk m :=
      le_antisymm (hmono (by omega)) (hb ▸ hmono (by omega))
    have h1 := ih (by omega) hbm
    have h2 := hT m (by omega) he (hbm.symm.trans hb)
    omega

/-- **Every entry sits in a row at most its block index.** -/
theorem row_le_blk (T : StandardYoungTableau μ) {blk : ℕ → ℕ} (hmono : Monotone blk)
    (hT : BlocksMoveRight T blk) : ∀ e, InRange μ e → (cellOf T e).1 ≤ blk e := by
  intro e
  induction e using Nat.strong_induction_on with
  | _ e ih =>
    intro he
    obtain ⟨hmem, hent⟩ := cellOf_spec T he
    set r := (cellOf T e).1 with hr
    set c := (cellOf T e).2 with hc
    rcases Nat.eq_zero_or_pos r with h0 | hpos
    · rw [h0]; exact Nat.zero_le _
    have hcell : (r, c) ∈ μ := by
      rw [YoungDiagram.mem_cells] at hmem; exact hmem
    have habove : (r - 1, c) ∈ μ := μ.up_left_mem (by omega) le_rfl hcell
    set e' := T.entry (r - 1) c with he'def
    have hlt : e' < e := by
      have := T.toSsyt.col_strict (show r - 1 < r by omega) hcell
      exact lt_of_lt_of_eq this hent
    have hin' : InRange μ e' :=
      T.mapsTo_cells (StandardYoungTableau.mem_coe_cells habove)
    have hcell' : cellOf T e' = (r - 1, c) :=
      cellOf_unique T ((YoungDiagram.mem_cells _).2 habove) rfl
    have hb : blk e' ≤ blk e := hmono hlt.le
    rcases hb.lt_or_eq with hb | hb
    · have := ih e' hlt hin'
      rw [hcell'] at this
      simp only at this
      omega
    · exfalso
      have := col_lt_of_blk_eq T hmono hT hin'.1 he.2 hlt hb
      rw [hcell'] at this
      exact lt_irrefl _ this

/-- **The first `j` blocks fit into the first `j` rows.** -/
theorem card_blk_lt_le (T : StandardYoungTableau μ) {blk : ℕ → ℕ} (hmono : Monotone blk)
    (hT : BlocksMoveRight T blk) (j : ℕ) :
    ((Finset.Icc 1 μ.cells.card).filter fun e => blk e < j).card
      ≤ (μ.cells.filter fun c => c.1 < j).card := by
  refine Finset.card_le_card_of_injOn (cellOf T) ?_ ?_
  · intro e he
    rw [Finset.coe_filter, Set.mem_setOf_eq, Finset.mem_Icc] at he
    have hin : InRange μ e := he.1
    rw [Finset.coe_filter, Set.mem_setOf_eq]
    exact ⟨cellOf_mem T hin, lt_of_le_of_lt (row_le_blk T hmono hT e hin) he.2⟩
  · intro e he e' he' h
    rw [Finset.coe_filter, Set.mem_setOf_eq, Finset.mem_Icc] at he he'
    have h1 := entry_cellOf T (show InRange μ e from he.1)
    have h2 := entry_cellOf T (show InRange μ e' from he'.1)
    rw [h] at h1
    exact h1.symm.trans h2

/-! ### Finding a tableau whose blocks move right -/

/-- The potential `Φ(T) = Σ_e e · row(e)`. -/
noncomputable def phi (T : StandardYoungTableau μ) : ℕ :=
  ∑ e ∈ Finset.Icc 1 μ.cells.card, e * (cellOf T e).1

/-- **An admissible swap at `k` changes `Φ` by `row(k) − row(k+1)`.** -/
theorem phi_swapTableau (T : StandardYoungTableau μ) {k : ℕ} (hk : 1 ≤ k)
    (hkn : k + 1 ≤ μ.cells.card) (hadm : SwapAdmissible T k) :
    phi (swapTableau T k hk hkn hadm) + (cellOf T (k + 1)).1
      = phi T + (cellOf T k).1 := by
  have hk0 : k ∈ Finset.Icc 1 μ.cells.card := Finset.mem_Icc.2 ⟨hk, by omega⟩
  have hk1 : k + 1 ∈ (Finset.Icc 1 μ.cells.card).erase k :=
    Finset.mem_erase.2 ⟨by omega, Finset.mem_Icc.2 ⟨by omega, hkn⟩⟩
  unfold phi
  rw [← Finset.add_sum_erase _ _ hk0, ← Finset.add_sum_erase _ _ hk1,
    ← Finset.add_sum_erase _ _ hk0, ← Finset.add_sum_erase _ _ hk1,
    cellOf_swapTableau_self, cellOf_swapTableau_succ]
  have hrest : ∑ e ∈ ((Finset.Icc 1 μ.cells.card).erase k).erase (k + 1),
        e * (cellOf (swapTableau T k hk hkn hadm) e).1
      = ∑ e ∈ ((Finset.Icc 1 μ.cells.card).erase k).erase (k + 1), e * (cellOf T e).1 := by
    refine Finset.sum_congr rfl fun e he => ?_
    obtain ⟨he1, he2⟩ := Finset.mem_erase.1 he
    obtain ⟨he3, he4⟩ := Finset.mem_erase.1 he2
    rw [cellOf_swapTableau_of_ne T hk hkn hadm (by simpa using he4) he3 he1]
  rw [hrest]
  ring

/-- If `k + 1` lies in a strictly higher row than `k`, it lies strictly to the right. -/
theorem col_lt_of_row_gt (T : StandardYoungTableau μ) {k : ℕ} (hk : 1 ≤ k)
    (hkn : k + 1 ≤ μ.cells.card)
    (hrow : (cellOf T (k + 1)).1 < (cellOf T k).1)
    (hcol : (cellOf T k).2 ≠ (cellOf T (k + 1)).2) :
    (cellOf T k).2 < (cellOf T (k + 1)).2 := by
  have hin0 : InRange μ k := ⟨hk, by omega⟩
  have hin1 : InRange μ (k + 1) := ⟨by omega, hkn⟩
  obtain ⟨hm0, he0⟩ := cellOf_spec T hin0
  obtain ⟨hm1, he1⟩ := cellOf_spec T hin1
  rw [YoungDiagram.mem_cells] at hm0 hm1
  by_contra h
  have hlt : (cellOf T (k + 1)).2 < (cellOf T k).2 := by omega
  have hc : ((cellOf T (k + 1)).1, (cellOf T k).2) ∈ μ :=
    μ.up_left_mem hrow.le le_rfl hm0
  have h1 : T.toSsyt (cellOf T (k + 1)).1 (cellOf T k).2
      < T.toSsyt (cellOf T k).1 (cellOf T k).2 := T.toSsyt.col_strict hrow hm0
  have h2 : T.toSsyt (cellOf T (k + 1)).1 (cellOf T (k + 1)).2
      ≤ T.toSsyt (cellOf T (k + 1)).1 (cellOf T k).2 := T.toSsyt.row_weak hlt hc
  have e0 : T.toSsyt (cellOf T k).1 (cellOf T k).2 = k := he0
  have e1 : T.toSsyt (cellOf T (k + 1)).1 (cellOf T (k + 1)).2 = k + 1 := he1
  rw [e0] at h1
  rw [e1] at h2
  omega

/-- **A set of tableaux closed under the in-block swaps, with no in-block pair in one column,
contains a tableau whose blocks move right**: the one minimising `Φ`. -/
theorem exists_blocksMoveRight (blk : ℕ → ℕ) (S : Finset (StandardYoungTableau μ))
    (hS : S.Nonempty)
    (hclosed : ∀ T ∈ S, ∀ k (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card), blk k = blk (k + 1) →
      ∀ hadm : SwapAdmissible T k, swapTableau T k hk hkn hadm ∈ S)
    (hcol : ∀ T ∈ S, ∀ k, 1 ≤ k → k + 1 ≤ μ.cells.card → blk k = blk (k + 1) →
      (cellOf T k).2 ≠ (cellOf T (k + 1)).2) :
    ∃ T ∈ S, BlocksMoveRight T blk := by
  obtain ⟨T, hT, hmin⟩ := S.exists_min_image phi hS
  refine ⟨T, hT, fun k hk hkn hb => ?_⟩
  have hne := hcol T hT k hk hkn hb
  by_cases hr : (cellOf T k).1 = (cellOf T (k + 1)).1
  · have hin0 : InRange μ k := ⟨hk, by omega⟩
    have hin1 : InRange μ (k + 1) := ⟨by omega, hkn⟩
    obtain ⟨hm0, he0⟩ := cellOf_spec T hin0
    obtain ⟨hm1, he1⟩ := cellOf_spec T hin1
    rw [YoungDiagram.mem_cells] at hm0 hm1
    by_contra h
    have hlt : (cellOf T (k + 1)).2 < (cellOf T k).2 := by omega
    have hm0' : ((cellOf T (k + 1)).1, (cellOf T k).2) ∈ μ := by rw [← hr]; exact hm0
    have h1 := T.row_strict hlt hm0'
    have e0 : T.entry (cellOf T (k + 1)).1 (cellOf T k).2 = k := by rw [← hr]; exact he0
    have e1 : T.entry (cellOf T (k + 1)).1 (cellOf T (k + 1)).2 = k + 1 := he1
    omega
  · have hadm : SwapAdmissible T k := ⟨hr, hne⟩
    have h1 := hmin _ (hclosed T hT k hk hkn hb hadm)
    have h2 := phi_swapTableau T hk hkn hadm
    have hrow : (cellOf T (k + 1)).1 < (cellOf T k).1 := by omega
    exact col_lt_of_row_gt T hk hkn hrow hne

/-! ### The transposed statements: blocks moving down

The same argument with rows and columns exchanged. It is the form used for the image of the
Murphy symmetriser `x_λ` in the `σ`-presentation, where the in-block generators act by
`−q⁻¹` (`Sl3AltIwahori.toIwahoriSq` sends `σ_i ↦ −q T_i`, and `T_i x_λ = q⁻² x_λ`). -/

/-- Entries move strictly down inside each block. -/
def BlocksMoveDown (T : StandardYoungTableau μ) (blk : ℕ → ℕ) : Prop :=
  ∀ k, 1 ≤ k → k + 1 ≤ μ.cells.card → blk k = blk (k + 1) →
    (cellOf T k).1 < (cellOf T (k + 1)).1

theorem row_lt_of_blk_eq (T : StandardYoungTableau μ) {blk : ℕ → ℕ} (hmono : Monotone blk)
    (hT : BlocksMoveDown T blk) {e' e : ℕ} (he' : 1 ≤ e') (he : e ≤ μ.cells.card)
    (hlt : e' < e) (hb : blk e' = blk e) : (cellOf T e').1 < (cellOf T e).1 := by
  induction e, hlt using Nat.le_induction with
  | base => exact hT e' he' he hb
  | succ m hm ih =>
    have hbm : blk e' = blk m :=
      le_antisymm (hmono (by omega)) (hb ▸ hmono (by omega))
    have h1 := ih (by omega) hbm
    have h2 := hT m (by omega) he (hbm.symm.trans hb)
    omega

/-- **Every entry sits in a column at most its block index.** -/
theorem col_le_blk (T : StandardYoungTableau μ) {blk : ℕ → ℕ} (hmono : Monotone blk)
    (hT : BlocksMoveDown T blk) : ∀ e, InRange μ e → (cellOf T e).2 ≤ blk e := by
  intro e
  induction e using Nat.strong_induction_on with
  | _ e ih =>
    intro he
    obtain ⟨hmem, hent⟩ := cellOf_spec T he
    set r := (cellOf T e).1 with hr
    set c := (cellOf T e).2 with hc
    rcases Nat.eq_zero_or_pos c with h0 | hpos
    · rw [h0]; exact Nat.zero_le _
    have hcell : (r, c) ∈ μ := by
      rw [YoungDiagram.mem_cells] at hmem; exact hmem
    have hleft : (r, c - 1) ∈ μ := μ.up_left_mem le_rfl (by omega) hcell
    set e' := T.entry r (c - 1) with he'def
    have hlt : e' < e := by
      have := T.row_strict (show c - 1 < c by omega) hcell
      exact lt_of_lt_of_eq this hent
    have hin' : InRange μ e' :=
      T.mapsTo_cells (StandardYoungTableau.mem_coe_cells hleft)
    have hcell' : cellOf T e' = (r, c - 1) :=
      cellOf_unique T ((YoungDiagram.mem_cells _).2 hleft) rfl
    have hb : blk e' ≤ blk e := hmono hlt.le
    rcases hb.lt_or_eq with hb | hb
    · have := ih e' hlt hin'
      rw [hcell'] at this
      simp only at this
      omega
    · exfalso
      have := row_lt_of_blk_eq T hmono hT hin'.1 he.2 hlt hb
      rw [hcell'] at this
      exact lt_irrefl _ this

/-- **The first `j` blocks fit into the first `j` columns.** -/
theorem card_blk_lt_le_col (T : StandardYoungTableau μ) {blk : ℕ → ℕ} (hmono : Monotone blk)
    (hT : BlocksMoveDown T blk) (j : ℕ) :
    ((Finset.Icc 1 μ.cells.card).filter fun e => blk e < j).card
      ≤ (μ.cells.filter fun c => c.2 < j).card := by
  refine Finset.card_le_card_of_injOn (cellOf T) ?_ ?_
  · intro e he
    rw [Finset.coe_filter, Set.mem_setOf_eq, Finset.mem_Icc] at he
    have hin : InRange μ e := he.1
    rw [Finset.coe_filter, Set.mem_setOf_eq]
    exact ⟨cellOf_mem T hin, lt_of_le_of_lt (col_le_blk T hmono hT e hin) he.2⟩
  · intro e he e' he' h
    rw [Finset.coe_filter, Set.mem_setOf_eq, Finset.mem_Icc] at he he'
    have h1 := entry_cellOf T (show InRange μ e from he.1)
    have h2 := entry_cellOf T (show InRange μ e' from he'.1)
    rw [h] at h1
    exact h1.symm.trans h2

/-- The potential `Ψ(T) = Σ_e e · col(e)`. -/
noncomputable def psi (T : StandardYoungTableau μ) : ℕ :=
  ∑ e ∈ Finset.Icc 1 μ.cells.card, e * (cellOf T e).2

theorem psi_swapTableau (T : StandardYoungTableau μ) {k : ℕ} (hk : 1 ≤ k)
    (hkn : k + 1 ≤ μ.cells.card) (hadm : SwapAdmissible T k) :
    psi (swapTableau T k hk hkn hadm) + (cellOf T (k + 1)).2
      = psi T + (cellOf T k).2 := by
  have hk0 : k ∈ Finset.Icc 1 μ.cells.card := Finset.mem_Icc.2 ⟨hk, by omega⟩
  have hk1 : k + 1 ∈ (Finset.Icc 1 μ.cells.card).erase k :=
    Finset.mem_erase.2 ⟨by omega, Finset.mem_Icc.2 ⟨by omega, hkn⟩⟩
  unfold psi
  rw [← Finset.add_sum_erase _ _ hk0, ← Finset.add_sum_erase _ _ hk1,
    ← Finset.add_sum_erase _ _ hk0, ← Finset.add_sum_erase _ _ hk1,
    cellOf_swapTableau_self, cellOf_swapTableau_succ]
  have hrest : ∑ e ∈ ((Finset.Icc 1 μ.cells.card).erase k).erase (k + 1),
        e * (cellOf (swapTableau T k hk hkn hadm) e).2
      = ∑ e ∈ ((Finset.Icc 1 μ.cells.card).erase k).erase (k + 1), e * (cellOf T e).2 := by
    refine Finset.sum_congr rfl fun e he => ?_
    obtain ⟨he1, he2⟩ := Finset.mem_erase.1 he
    obtain ⟨he3, he4⟩ := Finset.mem_erase.1 he2
    rw [cellOf_swapTableau_of_ne T hk hkn hadm (by simpa using he4) he3 he1]
  rw [hrest]
  ring

/-- If `k + 1` lies in a strictly earlier column than `k`, it lies strictly lower. -/
theorem row_lt_of_col_gt (T : StandardYoungTableau μ) {k : ℕ} (hk : 1 ≤ k)
    (hkn : k + 1 ≤ μ.cells.card)
    (hcolg : (cellOf T (k + 1)).2 < (cellOf T k).2)
    (hrow : (cellOf T k).1 ≠ (cellOf T (k + 1)).1) :
    (cellOf T k).1 < (cellOf T (k + 1)).1 := by
  have hin0 : InRange μ k := ⟨hk, by omega⟩
  have hin1 : InRange μ (k + 1) := ⟨by omega, hkn⟩
  obtain ⟨hm0, he0⟩ := cellOf_spec T hin0
  obtain ⟨hm1, he1⟩ := cellOf_spec T hin1
  rw [YoungDiagram.mem_cells] at hm0 hm1
  by_contra h
  have hlt : (cellOf T (k + 1)).1 < (cellOf T k).1 := by omega
  have hc : ((cellOf T (k + 1)).1, (cellOf T k).2) ∈ μ :=
    μ.up_left_mem hlt.le le_rfl hm0
  have h1 : T.toSsyt (cellOf T (k + 1)).1 (cellOf T k).2
      < T.toSsyt (cellOf T k).1 (cellOf T k).2 := T.toSsyt.col_strict hlt hm0
  have h2 : T.toSsyt (cellOf T (k + 1)).1 (cellOf T (k + 1)).2
      ≤ T.toSsyt (cellOf T (k + 1)).1 (cellOf T k).2 := T.toSsyt.row_weak hcolg hc
  have e0 : T.toSsyt (cellOf T k).1 (cellOf T k).2 = k := he0
  have e1 : T.toSsyt (cellOf T (k + 1)).1 (cellOf T (k + 1)).2 = k + 1 := he1
  rw [e0] at h1
  rw [e1] at h2
  omega

/-- **A set closed under the in-block swaps, with no in-block pair in one row, contains a
tableau whose blocks move down**: the one minimising `Ψ`. -/
theorem exists_blocksMoveDown (blk : ℕ → ℕ) (S : Finset (StandardYoungTableau μ))
    (hS : S.Nonempty)
    (hclosed : ∀ T ∈ S, ∀ k (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card), blk k = blk (k + 1) →
      ∀ hadm : SwapAdmissible T k, swapTableau T k hk hkn hadm ∈ S)
    (hrow : ∀ T ∈ S, ∀ k, 1 ≤ k → k + 1 ≤ μ.cells.card → blk k = blk (k + 1) →
      (cellOf T k).1 ≠ (cellOf T (k + 1)).1) :
    ∃ T ∈ S, BlocksMoveDown T blk := by
  obtain ⟨T, hT, hmin⟩ := S.exists_min_image psi hS
  refine ⟨T, hT, fun k hk hkn hb => ?_⟩
  have hne := hrow T hT k hk hkn hb
  by_cases hc : (cellOf T k).2 = (cellOf T (k + 1)).2
  · have hin0 : InRange μ k := ⟨hk, by omega⟩
    have hin1 : InRange μ (k + 1) := ⟨by omega, hkn⟩
    obtain ⟨hm0, he0⟩ := cellOf_spec T hin0
    obtain ⟨hm1, he1⟩ := cellOf_spec T hin1
    rw [YoungDiagram.mem_cells] at hm0 hm1
    by_contra h
    have hlt : (cellOf T (k + 1)).1 < (cellOf T k).1 := by omega
    have hm0' : ((cellOf T k).1, (cellOf T (k + 1)).2) ∈ μ := by rw [← hc]; exact hm0
    have h1 : T.toSsyt (cellOf T (k + 1)).1 (cellOf T (k + 1)).2
        < T.toSsyt (cellOf T k).1 (cellOf T (k + 1)).2 := T.toSsyt.col_strict hlt hm0'
    have e0 : T.toSsyt (cellOf T k).1 (cellOf T (k + 1)).2 = k := by rw [← hc]; exact he0
    have e1 : T.toSsyt (cellOf T (k + 1)).1 (cellOf T (k + 1)).2 = k + 1 := he1
    rw [e0, e1] at h1
    omega
  · have hadm : SwapAdmissible T k := ⟨hne, hc⟩
    have h1 := hmin _ (hclosed T hT k hk hkn hb hadm)
    have h2 := psi_swapTableau T hk hkn hadm
    have hcolg : (cellOf T (k + 1)).2 < (cellOf T k).2 := by omega
    exact row_lt_of_col_gt T hk hkn hcolg hne

end QOU.BraidKnot.TableauBlockDominance
