/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import HeckeTemperleyLieb.TableauPerm
import HeckeTemperleyLieb.RowStandardTableau
import HeckeTemperleyLieb.SpechtDominanceCore
import HeckeTemperleyLieb.CoxeterBruhat
import HeckeTemperleyLieb.SymmetricCoxeter
import HeckeTemperleyLieb.PermLength
import HeckeTemperleyLieb.BruhatReflection

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Repaired Transposition Selection Rule for Mathas Proposition 3.7

Establishes a direct, non-circular transposition selection rule for the forward direction of
Dipper–James / Mathas Proposition 3.7 (`s ⊵ t → d(s) ≤ d(t)`) over any partition shape
`μ : YoungDiagram`, without importing `BruhatRankCriterion` or `DominanceIsBruhat`.

## Why Mathas's published selection rule fails (`78.8%` on `s ⊵ v`, `91.2%` on `raw_rowstd`)

Mathas's inductive step for `s ⊵ t → d(s) ≤ d(t)` picks `r` = least differing row of `s` and `t`,
`a₀` = least label in row `r` of `s` not in row `r` of `t`, and `b_M` = least label in row `r` of
`t` not in row `r` of `s`, setting `v = (a₀, b_M) • t`. Exhaustive measurement across `n ≤ 6`
(`computations/hecke/dipper_james_forward_step_probe.py`, `142,314` strict pairs at `n = 6`) showed
two failures:
1. `b_M` forbids labels that lie in row `r` of *both* `s` and `t`, causing `(a₀, b_M)` to cross
   zeros of the dominance surplus `Δ(i, m) = domCount s i m - domCount t i m` (`s ⊵ v` fails on
   `30,218 / 142,314` pairs at `n = 6`, e.g. `μ = (2, 1, 1)`, `s = ((1, 2), (4), (3))`,
   `t = ((1, 4), (3), (2))`);
2. Intermediate labels `c ∈ (a, b)` lying in rows `[r, row_t(a)]` both break raw row-standardness
   of `(a, b) • t` (`91.2%`) and permit `Δ(i, m)` to hit `0` at intermediate rows `r < i < row_t(a)`.

## The Exact `100%` Repaired Selection Rule (`topFirstZeroShrink`)

Replacing `b_M` by the **first zero of the row-`r` dominance surplus** after `a₀` and shrinking
across intermediate labels in `[r, row_t(a)]` repairs **every clause simultaneously** (`16/16` at
`n = 3`, `262/262` at `n = 4`, `5,225/5,225` at `n = 5`, `142,314/142,314` at `n = 6`, and proved
below for **all** `n : ℕ`):

