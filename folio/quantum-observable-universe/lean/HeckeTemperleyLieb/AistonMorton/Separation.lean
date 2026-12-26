/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import HeckeTemperleyLieb.AistonMorton.YoungSum
import HeckeTemperleyLieb.DominanceIsBruhat

/-!
# Separating permutations of Young diagrams

The cells of a Young diagram `lam` with `n + 1` cells are numbered along the rows. `rowF h x` and `colF h x`
are the row and the column of the cell number `x`.

* `card_le_rowPrefix`: if `w` separates `f` from the rows of `kap`, a set on which `f` takes at most `r`
  values has at most as many elements as the first `r` rows of the transpose of `kap`.
* `rowPrefix_le`: if some `w` separates `lam` from `mu.transpose`, then `lam` is dominated by `mu`.
* `eq_transPerm`: the only reduced `w` that separates `lam` from its transpose is `transPerm`, the
  permutation that sends the number of the cell `(i, j)` to the number of the cell `(j, i)`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.AistonMorton

open QOU.BraidKnot Equiv Finset

variable {n : ℕ} {lam mu kap : YoungDiagram}

/-- The number of a cell along the rows. -/
noncomputable def cellAt (h : Specht.nOf lam = n + 1) : Fin (n + 1) ≃ lam.cells :=
  (finCongr h.symm).trans (TableauPerm.refTab lam)

/-- The row of the cell number `x`. -/
noncomputable def rowF (h : Specht.nOf lam = n + 1) (x : Fin (n + 1)) : ℕ := (cellAt h x : ℕ × ℕ).1

/-- The column of the cell number `x`. -/
noncomputable def colF (h : Specht.nOf lam = n + 1) (x : Fin (n + 1)) : ℕ := (cellAt h x : ℕ × ℕ).2

variable (h : Specht.nOf lam = n + 1)

theorem val_eq (x : Fin (n + 1)) : (x : ℕ) = rowPrefix lam (rowF h x) + colF h x :=
  DominanceIsBruhat.refTab_val_eq (finCongr h.symm x)

theorem colF_lt (x : Fin (n + 1)) : colF h x < lam.rowLen (rowF h x) :=
  DominanceIsBruhat.colPattern_refTab_lt (finCongr h.symm x)

theorem cell_mem (x : Fin (n + 1)) : (rowF h x, colF h x) ∈ lam :=
  YoungDiagram.mem_iff_lt_rowLen.mpr (colF_lt h x)

theorem ext_cell {x y : Fin (n + 1)} (h1 : rowF h x = rowF h y) (h2 : colF h x = colF h y) : x = y :=
  Fin.ext (by rw [val_eq h x, val_eq h y, h1, h2])

theorem exists_cell {i j : ℕ} (hij : (i, j) ∈ lam) : ∃ x, rowF h x = i ∧ colF h x = j := by
  refine ⟨(cellAt h).symm ⟨(i, j), (YoungDiagram.mem_cells _).2 hij⟩, ?_, ?_⟩ <;>
  simp [rowF, colF]

theorem lt_rowPrefix_iff (x : Fin (n + 1)) (r : ℕ) : (x : ℕ) < rowPrefix lam r ↔ rowF h x < r := by
  have h1 := val_eq h x
  have h2 := colF_lt h x
  constructor
  · intro h3
    by_contra h4
    have := rowPrefix_mono lam (not_lt.mp h4)
    omega
  · intro h3
    have := rowPrefix_mono lam (Nat.succ_le_of_lt h3)
    rw [rowPrefix_succ] at this
    omega

theorem rowF_mono : Monotone (rowF h) := fun x y hxy => by
  by_contra h1
  have h2 := (lt_rowPrefix_iff h y (rowF h x)).mpr (not_le.mp h1)
  have h3 := val_eq h x
  have h4 : (x : ℕ) ≤ y := hxy
  omega