1. Let `r` be the least row cut where `domCount t r m < domCount s r m` for some `m`.
2. Let `a₀` be the least label with `domCount t r (a₀ + 1) < domCount s r (a₀ + 1)` (equivalently,
   Mathas's `a₀`: least in row `r` of `s` not in row `r` of `t`).
3. Let `b₀ > a₀` be the **least** label returning the row-`r` surplus to zero:
   `domCount t r (b₀ + 1) = domCount s r (b₀ + 1)`. Minimality of `r` forces `rowPattern t b₀ = r`
   (even when `b₀` also lies in row `r` of `s`!).
4. **Width-shrinking loop (`shrinkActivePair`):** while there exists `c` with `a < c < b` and
   `r ≤ rowPattern t c ≤ rowPattern t a`, pick the **least** such `c`:
   - if `rowPattern t c = r`, set `b ← c`;
   - if `r < rowPattern t c ≤ rowPattern t a`, set `a ← c`.

### Main Formalized Theorems
- **§1 (`domCount_swapLabels`, `isRowStandard_swapLabels_of_noBetween`):** Exact dominance-count
  rectangle shift for `v = (Equiv.swap a b) • t` (`+1` on `[row_t b, row_t a) × (a, b]`, `0`
  outside); characterizes `s ⊵ v ▷ t` via `PosDomRect s t a b` and proves `NoBetweenInRows t a b`
  preserves `IsRowStandard`.
- **§2 (`invCount_swap_mul_add_one`, `leftReflStep_dOf_swapLabels`):** Björner–Brenti exact
  inversion-cover theorem `ℓ((a, b) * w) + 1 = ℓ(w)` when no intermediate position carries a value
  in `(a, b)`, yielding `LeftReflStep (permCoxeterSystem n) (d(v)) (d(t))`.
- **§3 (`exists_repaired_transposition_step`, `selectTranspositionStep`):** Proves the `ActivePair`
  invariant and shows `topFirstZeroShrink` produces a strict valid step `(a, b)` for **every**
  `s ▷ t` with `IsRowStandard t`.
- **§4 (`dominance_to_bruhatLe_repaired`):** Completes Mathas's original transposition induction
  for `s ⊵ t → BruhatLe (d(s)) (d(t))` over all partitions `μ`, completely independent of
  Ehresmann's rank criterion.

-- Ref: [mathas1999] A. Mathas, Iwahori–Hecke Algebras and Schur Algebras of the Symmetric Group, AMS (1999), Prop. 3.7.
-- Ref: [bjornerbrenti2005] A. Björner & F. Brenti, Combinatorics of Coxeter Groups, Springer GTM 231 (2005), Prop. 2.1.4.
-- Ref: [sagan2001] B. E. Sagan, The Symmetric Group, 2nd ed., Springer GTM 203 (2001), §2.5.
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.Mathas37TranspositionSelectionRule

open Equiv Finset
open QOU.BraidKnot.Specht
open QOU.BraidKnot.RowStandardTableau
open QOU.BraidKnot.SpechtDominanceCore
open QOU.BraidKnot.TableauPerm
open QOU.Hecke.SymmetricCoxeter
open QOU.Hecke.Inversions
open QOU.Machinery.CoxeterBruhat
open QOU.IwahoriHecke.BruhatReflection

section SwapDominanceCalculus

variable {μ : YoungDiagram}

/-- Swaps labels `a` and `b` in tableau `t : Tableau μ` via the left `S_n`-action `(a, b) • t`. -/
def swapLabels (a b : Fin (nOf μ)) (t : Tableau μ) : Tableau μ :=
  Equiv.swap a b • t

/-- Cell lookup on `swapLabels a b t` precomposes with `Equiv.swap a b`. -/
@[simp]
theorem swapLabels_apply (a b : Fin (nOf μ)) (t : Tableau μ) (l : Fin (nOf μ)) :
    swapLabels a b t l = t (Equiv.swap a b l) := by
  change (Equiv.swap a b • t) l = t (Equiv.swap a b l)
  rw [Tableau.smul_apply, Equiv.symm_swap]

/-- Row pattern of `swapLabels a b t` at label `l`. -/
@[simp]
theorem rowPattern_swapLabels_apply (a b : Fin (nOf μ)) (t : Tableau μ) (l : Fin (nOf μ)) :
    rowPattern (swapLabels a b t) l = rowPattern t (Equiv.swap a b l) :=
  rfl

/-- Column pattern of `swapLabels a b t` at label `l`. -/
@[simp]
theorem colPattern_swapLabels_apply (a b : Fin (nOf μ)) (t : Tableau μ) (l : Fin (nOf μ)) :
    colPattern (swapLabels a b t) l = colPattern t (Equiv.swap a b l) :=
  rfl

/-- `d(swapLabels a b t) = Equiv.swap a b * d(t)`. -/
@[simp]
theorem dOf_swapLabels (a b : Fin (nOf μ)) (t : Tableau μ) :
    dOf (swapLabels a b t) = Equiv.swap a b * dOf t :=
  dOf_smul (Equiv.swap a b) t

/-- Positive dominance-rectangle predicate on `(a, b)`:
the strict dominance surplus `domCount t i m < domCount s i m` holds at every `(i, m)` in
`[rowPattern t b, rowPattern t a) × (a.val, b.val]`. -/
def PosDomRect (s t : Tableau μ) (a b : Fin (nOf μ)) : Prop :=
  ∀ i : ℕ, rowPattern t b ≤ i → i < rowPattern t a →
    ∀ m : ℕ, a.val < m → m ≤ b.val →
      domCount (rowPattern t) i m < domCount (rowPattern s) i m

/-- Intermediate-free condition on `(a, b)` in `t`: no label `c` strictly between `a` and `b`
sits in rows `[rowPattern t b, rowPattern t a]` of `t`. -/
def NoBetweenInRows (t : Tableau μ) (a b : Fin (nOf μ)) : Prop :=
  ∀ c : Fin (nOf μ), a < c → c < b →
    rowPattern t c < rowPattern t b ∨ rowPattern t a < rowPattern t c

/-- Base value `domCount f i 0 = 0`. -/
@[simp]
theorem domCount_zero (f : Fin (nOf μ) → ℕ) (i : ℕ) : domCount f i 0 = 0 := by
  unfold domCount
  simp

/-- At `m = nOf μ`, `domCount (rowPattern u) i (nOf μ)` depends only on the shape `μ` (counting
cells of `μ` in rows `≤ i`), hence agrees for all `u : Tableau μ`. -/
theorem domCount_rowPattern_nOf (u : Tableau μ) (i : ℕ) :
    domCount (rowPattern u) i (nOf μ) =
      (Finset.univ.filter fun c : μ.cells => (c : ℕ × ℕ).1 ≤ i).card := by
  unfold domCount rowPattern
  refine Finset.card_equiv u fun l => ?_
  simp

/-- Exact dominance-count shift under `swapLabels a b t` when `a < b` and
`rowPattern t b < rowPattern t a`: `domCount` increases by `1` inside the rectangle
`[rowPattern t b, rowPattern t a) × (a.val, b.val]` and is unchanged everywhere outside it. -/
theorem domCount_swapLabels {t : Tableau μ} {a b : Fin (nOf μ)}
    (hab : a < b) (hrow : rowPattern t b < rowPattern t a) (i m : ℕ) :
    domCount (rowPattern (swapLabels a b t)) i m =
      domCount (rowPattern t) i m +
        (if rowPattern t b ≤ i ∧ i < rowPattern t a ∧ a.val < m ∧ m ≤ b.val then 1 else 0) := by
  induction m with
  | zero =>
    simp
  | succ m ih =>
    rcases le_or_gt (nOf μ) m with hm | hm
    · have hm1 : nOf μ ≤ m + 1 := Nat.le_succ_of_le hm
      rw [domCount_sat_m _ i (m + 1) hm1, ← domCount_sat_m _ i m hm,
        domCount_sat_m (rowPattern t) i (m + 1) hm1, ← domCount_sat_m (rowPattern t) i m hm, ih]
      have hnb1 : ¬ m ≤ b.val := not_le.mpr (lt_of_lt_of_le b.isLt hm)
      have hnb2 : ¬ m + 1 ≤ b.val := not_le.mpr (lt_of_lt_of_le b.isLt hm1)
      simp [hnb1, hnb2]
    · let l₀ : Fin (nOf μ) := ⟨m, hm⟩
      have hl₀ : (l₀ : ℕ) = m := rfl
      rw [← hl₀, domCount_marginal, domCount_marginal, hl₀, ih, rowPattern_swapLabels_apply]
      by_cases hla : l₀ = a
      · have hm_eq : m = a.val := congrArg Fin.val hla
        rw [hla, hm_eq]
        have hlt_ab : a.val < b.val := hab
        have h1 : ¬ a.val < a.val := lt_irrefl _
        have h2 : a.val < a.val + 1 ∧ a.val + 1 ≤ b.val := ⟨Nat.lt_succ_self _, hlt_ab⟩
        simp only [Equiv.swap_apply_left, h1, false_and, and_false, ↓reduceIte, add_zero, h2,
          and_true]
        split_ifs <;> omega
      · by_cases hlb : l₀ = b
        · have hm_eq : m = b.val := congrArg Fin.val hlb
          rw [hlb, hm_eq]
          have hlt_ab : a.val < b.val := hab
          have h1 : a.val < b.val ∧ b.val ≤ b.val := ⟨hlt_ab, le_rfl⟩
          have h2 : ¬ b.val + 1 ≤ b.val := Nat.not_succ_le_self _
          simp only [Equiv.swap_apply_right, h1, and_true, h2, and_false, ↓reduceIte, add_zero]
          split_ifs <;> omega
        · have hsw : Equiv.swap a b l₀ = l₀ := Equiv.swap_apply_of_ne_of_ne hla hlb
          have hna : m ≠ a.val := fun h => hla (Fin.ext h)
          have hnb : m ≠ b.val := fun h => hlb (Fin.ext h)
          have heq_cond :
              (a.val < m ∧ m ≤ b.val) ↔ (a.val < m + 1 ∧ m + 1 ≤ b.val) := by
            omega
          rw [hsw]
          simp only [heq_cond]
          abel

/-- Whenever `a < b` and `rowPattern t b < rowPattern t a`, `swapLabels a b t` strictly dominates `t`
as a tabloid (`v ▷ t`). -/
theorem domLt_swapLabels {t : Tableau μ} {a b : Fin (nOf μ)}
    (hab : a < b) (hrow : rowPattern t b < rowPattern t a) :
    domRel (Tabloid.mk t) (Tabloid.mk (swapLabels a b t)) ∧
      Tabloid.mk t ≠ Tabloid.mk (swapLabels a b t) := by
  refine ⟨fun i m => ?_, fun heq => ?_⟩
  · simp only [tabloidRowPattern_mk, domCount_swapLabels hab hrow]
    exact Nat.le_add_right _ _
  · have hpat : rowPattern t = rowPattern (swapLabels a b t) := by
      simpa [tabloidRowPattern_mk] using congrArg tabloidRowPattern heq
    have hcnt : domCount (rowPattern t) (rowPattern t b) (a.val + 1) =
        domCount (rowPattern (swapLabels a b t)) (rowPattern t b) (a.val + 1) := by
      rw [← hpat]
    rw [domCount_swapLabels hab hrow] at hcnt
    have hcond : rowPattern t b ≤ rowPattern t b ∧ rowPattern t b < rowPattern t a ∧
        a.val < a.val + 1 ∧ a.val + 1 ≤ b.val :=
      ⟨le_rfl, hrow, Nat.lt_succ_self _, hab⟩
    rw [if_pos hcond] at hcnt
    omega

/-- Given `s ⊵ t`, `a < b`, and `rowPattern t b < rowPattern t a`, `s ⊵ swapLabels a b t` holds
if and only if the positive dominance-rectangle condition `PosDomRect s t a b` holds. -/
theorem domRel_swapLabels_le_iff {s t : Tableau μ}
    (hdom : domRel (Tabloid.mk t) (Tabloid.mk s))
    {a b : Fin (nOf μ)} (hab : a < b) (hrow : rowPattern t b < rowPattern t a) :
    domRel (Tabloid.mk (swapLabels a b t)) (Tabloid.mk s) ↔ PosDomRect s t a b := by
  constructor
  · intro hsv i hbi hia m ham hmb
    have him : domCount (rowPattern (swapLabels a b t)) i m ≤ domCount (rowPattern s) i m :=
      hsv i m
    have hc : rowPattern t b ≤ i ∧ i < rowPattern t a ∧ a.val < m ∧ m ≤ b.val :=
      ⟨hbi, hia, ham, hmb⟩
    rw [domCount_swapLabels hab hrow, if_pos hc] at him
    omega
  · intro hrect i m
    simp only [tabloidRowPattern_mk, domCount_swapLabels hab hrow]
    by_cases hc : rowPattern t b ≤ i ∧ i < rowPattern t a ∧ a.val < m ∧ m ≤ b.val
    · rw [if_pos hc]
      exact hrect i hc.1 hc.2.1 m hc.2.2.1 hc.2.2.2
    · rw [if_neg hc, add_zero]
      exact hdom i m

/-- **Raw Row-Standardness Preservation (`isRowStandard_swapLabels_of_noBetween`):**
If `t` is row-standard, `a < b`, `rowPattern t b < rowPattern t a`, and no label strictly between
`a` and `b` sits in rows `[rowPattern t b, rowPattern t a]` of `t`, then the raw swap
`swapLabels a b t = (a, b) • t` is **already row-standard**. -/
theorem isRowStandard_swapLabels_of_noBetween {t : Tableau μ} (ht : IsRowStandard t)
    {a b : Fin (nOf μ)} (hab : a < b) (hrow : rowPattern t b < rowPattern t a)
    (hnobet : NoBetweenInRows t a b) :
    IsRowStandard (swapLabels a b t) := by
  intro x y hxy_row hxy_col
  simp only [rowPattern_swapLabels_apply, colPattern_swapLabels_apply] at hxy_row hxy_col
  have hlt' : Equiv.swap a b x < Equiv.swap a b y := ht _ _ hxy_row hxy_col
  by_cases hxa : x = a
  · rw [hxa, Equiv.swap_apply_left] at hxy_row hlt'
    rw [hxa]
    by_cases hya : y = a
    · rw [hya, Equiv.swap_apply_left] at hlt'; exact absurd hlt' (lt_irrefl _)
    by_cases hyb : y = b
    · rw [hyb]; exact hab
    rw [Equiv.swap_apply_of_ne_of_ne hya hyb] at hlt'
    exact lt_trans hab hlt'
  · by_cases hxb : x = b
    · rw [hxb, Equiv.swap_apply_right] at hxy_row hlt'
      rw [hxb]
      by_cases hyb : y = b
      · rw [hyb, Equiv.swap_apply_right] at hlt'; exact absurd hlt' (lt_irrefl _)
      by_cases hya : y = a
      · rw [hya, Equiv.swap_apply_left] at hxy_row
        exact absurd hxy_row hrow.ne'
      rw [Equiv.swap_apply_of_ne_of_ne hya hyb] at hxy_row hlt'
      by_contra hnot
      have hy_lt_b : y < b := lt_of_le_of_ne (not_lt.mp hnot) hyb
      rcases hnobet y hlt' hy_lt_b with h1 | h2
      · rw [← hxy_row] at h1; exact absurd h1 (not_lt.mpr hrow.le)
      · rw [← hxy_row] at h2; exact absurd h2 (lt_irrefl _)
    · rw [Equiv.swap_apply_of_ne_of_ne hxa hxb] at hxy_row hlt'
      by_cases hya : y = a
      · rw [hya, Equiv.swap_apply_left] at hxy_row hlt'
        rw [hya]
        by_contra hnot
        have ha_lt_x : a < x := lt_of_le_of_ne (not_lt.mp hnot) (Ne.symm hxa)
        rcases hnobet x ha_lt_x hlt' with h1 | h2
        · rw [hxy_row] at h1; exact absurd h1 (lt_irrefl _)
        · rw [hxy_row] at h2; exact absurd h2 (not_lt.mpr hrow.le)
      · by_cases hyb : y = b
        · rw [hyb]
          rw [hyb, Equiv.swap_apply_right] at hlt'
          exact lt_trans hlt' hab
        · rwa [Equiv.swap_apply_of_ne_of_ne hya hyb] at hlt'

/-- Two row-standard `μ`-tableaux with the same `rowPattern` are identical (`s = t`). -/
theorem eq_of_isRowStandard_of_rowPattern_eq {s t : Tableau μ}
    (hs : IsRowStandard s) (ht : IsRowStandard t) (hpat : rowPattern s = rowPattern t) :
    s = t := by
  have hcol_card : ∀ (u : Tableau μ), IsRowStandard u → ∀ l : Fin (nOf μ),
      colPattern u l =
        (Finset.univ.filter fun l' : Fin (nOf μ) =>
          rowPattern u l' = rowPattern u l ∧ l' < l).card := by
    intro u hu l
    have hmem_l : (((u l : μ.cells) : ℕ × ℕ).1, ((u l : μ.cells) : ℕ × ℕ).2) ∈ μ := by simp
    symm
    rw [← Finset.card_range (colPattern u l)]
    refine Finset.card_bij (fun (l' : Fin (nOf μ)) _ => colPattern u l') ?_ ?_ ?_
    · intro l' hl'
      obtain ⟨-, hrow_eq, hlt⟩ := Finset.mem_filter.mp hl'
      rw [Finset.mem_range]
      by_contra hge
      rcases eq_or_lt_of_le (not_lt.mp hge) with heq_col | hlt_col
      · have heq_cell : u l = u l' := by
          apply Subtype.ext
          exact Prod.ext hrow_eq.symm heq_col
        exact absurd (u.injective heq_cell) hlt.ne'
      · exact absurd (hu l l' hrow_eq.symm hlt_col) (not_lt.mpr hlt.le)
    · intro l₁ hl₁ l₂ hl₂ heq_col
      obtain ⟨-, hrow₁, -⟩ := Finset.mem_filter.mp hl₁
      obtain ⟨-, hrow₂, -⟩ := Finset.mem_filter.mp hl₂
      apply u.injective
      apply Subtype.ext
      exact Prod.ext (hrow₁.trans hrow₂.symm) heq_col
    · intro j hj
      rw [Finset.mem_range] at hj
      have hmem_j : (rowPattern u l, j) ∈ μ :=
        μ.up_left_mem le_rfl hj.le hmem_l
      let c_j : μ.cells := ⟨(rowPattern u l, j), (YoungDiagram.mem_cells _).mpr hmem_j⟩
      refine ⟨u.symm c_j, ?_, ?_⟩
      · have hrow_cj : rowPattern u (u.symm c_j) = rowPattern u l := by
          simp [rowPattern, c_j]
        have hcol_cj : colPattern u (u.symm c_j) = j := by
          simp [colPattern, c_j]
        refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, hrow_cj, ?_⟩
        exact hu _ l hrow_cj (by rw [hcol_cj]; exact hj)
      · simp [colPattern, c_j]
  refine Equiv.ext fun l => ?_
  apply Subtype.ext
  refine Prod.ext (congrFun hpat l) ?_
  change colPattern s l = colPattern t l
  rw [hcol_card s hs l, hcol_card t ht l]
  simp only [hpat]

end SwapDominanceCalculus

/-! ## §2. Björner–Brenti Exact Inversion Cover & Left Reflection Step on `S_{n+1}` -/

section ReflectionCover

/-- Adjacent step conjugation identity for `Equiv.swap a b` when `a.val + 1 < b.val`. -/
theorem swap_eq_conj_pred {n : ℕ} (a b : Fin (n + 1)) (h : a.val + 1 < b.val) :
    let i : Fin n := ⟨b.val - 1, by omega⟩
    Equiv.swap a b =
      Equiv.swap i.castSucc i.succ * Equiv.swap a i.castSucc * Equiv.swap i.castSucc i.succ := by
  intro i
  ext x
  have hab : a ≠ b := Fin.ne_of_val_ne (by omega)
  have hai : a ≠ i.castSucc := Fin.ne_of_val_ne (by simp [i]; omega)
  have his : i.succ = b := Fin.ext (by simp [i]; omega)
  have hic : i.castSucc ≠ b := Fin.ne_of_val_ne (by simp [i]; omega)
  rw [his]
  simp only [Equiv.Perm.mul_apply, Equiv.swap_apply_def]
  split_ifs <;> simp_all

/-- Every distinct transposition `Equiv.swap a b` (`a ≠ b`) is a reflection in `permCoxeterSystem n`. -/
theorem isReflection_swap {n : ℕ} {a b : Fin (n + 1)} (hab : a ≠ b) :
    (permCoxeterSystem n).IsReflection (Equiv.swap a b) := by
  suffices ∀ (d : ℕ) (x y : Fin (n + 1)), x < y → y.val - x.val = d →
      (permCoxeterSystem n).IsReflection (Equiv.swap x y) by
    rcases lt_trichotomy a b with hlt | rfl | hgt
    · exact this (b.val - a.val) a b hlt rfl
    · exact absurd rfl hab
    · rw [Equiv.swap_comm]
      exact this (a.val - b.val) b a hgt rfl
  intro d
  induction d with
  | zero =>
    intro x y hxy hd
    have : x.val < y.val := hxy
    omega
  | succ d ih =>
    intro x y hxy hd
    have hlt_val : x.val < y.val := hxy
    rcases eq_or_lt_of_le (show x.val + 1 ≤ y.val by omega) with heq1 | hgt1
    · let i : Fin n := ⟨x.val, by omega⟩
      have hx : i.castSucc = x := rfl
      have hy : i.succ = y := Fin.ext (by simp [i]; omega)
      rw [← hx, ← hy, ← s_eq_swap, ← permCox_simple]
      exact (permCoxeterSystem n).isReflection_simple i
    · rw [swap_eq_conj_pred x y hgt1]
      let i : Fin n := ⟨y.val - 1, by omega⟩
      have hsub : i.castSucc.val - x.val = d := by simp [i]; omega
      have hxlt : x < i.castSucc := Fin.mk_lt_mk.mpr (by simp [i]; omega)
      have hiref : (permCoxeterSystem n).IsReflection (Equiv.swap x i.castSucc) :=
        ih x i.castSucc hxlt hsub
      have hsimp : Equiv.swap i.castSucc i.succ = (permCoxeterSystem n).simple i := by
        rw [permCox_simple, s_eq_swap]
      rw [hsimp]
      have hinv : ((permCoxeterSystem n).simple i)⁻¹ = (permCoxeterSystem n).simple i :=
        CoxeterSystem.inv_simple _ i
      have hc := hiref.conj ((permCoxeterSystem n).simple i)
      rw [hinv] at hc
      simpa only [mul_assoc] using hc

/-- Auxiliary pair involution matching inversions of `Equiv.swap a b * w` with
`(invSet w).erase (x₁, x₂)` when `x₁ < x₂`. -/
def swapInvPair {m : ℕ} (x₁ x₂ : Fin m) (p : Fin m × Fin m) : Fin m × Fin m :=
  if p.1 < x₁ then (p.1, Equiv.swap x₁ x₂ p.2)
  else if x₂ < p.2 then (Equiv.swap x₁ x₂ p.1, p.2)
  else p

/-- `swapInvPair x₁ x₂` is an involution whenever `x₁ < x₂`. -/
theorem swapInvPair_involutive {m : ℕ} {x₁ x₂ : Fin m} (hx : x₁ < x₂)
    (p : Fin m × Fin m) :
    swapInvPair x₁ x₂ (swapInvPair x₁ x₂ p) = p := by
  rcases p with ⟨p₁, p₂⟩
  unfold swapInvPair
  by_cases h1 : p₁ < x₁
  · simp [h1]
  · rw [if_neg h1]
    by_cases h2 : x₂ < p₂
    · rw [if_pos h2]
      have hn1 : ¬ Equiv.swap x₁ x₂ p₁ < x₁ := by
        by_cases hp1 : p₁ = x₁
        · subst hp1; simp [not_lt.mpr hx.le]
        by_cases hp2 : p₁ = x₂
        · subst hp2; simp
        simp [Equiv.swap_apply_of_ne_of_ne hp1 hp2, h1]
      simp [hn1, h2]
    · simp [h1, h2]

/-- **Björner–Brenti Proposition 2.1.4 (`invCount_swap_mul_add_one`):**
If `x₁ < x₂` in `Fin m`, `w x₂ < w x₁`, and no intermediate position `x₁ < z < x₂` has
`w x₂ < w z < w x₁`, then left-multiplying `w` by `Equiv.swap (w x₂) (w x₁)` decreases the
inversion count by **exactly `1`**. -/
theorem invCount_swap_mul_add_one {m : ℕ} (w : Perm (Fin m)) {x₁ x₂ : Fin m}
    (hx : x₁ < x₂) (hw : w x₂ < w x₁)
    (hnobet : ∀ z : Fin m, x₁ < z → z < x₂ → ¬ (w x₂ < w z ∧ w z < w x₁)) :
    invCount (Equiv.swap (w x₂) (w x₁) * w) + 1 = invCount w := by
  set a := w x₂
  set b := w x₁
  set w' := Equiv.swap a b * w
  have hw'_x1 : w' x₁ = a := by simp [w', a, b]
  have hw'_x2 : w' x₂ = b := by simp [w', a, b]
  have hw'_other : ∀ z : Fin m, z ≠ x₁ → z ≠ x₂ → w' z = w z := by
    intro z hz1 hz2
    have hza : w z ≠ a := fun h => hz2 (w.injective h)
    have hzb : w z ≠ b := fun h => hz1 (w.injective h)
    simp [w', Equiv.Perm.mul_apply, Equiv.swap_apply_of_ne_of_ne hza hzb]
  have hmem_top : (x₁, x₂) ∈ invSet w := mem_invSet.mpr ⟨hx, hw⟩
  have hcard_eq : (invSet w').card = ((invSet w).erase (x₁, x₂)).card := by
    refine Finset.card_bij (fun p _ => swapInvPair x₁ x₂ p) ?_ ?_ ?_
    · rintro ⟨p₁, p₂⟩ hp
      try dsimp only
      rw [mem_invSet] at hp
      obtain ⟨hp12, hinv⟩ := hp
      rw [Finset.mem_erase, mem_invSet]
      unfold swapInvPair
      by_cases h1 : p₁ < x₁
      · rw [if_pos h1]
        have hp1_ne1 : p₁ ≠ x₁ := h1.ne
        have hp1_ne2 : p₁ ≠ x₂ := (h1.trans hx).ne
        have hne_pair : (p₁, Equiv.swap x₁ x₂ p₂) ≠ (x₁, x₂) := fun h => hp1_ne1 (Prod.mk.inj h).1
        refine ⟨hne_pair, ?_⟩
        rw [hw'_other p₁ hp1_ne1 hp1_ne2] at hinv
        by_cases hp2_1 : p₂ = x₁
        · rw [hp2_1, hw'_x1] at hinv; rw [hp2_1]; simp [h1.trans hx, hinv, a]
        by_cases hp2_2 : p₂ = x₂
        · rw [hp2_2, hw'_x2] at hinv; rw [hp2_2]; simp [h1, hinv, b]
        rw [Equiv.swap_apply_of_ne_of_ne hp2_1 hp2_2]
        rw [hw'_other p₂ hp2_1 hp2_2] at hinv
        exact ⟨hp12, hinv⟩
      · rw [if_neg h1]
        by_cases h2 : x₂ < p₂
        · rw [if_pos h2]
          have hp2_ne2 : p₂ ≠ x₂ := h2.ne'
          have hp2_ne1 : p₂ ≠ x₁ := (hx.trans h2).ne'
          have hne_pair : (Equiv.swap x₁ x₂ p₁, p₂) ≠ (x₁, x₂) :=
            fun h => hp2_ne2 (Prod.mk.inj h).2
          refine ⟨hne_pair, ?_⟩
          rw [hw'_other p₂ hp2_ne1 hp2_ne2] at hinv
          by_cases hp1_1 : p₁ = x₁
          · rw [hp1_1, hw'_x1] at hinv; rw [hp1_1]; simp [h2, hinv, a]
          by_cases hp1_2 : p₁ = x₂
          · rw [hp1_2, hw'_x2] at hinv; rw [hp1_2]; simp [hx.trans h2, hinv, b]
          rw [Equiv.swap_apply_of_ne_of_ne hp1_1 hp1_2]
          rw [hw'_other p₁ hp1_1 hp1_2] at hinv
          exact ⟨hp12, hinv⟩
        · rw [if_neg h2]
          have hx1_le : x₁ ≤ p₁ := not_lt.mp h1
          have hp2_le : p₂ ≤ x₂ := not_lt.mp h2
          rcases eq_or_lt_of_le hx1_le with hx1_eq | hx1_lt
          · rw [← hx1_eq] at hp12 hinv ⊢
            rcases eq_or_lt_of_le hp2_le with hp2_eq | hp2_lt
            · rw [hp2_eq, hw'_x1, hw'_x2] at hinv
              exact absurd hinv (not_lt.mpr hw.le)
            · have hne_pair : (x₁, p₂) ≠ (x₁, x₂) := fun h => hp2_lt.ne (Prod.mk.inj h).2
              have hp2_ne1 : p₂ ≠ x₁ := hp12.ne'
              have hp2_ne2 : p₂ ≠ x₂ := hp2_lt.ne
              rw [hw'_x1, hw'_other p₂ hp2_ne1 hp2_ne2] at hinv
              exact ⟨hne_pair, hp12, lt_trans hinv hw⟩
          · rcases eq_or_lt_of_le hp2_le with hp2_eq | hp2_lt
            · rw [hp2_eq] at hp12 hinv ⊢
              have hne_pair : (p₁, x₂) ≠ (x₁, x₂) := fun h => hx1_lt.ne' (Prod.mk.inj h).1
              have hp1_ne1 : p₁ ≠ x₁ := hx1_lt.ne'
              have hp1_ne2 : p₁ ≠ x₂ := hp12.ne
              rw [hw'_x2, hw'_other p₁ hp1_ne1 hp1_ne2] at hinv
              exact ⟨hne_pair, hp12, lt_trans hw hinv⟩
            · have hne_pair : (p₁, p₂) ≠ (x₁, x₂) := fun h => hx1_lt.ne' (Prod.mk.inj h).1
              rw [hw'_other p₁ hx1_lt.ne' (hp12.trans hp2_lt).ne,
                hw'_other p₂ (hx1_lt.trans hp12).ne' hp2_lt.ne] at hinv
              exact ⟨hne_pair, hp12, hinv⟩
    · intro p _ q _ hpq
      have := congrArg (swapInvPair x₁ x₂) hpq
      rwa [swapInvPair_involutive hx, swapInvPair_involutive hx] at this
    · intro q hq
      refine ⟨swapInvPair x₁ x₂ q, ?_, swapInvPair_involutive hx q⟩
      rcases q with ⟨q₁, q₂⟩
      rw [Finset.mem_erase, mem_invSet] at hq
      obtain ⟨hq_ne, hq12, hq_inv⟩ := hq
      unfold swapInvPair
      dsimp only
      by_cases h1 : q₁ < x₁
      · rw [if_pos h1, mem_invSet]
        dsimp only
        have hq1_ne1 : q₁ ≠ x₁ := h1.ne
        have hq1_ne2 : q₁ ≠ x₂ := (h1.trans hx).ne
        rw [hw'_other q₁ hq1_ne1 hq1_ne2]
        by_cases hq2_1 : q₂ = x₁
        · rw [hq2_1] at hq_inv ⊢
          rw [Equiv.swap_apply_left, hw'_x2]
          exact ⟨h1.trans hx, hq_inv⟩
        by_cases hq2_2 : q₂ = x₂
        · rw [hq2_2] at hq_inv ⊢
          rw [Equiv.swap_apply_right, hw'_x1]
          exact ⟨h1, hq_inv⟩
        simp [Equiv.swap_apply_of_ne_of_ne hq2_1 hq2_2, hw'_other q₂ hq2_1 hq2_2, hq12, hq_inv]
      · rw [if_neg h1]
        by_cases h2 : x₂ < q₂
        · rw [if_pos h2, mem_invSet]
          dsimp only
          have hq2_ne2 : q₂ ≠ x₂ := h2.ne'
          have hq2_ne1 : q₂ ≠ x₁ := (hx.trans h2).ne'
          rw [hw'_other q₂ hq2_ne1 hq2_ne2]
          by_cases hq1_1 : q₁ = x₁
          · rw [hq1_1] at hq_inv ⊢
            rw [Equiv.swap_apply_left, hw'_x2]
            exact ⟨h2, hq_inv⟩
          by_cases hq1_2 : q₁ = x₂
          · rw [hq1_2] at hq_inv ⊢
            rw [Equiv.swap_apply_right, hw'_x1]
            exact ⟨hx.trans h2, hq_inv⟩
          simp [Equiv.swap_apply_of_ne_of_ne hq1_1 hq1_2, hw'_other q₁ hq1_1 hq1_2, hq12, hq_inv]
        · rw [if_neg h2, mem_invSet]
          have hx1_le : x₁ ≤ q₁ := not_lt.mp h1
          have hq2_le : q₂ ≤ x₂ := not_lt.mp h2
          rcases eq_or_lt_of_le hx1_le with hx1_eq | hx1_lt
          · rw [← hx1_eq] at hq_ne hq12 hq_inv ⊢
            rcases eq_or_lt_of_le hq2_le with hq2_eq | hq2_lt
            · rw [hq2_eq] at hq_ne; exact absurd rfl hq_ne
            · have hq2_ne1 : q₂ ≠ x₁ := hq12.ne'
              have hq2_ne2 : q₂ ≠ x₂ := hq2_lt.ne
              rw [hw'_x1, hw'_other q₂ hq2_ne1 hq2_ne2]
              refine ⟨hq12, ?_⟩
              have hnot_mid := hnobet q₂ hq12 hq2_lt
              have hne_a : w q₂ ≠ a := fun h => hq2_ne2 (w.injective h)
              by_contra hge
              have ha_lt : a < w q₂ := lt_of_le_of_ne (not_lt.mp hge) hne_a.symm
              exact hnot_mid ⟨ha_lt, hq_inv⟩
          · rcases eq_or_lt_of_le hq2_le with hq2_eq | hq2_lt
            · rw [hq2_eq] at hq12 hq_inv ⊢
              have hq1_ne1 : q₁ ≠ x₁ := hx1_lt.ne'
              have hq1_ne2 : q₁ ≠ x₂ := hq12.ne
              rw [hw'_x2, hw'_other q₁ hq1_ne1 hq1_ne2]
              refine ⟨hq12, ?_⟩
              have hnot_mid := hnobet q₁ hx1_lt hq12
              have hne_b : w q₁ ≠ b := fun h => hq1_ne1 (w.injective h)
              by_contra hle
              have hlt_b : w q₁ < b := lt_of_le_of_ne (not_lt.mp hle) hne_b
              exact hnot_mid ⟨hq_inv, hlt_b⟩
            · rw [hw'_other q₁ hx1_lt.ne' (hq12.trans hq2_lt).ne,
                hw'_other q₂ (hx1_lt.trans hq12).ne' hq2_lt.ne]
              exact ⟨hq12, hq_inv⟩
  unfold invCount
  rw [hcard_eq]
  exact Finset.card_erase_add_one hmem_top

/-- `d(t)` transports `t`'s row pattern back to `refTab μ`'s row pattern. -/
theorem rowPattern_dOf_eq {μ : YoungDiagram} (t : Tableau μ) (x : Fin (nOf μ)) :
    rowPattern t (dOf t x) = rowPattern (refTab μ) x := by
  simp [rowPattern, dOf_apply]

/-- Row indices of `refTab μ` are monotone along `Fin (nOf μ)` (since `refTab μ` is
row-superstandard). -/
theorem rowPattern_refTab_mono {μ : YoungDiagram} {x y : Fin (nOf μ)} (h : x ≤ y) :
    rowPattern (refTab μ) x ≤ rowPattern (refTab μ) y := by
  have val_eq : ∀ z : Fin (nOf μ),
      (z : ℕ) = QOU.BraidKnot.rowPrefix μ (rowPattern (refTab μ) z) +
        colPattern (refTab μ) z := by
    intro z
    set c : μ.cells := refTab μ z with hc
    have hmem : (((c : ℕ × ℕ).1, (c : ℕ × ℕ).2) : ℕ × ℕ) ∈ μ := by simp
    have hcell :
        (⟨((c : ℕ × ℕ).1, (c : ℕ × ℕ).2), (YoungDiagram.mem_cells _).2 hmem⟩ : μ.cells) = c := by
      apply Subtype.ext; simp
    have hv := refTab_symm_apply (μ := μ) hmem
    rw [hcell, hc, Equiv.symm_apply_apply] at hv
    exact hv
  have col_lt : ∀ z : Fin (nOf μ),
      colPattern (refTab μ) z < μ.rowLen (rowPattern (refTab μ) z) := by
    intro z
    set c : μ.cells := refTab μ z
    have hmem : (((c : ℕ × ℕ).1, (c : ℕ × ℕ).2) : ℕ × ℕ) ∈ μ := by simp
    exact YoungDiagram.mem_iff_lt_rowLen.mp hmem
  by_contra hgt
  have hlt : rowPattern (refTab μ) y < rowPattern (refTab μ) x := not_le.mp hgt
  have hmono := QOU.BraidKnot.rowPrefix_mono μ (Nat.succ_le_of_lt hlt)
  rw [QOU.BraidKnot.rowPrefix_succ] at hmono
  have hx := val_eq x
  have hy := val_eq y
  have hcy := col_lt y
  have hxy : (x : ℕ) ≤ (y : ℕ) := h
  omega

/-- Strict row increase in `refTab μ` implies strict label increase in `Fin (nOf μ)`. -/
theorem lt_of_rowPattern_refTab_lt {μ : YoungDiagram} {x y : Fin (nOf μ)}
    (h : rowPattern (refTab μ) x < rowPattern (refTab μ) y) : x < y := by
  by_contra hge
  exact absurd (rowPattern_refTab_mono (not_lt.mp hge)) (not_le.mpr h)

/-- **Exact Coxeter Length Cover & Left Reflection Step (`leftReflStep_dOf_swapLabels`):**
Whenever `a < b`, `rowPattern t b < rowPattern t a`, and `NoBetweenInRows t a b`, swapping `a` and
`b` in `t` decreases `ℓ(d(t))` by **exactly `1`** and forms a `LeftReflStep` in `S_{n+1}`. -/
theorem length_and_leftReflStep_swapLabels {μ : YoungDiagram} {n : ℕ}
    (hn : nOf μ = n + 1) (t : Tableau μ) {a b : Fin (nOf μ)}
    (hab : a < b) (hrow : rowPattern t b < rowPattern t a)
    (hnobet : NoBetweenInRows t a b) :
    (permCoxeterSystem n).length (toFinSucc hn (dOf (swapLabels a b t))) + 1 =
        (permCoxeterSystem n).length (toFinSucc hn (dOf t)) ∧
      LeftReflStep (permCoxeterSystem n)
        (toFinSucc hn (dOf (swapLabels a b t)))
        (toFinSucc hn (dOf t)) := by
  let e := finCongr hn
  set w : Perm (Fin (n + 1)) := toFinSucc hn (dOf t)
  let x₁₀ : Fin (nOf μ) := (dOf t).symm b
  let x₂₀ : Fin (nOf μ) := (dOf t).symm a
  have hx10_row : rowPattern (refTab μ) x₁₀ = rowPattern t b := by
    rw [← rowPattern_dOf_eq t x₁₀, Equiv.apply_symm_apply]
  have hx20_row : rowPattern (refTab μ) x₂₀ = rowPattern t a := by
    rw [← rowPattern_dOf_eq t x₂₀, Equiv.apply_symm_apply]
  have hx0_lt : x₁₀ < x₂₀ :=
    lt_of_rowPattern_refTab_lt (by rw [hx10_row, hx20_row]; exact hrow)
  let x₁ : Fin (n + 1) := e x₁₀
  let x₂ : Fin (n + 1) := e x₂₀
  have hx_lt : x₁ < x₂ := by
    show (e x₁₀ : ℕ) < (e x₂₀ : ℕ)
    simpa [e] using hx0_lt
  have hwx1 : w x₁ = e b := by
    change e (dOf t (e.symm (e x₁₀))) = e b
    rw [e.symm_apply_apply, Equiv.apply_symm_apply]
  have hwx2 : w x₂ = e a := by
    change e (dOf t (e.symm (e x₂₀))) = e a
    rw [e.symm_apply_apply, Equiv.apply_symm_apply]
  have hw_lt : w x₂ < w x₁ := by
    rw [hwx1, hwx2]
    show (e a : ℕ) < (e b : ℕ)
    simpa [e] using hab
  have hno_mid_w : ∀ z : Fin (n + 1), x₁ < z → z < x₂ → ¬ (w x₂ < w z ∧ w z < w x₁) := by
    intro z hz1 hz2 ⟨h1, h2⟩
    rw [hwx2] at h1
    rw [hwx1] at h2
    let z₀ : Fin (nOf μ) := e.symm z
    have hz0_1 : x₁₀ < z₀ := by
      show (x₁₀ : ℕ) < (e.symm z : ℕ)
      simpa [e, x₁, z₀, Fin.lt_iff_val_lt_val] using hz1
    have hz0_2 : z₀ < x₂₀ := by
      show (e.symm z : ℕ) < (x₂₀ : ℕ)
      simpa [e, x₂, z₀, Fin.lt_iff_val_lt_val] using hz2
    have hwz : w z = e (dOf t z₀) := rfl
    rw [hwz] at h1 h2
    have hc1 : a < dOf t z₀ := by
      show (a : ℕ) < (dOf t z₀ : ℕ)
      simpa [e] using h1
    have hc2 : dOf t z₀ < b := by
      show (dOf t z₀ : ℕ) < (b : ℕ)
      simpa [e] using h2
    have hrow_low : rowPattern t b ≤ rowPattern t (dOf t z₀) := by
      rw [← hx10_row, rowPattern_dOf_eq]
      exact rowPattern_refTab_mono hz0_1.le
    have hrow_high : rowPattern t (dOf t z₀) ≤ rowPattern t a := by
      rw [← hx20_row, rowPattern_dOf_eq]
      exact rowPattern_refTab_mono hz0_2.le
    rcases hnobet (dOf t z₀) hc1 hc2 with hlt | hgt
    · exact absurd hlt (not_lt.mpr hrow_low)
    · exact absurd hgt (not_lt.mpr hrow_high)
  have hswap_congr : toFinSucc hn (Equiv.swap a b) = Equiv.swap (e a) (e b) := by
    refine Equiv.ext fun y => ?_
    change e (Equiv.swap a b (e.symm y)) = Equiv.swap (e a) (e b) y
    by_cases hya : e.symm y = a
    · have hy : y = e a := by rw [← hya, e.apply_symm_apply]
      rw [hya, hy, Equiv.swap_apply_left, Equiv.swap_apply_left]
    · by_cases hyb : e.symm y = b
      · have hy : y = e b := by rw [← hyb, e.apply_symm_apply]
        rw [hyb, hy, Equiv.swap_apply_right, Equiv.swap_apply_right]
      · have hya' : y ≠ e a := fun h => hya (by rw [h, e.symm_apply_apply])
        have hyb' : y ≠ e b := fun h => hyb (by rw [h, e.symm_apply_apply])
        rw [Equiv.swap_apply_of_ne_of_ne hya hyb, Equiv.swap_apply_of_ne_of_ne hya' hyb',
          e.apply_symm_apply]
  have hd_swap :
      toFinSucc hn (dOf (swapLabels a b t)) = Equiv.swap (w x₂) (w x₁) * w := by
    rw [dOf_swapLabels, toFinSucc_mul, hswap_congr, hwx2, hwx1]
  have hlen :
      (permCoxeterSystem n).length (toFinSucc hn (dOf (swapLabels a b t))) + 1 =
        (permCoxeterSystem n).length w := by
    rw [hd_swap, length_eq_invCount, length_eq_invCount]
    exact invCount_swap_mul_add_one w hx_lt hw_lt hno_mid_w
  refine ⟨hlen, ?_⟩
  refine ⟨Equiv.swap (w x₂) (w x₁), isReflection_swap hw_lt.ne, ?_, by omega⟩
  rw [hd_swap, ← mul_assoc, Equiv.swap_mul_self, one_mul]

end ReflectionCover

/-! ## §3. The Repaired Selection Rule (`topFirstZeroShrink`) & Its `100%` Correctness Proof -/

section RepairedSelectionRule

variable {μ : YoungDiagram}

/-- Loop invariant for the repaired top-row first-zero shrinking algorithm on `s ▷ t` at the
least differing row cut `r`. -/
structure ActivePair (s t : Tableau μ) (r : ℕ) (a b : Fin (nOf μ)) : Prop where
  lt_ab : a < b
  row_b : rowPattern t b = r
  lt_row_a : r < rowPattern t a
  top_pos : ∀ m : ℕ, a.val < m → m ≤ b.val →
    domCount (rowPattern t) r m < domCount (rowPattern s) r m
  left_pos : ∀ i : ℕ, r ≤ i → i < rowPattern t a →
    domCount (rowPattern t) i (a.val + 1) < domCount (rowPattern s) i (a.val + 1)

/-- Horizontal propagation lemma: whenever no label strictly between `a` and `u` sits in rows
`[r, rowPattern t a]` of `t` (and rows `< r` of `s` and `t` agree), strict dominance at `a.val + 1`
propagates across `(a.val, u]` for every row `i ∈ [r, rowPattern t a)`. -/
theorem propagate_domCount_across_gap {s t : Tableau μ} {r : ℕ}
    (hagree_lt : ∀ x : Fin (nOf μ), rowPattern t x < r ↔ rowPattern s x < r)
    {a : Fin (nOf μ)} {i : ℕ} (hri : r ≤ i) (hia : i < rowPattern t a)
    (hstart : domCount (rowPattern t) i (a.val + 1) < domCount (rowPattern s) i (a.val + 1))
    {u : ℕ} (hu_le : u ≤ nOf μ) (hau : a.val < u)
    (hnobet : ∀ x : Fin (nOf μ), a.val < x.val → x.val < u →
      rowPattern t x < r ∨ rowPattern t a < rowPattern t x) :
    domCount (rowPattern t) i u < domCount (rowPattern s) i u := by
  obtain ⟨k, rfl⟩ : ∃ k : ℕ, u = a.val + 1 + k := ⟨u - (a.val + 1), by omega⟩
  induction k with
  | zero => simpa using hstart
  | succ k ih =>
    have hk_le : a.val + 1 + k ≤ nOf μ := by omega
    have hk_lt : a.val < a.val + 1 + k := by omega
    have hprev := ih hk_le hk_lt (fun x hx1 hx2 => hnobet x hx1 (by omega))
    let x : Fin (nOf μ) := ⟨a.val + 1 + k, by omega⟩
    have hx_val : (x : ℕ) = a.val + 1 + k := rfl
    have hstep : a.val + 1 + (k + 1) = (x : ℕ) + 1 := by omega
    rw [hstep, domCount_marginal, domCount_marginal, hx_val]
    rcases hnobet x (by simp [x]; omega) (by simp [x]) with hlt_r | hgt_a
    · have hs_lt_r : rowPattern s x < r := (hagree_lt x).mp hlt_r
      rw [if_pos (le_trans hlt_r.le hri), if_pos (le_trans hs_lt_r.le hri)]
      omega
    · have hnot_le : ¬ rowPattern t x ≤ i := not_le.mpr (lt_trans hia hgt_a)
      rw [if_neg hnot_le]
      omega

/-- One width-shrinking step at the **minimum** intermediate label `c ∈ (a, b)` with
`r ≤ rowPattern t c ≤ rowPattern t a` preserves `ActivePair` while strictly decreasing `b.val - a.val`. -/
theorem activePair_shrink_min {s t : Tableau μ} {r : ℕ}
    (hagree_lt : ∀ x : Fin (nOf μ), rowPattern t x < r ↔ rowPattern s x < r)
    {a b : Fin (nOf μ)} (hact : ActivePair s t r a b)
    {c : Fin (nOf μ)} (hac : a < c) (hcb : c < b)
    (hrc : r ≤ rowPattern t c) (hca : rowPattern t c ≤ rowPattern t a)
    (hc_min : ∀ x : Fin (nOf μ), a < x → x < c →
      rowPattern t x < r ∨ rowPattern t a < rowPattern t x) :
    if rowPattern t c = r then ActivePair s t r a c else ActivePair s t r c b := by
  by_cases hcr : rowPattern t c = r
  · rw [if_pos hcr]
    exact
      { lt_ab := hac
        row_b := hcr
        lt_row_a := hact.lt_row_a
        top_pos := fun m ham hmc => hact.top_pos m ham (le_trans hmc (le_of_lt hcb))
        left_pos := hact.left_pos }
  · rw [if_neg hcr]
    have hlt_rc : r < rowPattern t c := lt_of_le_of_ne hrc (Ne.symm hcr)
    refine
      { lt_ab := hcb
        row_b := hact.row_b
        lt_row_a := hlt_rc
        top_pos := fun m hcm hmb => hact.top_pos m (lt_trans hac hcm) hmb
        left_pos := fun i hri hic => ?_ }
    have hia : i < rowPattern t a := lt_of_lt_of_le hic hca
    have h_at_c : domCount (rowPattern t) i c.val < domCount (rowPattern s) i c.val :=
      propagate_domCount_across_gap hagree_lt hri hia (hact.left_pos i hri hia)
        c.isLt.le hac (fun x hx1 hx2 => hc_min x hx1 hx2)
    rw [domCount_marginal, domCount_marginal, if_neg (not_le.mpr hic)]
    omega

/-- Computable finite width-shrinking recursion turning any `(a, b)` into an intermediate-free pair. -/
def shrinkPair (t : Tableau μ) (r : ℕ) (a b : Fin (nOf μ)) : Fin (nOf μ) × Fin (nOf μ) :=
  let mids := Finset.univ.filter fun x : Fin (nOf μ) =>
    a < x ∧ x < b ∧ r ≤ rowPattern t x ∧ rowPattern t x ≤ rowPattern t a
  if hne : mids.Nonempty then
    let c := mids.min' hne
    have hmem : a < c ∧ c < b ∧ r ≤ rowPattern t c ∧ rowPattern t c ≤ rowPattern t a :=
      (Finset.mem_filter.mp (Finset.min'_mem mids hne)).2
    have _hdec1 : c.val - a.val < b.val - a.val := by
      have : a.val < c.val := hmem.1
      have : c.val < b.val := hmem.2.1
      omega
    have _hdec2 : b.val - c.val < b.val - a.val := by
      have : a.val < c.val := hmem.1
      have : c.val < b.val := hmem.2.1
      omega
    if rowPattern t c = r then
      shrinkPair t r a c
    else
      shrinkPair t r c b
  else
    (a, b)
termination_by b.val - a.val

/-- `shrinkPair` preserves `ActivePair` and terminates at an intermediate-free positive-rectangle
pair `(a', b')`. -/
theorem shrinkPair_spec {s t : Tableau μ} {r : ℕ}
    (hagree_lt : ∀ x : Fin (nOf μ), rowPattern t x < r ↔ rowPattern s x < r) :
    ∀ (d : ℕ) (a b : Fin (nOf μ)), b.val - a.val = d → ActivePair s t r a b →
      let p := shrinkPair t r a b
      p.1 < p.2 ∧
        rowPattern t p.2 = r ∧
        r < rowPattern t p.1 ∧
        NoBetweenInRows t p.1 p.2 ∧
        PosDomRect s t p.1 p.2 := by
  intro d
  induction d using Nat.strong_induction_on with
  | _ d ih =>
    intro a b hd hact
    rw [shrinkPair]
    set mids := Finset.univ.filter fun x : Fin (nOf μ) =>
      a < x ∧ x < b ∧ r ≤ rowPattern t x ∧ rowPattern t x ≤ rowPattern t a
    by_cases hne : mids.Nonempty
    · rw [dif_pos hne]
      let c := mids.min' hne
      have hmem : a < c ∧ c < b ∧ r ≤ rowPattern t c ∧ rowPattern t c ≤ rowPattern t a :=
        (Finset.mem_filter.mp (Finset.min'_mem mids hne)).2
      have hc_min : ∀ x : Fin (nOf μ), a < x → x < c →
          rowPattern t x < r ∨ rowPattern t a < rowPattern t x := by
        intro x hax hxc
        by_contra hmid
        push_neg at hmid
        have hx_in : x ∈ mids :=
          Finset.mem_filter.mpr ⟨Finset.mem_univ _, hax, lt_trans hxc hmem.2.1, hmid.1, hmid.2⟩
        exact absurd (Finset.min'_le mids x hx_in) (not_le.mpr hxc)
      have hstep := activePair_shrink_min hagree_lt hact hmem.1 hmem.2.1 hmem.2.2.1 hmem.2.2.2 hc_min
      have hac_val : a.val < c.val := hmem.1
      have hcb_val : c.val < b.val := hmem.2.1
      by_cases hcr : rowPattern t c = r
      · rw [if_pos hcr] at hstep ⊢
        exact ih (c.val - a.val) (by omega) a c rfl hstep
      · rw [if_neg hcr] at hstep ⊢
        exact ih (b.val - c.val) (by omega) c b rfl hstep
    · rw [dif_neg hne]
      have hnobet : NoBetweenInRows t a b := by
        intro x hax hxb
        rw [hact.row_b]
        by_contra hmid
        push_neg at hmid
        exact hne ⟨x, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hax, hxb, hmid.1, hmid.2⟩⟩
      refine ⟨hact.lt_ab, hact.row_b, hact.lt_row_a, hnobet, ?_⟩
      intro i hbi hia m ham hmb
      rw [hact.row_b] at hbi
      exact propagate_domCount_across_gap hagree_lt hbi hia (hact.left_pos i hbi hia)
        (le_trans hmb b.isLt.le) ham (fun x hx1 hx2 => by
          have h := hnobet x (Fin.lt_def.mpr hx1) (Fin.lt_def.mpr (lt_of_lt_of_le hx2 hmb))
          rwa [hact.row_b] at h)

/-- Construction of the initial `(r, a₀, b₀)` triple from any strict dominance pair `s ▷ t`
(`domRel ⟦t⟧ ⟦s⟧` and `⟦t⟧ ≠ ⟦s⟧`): `r` is the least differing row cut, `a₀` is Mathas's least
surplus label at row `r`, and `b₀` is the least label returning the row-`r` surplus to `0`. -/
theorem exists_initial_activePair {s t : Tableau μ}
    (hdom : domRel (Tabloid.mk t) (Tabloid.mk s))
    (hne : Tabloid.mk t ≠ Tabloid.mk s) :
    ∃ (r : ℕ) (a₀ b₀ : Fin (nOf μ)),
      (∀ x : Fin (nOf μ), rowPattern t x < r ↔ rowPattern s x < r) ∧
        ActivePair s t r a₀ b₀ := by
  have hnot_rev : ¬ domRel (Tabloid.mk s) (Tabloid.mk t) :=
    fun hrev => hne (domRel_antisymm _ _ hdom hrev)
  have hex_i : ∃ i : ℕ, ∃ m : ℕ,
      domCount (rowPattern t) i m < domCount (rowPattern s) i m := by
    by_contra hall
    push_neg at hall
    exact hnot_rev fun i m => by simpa [tabloidRowPattern_mk] using hall i m
  letI : DecidablePred (fun i : ℕ => ∃ m : ℕ,
      domCount (rowPattern t) i m < domCount (rowPattern s) i m) := fun i =>
    decidable_of_iff (∃ m ∈ Finset.range (nOf μ),
      domCount (rowPattern t) i m < domCount (rowPattern s) i m)
      ⟨fun ⟨m, _, hm⟩ => ⟨m, hm⟩, fun ⟨m, hm⟩ => ⟨m, Finset.mem_range.mpr (by
        by_contra hge
        rw [domCount_sat_m _ i m (not_lt.mp hge), domCount_sat_m _ i m (not_lt.mp hge),
          domCount_rowPattern_nOf, domCount_rowPattern_nOf] at hm
        exact lt_irrefl _ hm), hm⟩⟩
  let r : ℕ := Nat.find hex_i
  have hr_min : ∀ i < r, ∀ m : ℕ,
      domCount (rowPattern t) i m = domCount (rowPattern s) i m := by
    intro i hi m
    have hge : domCount (rowPattern s) i m ≤ domCount (rowPattern t) i m := by
      have hnot := Nat.find_min hex_i hi
      push_neg at hnot
      exact hnot m
    exact le_antisymm (hdom i m) hge
  have hagree_lt : ∀ x : Fin (nOf μ), rowPattern t x < r ↔ rowPattern s x < r := by
    intro x
    rcases Nat.eq_zero_or_pos r with hr0 | hr_pos
    · simp [hr0]
    · have he1 := domCount_marginal (rowPattern t) (r - 1) x
      have he2 := domCount_marginal (rowPattern s) (r - 1) x
      rw [hr_min (r - 1) (by omega) ((x : ℕ) + 1), hr_min (r - 1) (by omega) (x : ℕ)] at he1
      rw [he2] at he1
      have hind := Nat.add_left_cancel he1
      have hle_iff : rowPattern t x ≤ r - 1 ↔ rowPattern s x ≤ r - 1 := by
        by_cases h1 : rowPattern t x ≤ r - 1 <;> by_cases h2 : rowPattern s x ≤ r - 1 <;>
          simp [h1, h2] at hind ⊢
      omega
  have hex_a : ∃ x : ℕ, x < nOf μ ∧
      domCount (rowPattern t) r (x + 1) < domCount (rowPattern s) r (x + 1) := by
    obtain ⟨m, hm⟩ := Nat.find_spec hex_i
    have hm_pos : 0 < m := by
      by_contra hm0
      obtain rfl : m = 0 := by omega
      simp at hm
    have hm_lt : m < nOf μ := by
      by_contra hge
      rw [domCount_sat_m _ r m (not_lt.mp hge), domCount_sat_m _ r m (not_lt.mp hge),
        domCount_rowPattern_nOf, domCount_rowPattern_nOf] at hm
      exact lt_irrefl _ hm
    exact ⟨m - 1, by omega, by rwa [show m - 1 + 1 = m by omega]⟩
  let x₀ : ℕ := Nat.find hex_a
  let a₀ : Fin (nOf μ) := ⟨x₀, (Nat.find_spec hex_a).1⟩
  have ha0_lt : domCount (rowPattern t) r (a₀.val + 1) < domCount (rowPattern s) r (a₀.val + 1) :=
    (Nat.find_spec hex_a).2
  have ha0_eq : domCount (rowPattern t) r a₀.val = domCount (rowPattern s) r a₀.val := by
    rcases Nat.eq_zero_or_pos x₀ with hx0 | hx0
    · simp [a₀, hx0]
    · have hnot := Nat.find_min hex_a (m := x₀ - 1) (by omega)
      have hlt_n : x₀ - 1 < nOf μ := lt_trans (by omega) (Nat.find_spec hex_a).1
      have hge : domCount (rowPattern s) r x₀ ≤ domCount (rowPattern t) r x₀ := by
        have := not_lt.mp fun hc => hnot ⟨hlt_n, hc⟩
        rwa [show x₀ - 1 + 1 = x₀ by omega] at this
      exact le_antisymm (hdom r x₀) hge
  have ha0_rows : rowPattern s a₀ ≤ r ∧ r < rowPattern t a₀ := by
    have ht_m := domCount_marginal (rowPattern t) r a₀
    have hs_m := domCount_marginal (rowPattern s) r a₀
    rw [ht_m, hs_m, ha0_eq] at ha0_lt
    split_ifs at ha0_lt with h1 h2 <;> omega
  have hex_b : ∃ y : ℕ, a₀.val < y ∧ y < nOf μ ∧
      domCount (rowPattern t) r (y + 1) = domCount (rowPattern s) r (y + 1) := by
    have ha0_not_last : a₀.val + 1 < nOf μ := by
      by_contra hge
      have heq_n : a₀.val + 1 = nOf μ := by have := a₀.isLt; omega
      rw [heq_n, domCount_rowPattern_nOf, domCount_rowPattern_nOf] at ha0_lt
      exact lt_irrefl _ ha0_lt
    refine ⟨nOf μ - 1, by omega, by omega, ?_⟩
    rw [show nOf μ - 1 + 1 = nOf μ by omega, domCount_rowPattern_nOf, domCount_rowPattern_nOf]
  let y₀ : ℕ := Nat.find hex_b
  let b₀ : Fin (nOf μ) := ⟨y₀, (Nat.find_spec hex_b).2.1⟩
  have ha0_val : a₀.val = x₀ := rfl
  have hb0_val : b₀.val = y₀ := rfl
  obtain ⟨hab_lt, -, hb0_eq⟩ := Nat.find_spec hex_b
  have htop_pos : ∀ m : ℕ, a₀.val < m → m ≤ b₀.val →
      domCount (rowPattern t) r m < domCount (rowPattern s) r m := by
    intro m ham hmb
    rw [ha0_val] at ham
    rw [hb0_val] at hmb
    have hm1 : x₀ ≤ m - 1 := by omega
    rcases eq_or_lt_of_le hm1 with heq_a | hgt_a
    · rw [show m = a₀.val + 1 by rw [ha0_val]; omega]; exact ha0_lt
    · have hlt_y : m - 1 < y₀ := by omega
      have hnot := Nat.find_min hex_b hlt_y
      have hlt_n : m - 1 < nOf μ := lt_trans hlt_y b₀.isLt
      have hne_m : domCount (rowPattern t) r m ≠ domCount (rowPattern s) r m := by
        intro hc
        exact hnot ⟨by rw [ha0_val]; exact hgt_a, hlt_n, by rwa [show m - 1 + 1 = m by omega]⟩
      exact lt_of_le_of_ne (hdom r m) hne_m
  have hb0_prev : domCount (rowPattern t) r b₀.val < domCount (rowPattern s) r b₀.val :=
    htop_pos b₀.val hab_lt le_rfl
  have hb0_row : rowPattern t b₀ = r := by
    have ht_m := domCount_marginal (rowPattern t) r b₀
    have hs_m := domCount_marginal (rowPattern s) r b₀
    rw [ht_m, hs_m] at hb0_eq
    have h1 : rowPattern t b₀ ≤ r ∧ r < rowPattern s b₀ := by
      split_ifs at hb0_eq with ht_le hs_le <;> omega
    by_contra hne_r
    have hlt_r : rowPattern t b₀ < r := lt_of_le_of_ne h1.1 hne_r
    have hs_lt_r : rowPattern s b₀ < r := (hagree_lt b₀).mp hlt_r
    omega
  refine ⟨r, a₀, b₀, hagree_lt, ?_⟩
  refine
    { lt_ab := hab_lt
      row_b := hb0_row
      lt_row_a := ha0_rows.2
      top_pos := htop_pos
      left_pos := fun i hri hia => ?_ }
  have hle_i : domCount (rowPattern t) i a₀.val ≤ domCount (rowPattern s) i a₀.val := hdom i a₀.val
  rw [domCount_marginal, domCount_marginal,
    if_neg (not_le.mpr hia), if_pos (le_trans ha0_rows.1 hri)]
  omega

/-- **Repaired Transposition Inductive Step (`exists_repaired_transposition_step`):**
For **every** partition `μ` (`nOf μ = n + 1`), **every** row-standard `t : Tableau μ`, and **every**
`s : Tableau μ` strictly dominating `t` (`domRel ⟦t⟧ ⟦s⟧` and `⟦t⟧ ≠ ⟦s⟧`), the repaired selection
rule produces `a < b` such that `v := swapLabels a b t` satisfies **all** clauses of Mathas's
inductive step simultaneously:
1. `IsRowStandard v` (raw swap is already row-standard);
2. `domRel ⟦t⟧ ⟦v⟧ ∧ ⟦t⟧ ≠ ⟦v⟧` (`v ▷ t` strictly);
3. `domRel ⟦v⟧ ⟦s⟧` (`s ⊵ v`);
4. `(permCoxeterSystem n).length (d(v)) + 1 = (permCoxeterSystem n).length (d(t))`;
5. `LeftReflStep (permCoxeterSystem n) (d(v)) (d(t))`. -/
theorem exists_repaired_transposition_step {n : ℕ} (hn : nOf μ = n + 1)
    {s t : Tableau μ} (ht : IsRowStandard t)
    (hdom : domRel (Tabloid.mk t) (Tabloid.mk s))
    (hne : Tabloid.mk t ≠ Tabloid.mk s) :
    ∃ a b : Fin (nOf μ),
      a < b ∧
      rowPattern t b < rowPattern t a ∧
      IsRowStandard (swapLabels a b t) ∧
      domRel (Tabloid.mk t) (Tabloid.mk (swapLabels a b t)) ∧
      Tabloid.mk t ≠ Tabloid.mk (swapLabels a b t) ∧
      domRel (Tabloid.mk (swapLabels a b t)) (Tabloid.mk s) ∧
      (permCoxeterSystem n).length (toFinSucc hn (dOf (swapLabels a b t))) + 1 =
        (permCoxeterSystem n).length (toFinSucc hn (dOf t)) ∧
      LeftReflStep (permCoxeterSystem n)
        (toFinSucc hn (dOf (swapLabels a b t)))
        (toFinSucc hn (dOf t)) := by
  obtain ⟨r, a₀, b₀, hagree_lt, hact⟩ := exists_initial_activePair hdom hne
  have hspec := shrinkPair_spec hagree_lt (b₀.val - a₀.val) a₀ b₀ rfl hact
  dsimp only at hspec
  set p := shrinkPair t r a₀ b₀
  obtain ⟨hab, hrow_b, hlt_a, hnobet, hrect⟩ := hspec
  have hrow_ba : rowPattern t p.2 < rowPattern t p.1 := by rw [hrow_b]; exact hlt_a
  obtain ⟨hdom_tv, hne_tv⟩ := domLt_swapLabels hab hrow_ba
  have hdom_vs : domRel (Tabloid.mk (swapLabels p.1 p.2 t)) (Tabloid.mk s) :=
    (domRel_swapLabels_le_iff hdom hab hrow_ba).mpr hrect
  have hstd_v : IsRowStandard (swapLabels p.1 p.2 t) :=
    isRowStandard_swapLabels_of_noBetween ht hab hrow_ba hnobet
  obtain ⟨hlen, hrefl⟩ := length_and_leftReflStep_swapLabels hn t hab hrow_ba hnobet
  exact ⟨p.1, p.2, hab, hrow_ba, hstd_v, hdom_tv, hne_tv, hdom_vs, hlen, hrefl⟩

end RepairedSelectionRule

/-! ## §4. Direct Non-Circular Transposition-Induction Proof of Dipper–James / Mathas 3.7 -/

section RepairedTranspositionInduction

variable {μ : YoungDiagram} {n : ℕ}

/-- **Dominance implies Left-Reflection Bruhat (`dominance_to_leftReflLe_repaired`):**
Proved directly by strong induction on `ℓ(d(t))` iterating `exists_repaired_transposition_step`
(`0` imports of `BruhatRankCriterion` or `DominanceIsBruhat`). -/
theorem dominance_to_leftReflLe_repaired (hn : nOf μ = n + 1)
    {s t : Tableau μ} (hs : IsRowStandard s) (ht : IsRowStandard t)
    (hdom : domRel (Tabloid.mk t) (Tabloid.mk s)) :
    LeftReflLe (permCoxeterSystem n)
      (toFinSucc hn (dOf s)) (toFinSucc hn (dOf t)) := by
  suffices ∀ (L : ℕ) (t' : Tableau μ),
      (permCoxeterSystem n).length (toFinSucc hn (dOf t')) = L →
      IsRowStandard t' → domRel (Tabloid.mk t') (Tabloid.mk s) →
      LeftReflLe (permCoxeterSystem n)
        (toFinSucc hn (dOf s)) (toFinSucc hn (dOf t')) by
    exact this _ t rfl ht hdom
  intro L
  induction L using Nat.strong_induction_on with
  | _ L ih =>
    intro t' hL ht' hdom'
    by_cases htab_eq : Tabloid.mk t' = Tabloid.mk s
    · have hpat : rowPattern t' = rowPattern s := by
        simpa [tabloidRowPattern_mk] using congrArg tabloidRowPattern htab_eq
      obtain rfl : t' = s := eq_of_isRowStandard_of_rowPattern_eq ht' hs hpat
      exact Relation.ReflTransGen.refl
    · obtain ⟨a, b, -, -, hstd_v, -, -, hdom_vs, hlen, hrefl⟩ :=
        exists_repaired_transposition_step hn ht' hdom' htab_eq
      have hlt_L : (permCoxeterSystem n).length (toFinSucc hn (dOf (swapLabels a b t'))) < L := by
        omega
      have hchain := ih _ hlt_L (swapLabels a b t') rfl hstd_v hdom_vs
      exact hchain.tail hrefl

/-- **Dipper–James / Mathas Proposition 3.7 Forward Half via Repaired Transposition Induction
(`dominance_to_bruhatLe_repaired`):**
Composing `dominance_to_leftReflLe_repaired` with `BruhatReflection.bruhatLe_of_leftReflLe_An`
closes Mathas's original proof strategy unconditionally over all partition shapes `μ`. -/
theorem dominance_to_bruhatLe_repaired (hn : nOf μ = n + 1)
    {s t : Tableau μ} (hs : IsRowStandard s) (ht : IsRowStandard t)
    (hdom : domRel (Tabloid.mk t) (Tabloid.mk s)) :
    BruhatLe (permCoxeterSystem n)
      (toFinSucc hn (dOf s)) (toFinSucc hn (dOf t)) :=
  bruhatLe_of_leftReflLe_An (permCoxeterSystem n)
    (dominance_to_leftReflLe_repaired hn hs ht hdom)

end RepairedTranspositionInduction

end HeckeTemperleyLieb.Mathas37TranspositionSelectionRule