theorem rowPrefix_le_all (r : ℕ) : rowPrefix lam r ≤ rowPrefix lam (lam.colLen 0) := by
  rcases le_total r (lam.colLen 0) with h2 | h2
  · exact rowPrefix_mono lam h2
  · induction r, h2 using Nat.le_induction with
    | base => exact le_rfl
    | succ r hr ih =>
      have h3 : lam.rowLen r = 0 := by
        by_contra h4
        have h5 : (r, 0) ∈ lam := YoungDiagram.mem_iff_lt_rowLen.mpr (Nat.pos_of_ne_zero h4)
        exact absurd (YoungDiagram.mem_iff_lt_colLen.mp h5) (not_lt.mpr hr)
      rw [rowPrefix_succ, h3, add_zero]
      exact ih

theorem rowPrefix_le_card (h : Specht.nOf lam = n + 1) (r : ℕ) : rowPrefix lam r ≤ n + 1 := by
  have h2 := rowPrefix_le_all (lam := lam) r
  rwa [DominanceIsBruhat.rowPrefix_colLen_zero, h] at h2

theorem card_rows (r : ℕ) : #{x : Fin (n + 1) | rowF h x < r} = rowPrefix lam r := by
  have h1 : ({x : Fin (n + 1) | rowF h x < r} : Finset _)
      = (univ : Finset (Fin (n + 1))).filter fun x : Fin (n + 1) => (x : ℕ) < rowPrefix lam r :=
    Finset.filter_congr fun x _ => (lt_rowPrefix_iff h x r).symm
  have h2 := rowPrefix_le_card h r
  rw [h1]
  conv_rhs => rw [← card_range (rowPrefix lam r)]
  refine card_nbij' (fun x => (x : ℕ)) (fun k => if hk : k < n + 1 then ⟨k, hk⟩ else 0)
    (fun x hx => ?_) (fun k hk => ?_) (fun x _ => ?_) (fun k hk => ?_)
  · exact mem_coe.mpr (mem_range.mpr (mem_filter.mp (mem_coe.mp hx)).2)
  · have h3 := mem_range.mp (mem_coe.mp hk)
    simp [show k < n + 1 by omega, h3]
  · simp [x.isLt]
  · have h3 := mem_range.mp (mem_coe.mp hk)
    simp [show k < n + 1 by omega]

theorem card_row (r : ℕ) : #{x : Fin (n + 1) | rowF h x = r} = lam.rowLen r := by
  have h1 := card_rows h (r + 1)
  have h2 : ({x : Fin (n + 1) | rowF h x < r + 1} : Finset _)
      = ({x | rowF h x < r} : Finset _) ∪ ({x | rowF h x = r} : Finset _) := by
    ext x
    simp only [mem_filter, mem_univ, true_and, mem_union]
    omega
  rw [h2, card_union_of_disjoint, card_rows, rowPrefix_succ] at h1
  · omega
  · refine Finset.disjoint_filter.mpr fun x _ h3 h4 => ?_
    omega

/-- The first `r` rows, counted by columns. -/
theorem rowPrefix_eq_sum (r : ℕ) {N : ℕ} (hN : lam.rowLen 0 ≤ N) :
    rowPrefix lam r = ∑ c ∈ range N, min r (lam.colLen c) := by
  induction r with
  | zero => simp
  | succ r ih =>
    have h1 : ∀ c, min (r + 1) (lam.colLen c) = min r (lam.colLen c) + if c < lam.rowLen r then 1 else 0 := by
      intro c
      have h2 : c < lam.rowLen r ↔ r < lam.colLen c := by
        rw [← YoungDiagram.mem_iff_lt_rowLen, YoungDiagram.mem_iff_lt_colLen]
      split_ifs with h3
      · rw [h2] at h3; omega
      · rw [h2] at h3; omega
    have h4 : lam.rowLen r ≤ N := (lam.rowLen_anti 0 r (Nat.zero_le r)).trans hN
    rw [rowPrefix_succ, ih, sum_congr rfl fun c _ => h1 c, sum_add_distrib, sum_boole, Nat.cast_id]
    congr 1
    rw [show (range N).filter (fun c => c < lam.rowLen r) = range (lam.rowLen r) by
      ext c; simp only [mem_filter, mem_range]; omega, card_range]

section Count

variable (hk : Specht.nOf kap = n + 1) {f : Fin (n + 1) → ℕ} {w : Perm (Fin (n + 1))}

theorem rowF_lt_colLen (y : Fin (n + 1)) : rowF hk y < kap.colLen 0 :=
  YoungDiagram.mem_iff_lt_colLen.mp (kap.up_left_mem le_rfl (Nat.zero_le _) (cell_mem hk y))

theorem card_eq_sum (w : Perm (Fin (n + 1))) (S : Finset (Fin (n + 1))) :
    #S = ∑ c ∈ range (kap.colLen 0), #{x ∈ S | rowF hk (w x) = c} :=
  card_eq_sum_card_fiberwise fun x _ => by
    rw [Finset.coe_range]; exact rowF_lt_colLen hk (w x)

theorem fiber_le (hs : Separates f (rowF hk) w) {S : Finset (Fin (n + 1))} {r : ℕ}
    (hS : ∀ x ∈ S, f x < r) (c : ℕ) :
    #{x ∈ S | rowF hk (w x) = c} ≤ min r (kap.rowLen c) := by
  refine le_min ?_ ?_
  · rw [← card_range r]
    refine card_le_card_of_injOn f (fun x hx => ?_) fun x hx y hy hxy => ?_
    · rw [mem_coe, mem_filter] at hx
      exact mem_coe.mpr (mem_range.mpr (hS x hx.1))
    · rw [mem_coe, mem_filter] at hx hy
      exact hs x y hxy (hx.2.trans hy.2.symm)
  · rw [← card_row hk c]
    refine card_le_card_of_injOn w (fun x hx => ?_) w.injective.injOn
    rw [mem_coe, mem_filter] at hx
    simp [hx.2]

theorem card_le_rowPrefix (hs : Separates f (rowF hk) w) {S : Finset (Fin (n + 1))} {r : ℕ}
    (hS : ∀ x ∈ S, f x < r) : #S ≤ rowPrefix kap.transpose r := by
  rw [card_eq_sum hk w S, rowPrefix_eq_sum (lam := kap.transpose) r
    (N := kap.colLen 0) (by rw [YoungDiagram.rowLen_transpose])]
  refine sum_le_sum fun c _ => ?_
  rw [YoungDiagram.colLen_transpose]
  exact fiber_le hk hs hS c

/-- If some permutation separates `lam` from `kap`, then `lam` is dominated by the transpose of `kap`. -/
theorem rowPrefix_le (hs : Separates (rowF h) (rowF hk) w) (r : ℕ) :
    rowPrefix lam r ≤ rowPrefix kap.transpose r := by
  rw [← card_rows h r]
  exact card_le_rowPrefix hk hs fun x hx => (mem_filter.mp hx).2

end Count

theorem eq_of_rowPrefix (h0 : ∀ r, rowPrefix lam r = rowPrefix mu r) : lam = mu := by
  have h1 : ∀ r, lam.rowLen r = mu.rowLen r := fun r => by
    have h2 := h0 (r + 1)
    rw [rowPrefix_succ, rowPrefix_succ, h0 r] at h2
    omega
  ext ⟨i, j⟩
  rw [YoungDiagram.mem_cells, YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen,
    YoungDiagram.mem_iff_lt_rowLen, h1]

/-! ## The reduced separating permutation -/

theorem strictMono_eq_id {m : ℕ} {φ : ℕ → ℕ} (h1 : ∀ a b, a < b → b < m → φ a < φ b)
    (h2 : ∀ a, a < m → φ a < m) {a : ℕ} (ha : a < m) : φ a = a := by
  have h3 : ∀ a, a < m → a ≤ φ a := fun a => by
    induction a with
    | zero => exact fun _ => Nat.zero_le _
    | succ a ih => exact fun h4 => (ih (by omega)).trans_lt (h1 a (a + 1) (by omega) h4)
  have h4 : ∀ k a, a + k + 1 = m → φ a ≤ a := fun k => by
    induction k with
    | zero => intro a h5; have := h2 a (by omega); omega
    | succ k ih =>
      intro a h5
      have h6 := ih (a + 1) (by omega)
      have h7 := h1 a (a + 1) (by omega) (by omega)
      omega
  exact le_antisymm (h4 (m - 1 - a) a (by omega)) (h3 a ha)

variable (hk : Specht.nOf kap = n + 1)

/-- A reduced permutation that separates a diagram from its transpose sends the column `j` to the row
`j` of the transpose. -/
theorem rowF_apply_of_reduced (hlk : kap.transpose = lam) {w : Perm (Fin (n + 1))}
    (hs : Separates (rowF h) (rowF hk) w) (hr : Reduced (rowF h) (rowF hk) w) (x : Fin (n + 1)) :
    rowF hk (w x) = colF h x := by
  have hcl : ∀ c, kap.rowLen c = lam.colLen c := fun c => by
    rw [← hlk, YoungDiagram.colLen_transpose]
  -- the number of elements of the first `r` rows that go to the column `c`
  have hcount : ∀ r, ∀ c ∈ range (kap.colLen 0),
      #{x ∈ ({x | rowF h x < r} : Finset (Fin (n + 1))) | rowF hk (w x) = c} = min r (kap.rowLen c) := by
    intro r
    refine (sum_eq_sum_iff_of_le fun c _ => fiber_le hk hs (fun x hx => (mem_filter.mp hx).2) c).mp ?_
    rw [← card_eq_sum hk w, card_rows, rowPrefix_eq_sum (lam := lam) r (N := kap.colLen 0)
      (by rw [← hlk, YoungDiagram.rowLen_transpose])]
    exact sum_congr rfl fun c _ => by rw [hcl]
  have hmem : ∀ x, rowF hk (w x) < lam.rowLen (rowF h x) := fun x => by
    have hc := mem_range.mpr (rowF_lt_colLen hk (w x))
    have h1 := hcount (rowF h x) _ hc
    have h2 := hcount (rowF h x + 1) _ hc
    rw [← YoungDiagram.mem_iff_lt_rowLen, YoungDiagram.mem_iff_lt_colLen, ← hcl]
    by_contra h3
    have h4 : #{y ∈ ({y | rowF h y < rowF h x} : Finset (Fin (n + 1))) | rowF hk (w y) = rowF hk (w x)}
        < #{y ∈ ({y | rowF h y < rowF h x + 1} : Finset (Fin (n + 1))) | rowF hk (w y) = rowF hk (w x)} := by
      refine card_lt_card (Finset.ssubset_iff_of_subset (fun y hy => ?_) |>.mpr ⟨x, ?_, ?_⟩)
      · simp only [mem_filter, mem_univ, true_and] at hy ⊢
        omega
      · simp
      · simp
    rw [h1, h2] at h4
    omega
  -- the column is strictly increasing along the row
  set u := rowPrefix lam (rowF h x) with hu
  have hbound : u + lam.rowLen (rowF h x) ≤ n + 1 := by
    rw [hu, ← rowPrefix_succ]; exact rowPrefix_le_card h _
  have hrow : ∀ j (hj : j < lam.rowLen (rowF h x)),
      rowF h ⟨u + j, by omega⟩ = rowF h x := fun j hj => by
    have h1 := (lt_rowPrefix_iff h ⟨u + j, by omega⟩ (rowF h x + 1)).mp
      (by rw [rowPrefix_succ]; exact Nat.add_lt_add_left hj _)
    have h2 := (lt_rowPrefix_iff h ⟨u + j, by omega⟩ (rowF h x)).not.mp
      (by simp only [not_lt]; exact Nat.le_add_right _ _)
    omega
  have key := strictMono_eq_id (m := lam.rowLen (rowF h x))
    (φ := fun j => if hj : j < lam.rowLen (rowF h x) then rowF hk (w ⟨u + j, by omega⟩) else 0)
    (fun a b hab hb => ?_) (fun a ha => ?_) (colF_lt h x)
  · beta_reduce at key
    rw [dif_pos (colF_lt h x)] at key
    rw [← key]
    congr 2
    exact Fin.ext (val_eq h x)
  · have ha : a < lam.rowLen (rowF h x) := hab.trans hb
    beta_reduce
    rw [dif_pos ha, dif_pos hb]
    have h1 := (hrow a ha).trans (hrow b hb).symm
    have h2 := lt_of_block (rowF_mono h) hr.1 (a := ⟨u + a, by omega⟩) (b := ⟨u + b, by omega⟩)
      (Fin.mk_lt_mk.mpr (by omega)) h1
    refine lt_of_le_of_ne (rowF_mono hk h2.le) fun h3 => ?_
    have h4 := congrArg Fin.val (hs _ _ h1 h3)
    simp only at h4
    omega
  · beta_reduce
    rw [dif_pos ha]
    have := hmem ⟨u + a, by omega⟩
    rwa [hrow a ha] at this

theorem mem_transpose' (hlk : kap.transpose = lam) (x : Fin (n + 1)) : (colF h x, rowF h x) ∈ kap := by
  have h1 : ∀ c ∈ lam, Prod.swap c ∈ kap := fun c hc => by
    rwa [← hlk, YoungDiagram.mem_transpose] at hc
  exact h1 _ (cell_mem h x)

/-- The number in the transpose of the transposed cell. -/
noncomputable def transPerm (hlk : kap.transpose = lam) : Perm (Fin (n + 1)) :=
  Equiv.ofBijective
    (fun x => (cellAt hk).symm ⟨(colF h x, rowF h x), (YoungDiagram.mem_cells _).2 (mem_transpose' h hlk x)⟩)
    (Finite.injective_iff_bijective.mp fun x y hxy => by
      have h1 := Subtype.ext_iff.mp ((cellAt hk).symm.injective hxy)
      exact ext_cell h (congrArg Prod.snd h1) (congrArg Prod.fst h1))

theorem rowF_transPerm (hlk : kap.transpose = lam) (x : Fin (n + 1)) :
    rowF hk (transPerm h hk hlk x) = colF h x := by simp [transPerm, rowF]

theorem colF_transPerm (hlk : kap.transpose = lam) (x : Fin (n + 1)) :
    colF hk (transPerm h hk hlk x) = rowF h x := by simp [transPerm, colF]

theorem separates_transPerm (hlk : kap.transpose = lam) :
    Separates (rowF h) (rowF hk) (transPerm h hk hlk) := fun x y h1 h2 => by
  rw [rowF_transPerm, rowF_transPerm] at h2
  exact ext_cell h h1 h2

theorem eq_transPerm (hlk : kap.transpose = lam) {w : Perm (Fin (n + 1))}
    (hs : Separates (rowF h) (rowF hk) w) (hr : Reduced (rowF h) (rowF hk) w) :
    w = transPerm h hk hlk := by
  refine Equiv.ext fun x => ext_cell hk ?_ ?_
  · rw [rowF_transPerm, rowF_apply_of_reduced h hk hlk hs hr]
  · have hs' : Separates (rowF hk) (rowF h) w⁻¹ := fun i j h1 h2 => by
      have := hs (w⁻¹ i) (w⁻¹ j) h2 (by simp only [Perm.inv_def, Equiv.apply_symm_apply]; first | exact h1 | rw [h1])
      exact w⁻¹.injective this
    have hr' : Reduced (rowF hk) (rowF h) w⁻¹ := ⟨hr.2, by rw [inv_inv]; exact hr.1⟩
    have h1 := rowF_apply_of_reduced hk h (by rw [← hlk, YoungDiagram.transpose_transpose]) hs' hr' (w x)
    rw [Perm.inv_def, Equiv.symm_apply_apply] at h1
    rw [colF_transPerm, h1]

end QOU.BraidKnot.AistonMorton
