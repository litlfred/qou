import BraidKnotOctonion.QPlancherelLowerRows
import BraidKnotOctonion.QPlancherelSymmetry
import BraidKnotOctonion.FrobeniusCharacterRatio

/-!
# The rows of a q-Plancherel random diagram

For `0 < q < 1` let `λ` be random with the law `M_{n,q}`, with rows `λ_0 ≥ λ_1 ≥ ⋯`. Then for every `N`

`(1 - q²) · E ∑_{i < N} (λ_i - n (1 - q) q^i)² ≤ 4 q n`  (`mean_sq_rows_le`),

so `λ_i / n → (1 - q) q^i` in mean square, and in probability at the rate
`P(|λ_i - n (1 - q) q^i| ≥ t) ≤ 4 q n / ((1 - q²) t²)` (`prob_row_le`). The limit is the law of large
numbers of Féray and Méliot; the bound is proved here without characters of the Hecke algebra.

**Proof.** The sum of squares needs two means.

1. *Contents.* `(1 + q) · E ∑ (j - i) = (1 - q) n(n - 1)/2` (`mean_content`). By Frobenius' formula the
   content sum times `dim λ` is `n(n - 1)/2` times the number `d(λ)` of standard tableaux with `2`
   beside `1` minus those with `2` below `1`. Removing the largest entry shows that `d` obeys the
   same branching rule as `dim`, so its mean does not change along the chain and can be read at
   `n = 2`, where it is `1/(1 + q) - q/(1 + q)`.
2. *Lower rows.* The mean number of boxes in the rows `≥ k` is at most `n q^k`
   (`QOU.QPlancherelLowerRows.mean_lowerCells_le`). So `E ∑ i` is at most `n q/(1 - q)` and
   `E ∑ q^i` is at least `n/(1 + q)`, the sums over the boxes `(i, j)`.

As `∑_i λ_i² = ∑ (2j + 1) = 2 ∑ (j - i) + 2 ∑ i + n` and `∑_i q^i λ_i = ∑ q^i`, expanding the square gives
the bound: the terms in `n²` cancel, because `∑ ((1 - q) q^i)² = (1 - q)/(1 + q)`.

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2.
-/

set_option autoImplicit false

namespace QOU.QPlancherelRowLaw

open Finset QOU.SchurWeyl QOU.QPlancherelProcess QOU.QPlancherelLowerRows QOU.Mathlib
open QOU.QBeta.WenzlWeight (nPart content)
open QOU.BraidKnot.GelfandZetlinTrace (SYT contentVec)
open QOU.SchurWeyl.TableauCells (cellOf cellOf_unique cellOf_mem entry_cellOf)

/-! ### Frobenius' difference and its branching rule -/

/-- The number of standard tableaux with `2` beside `1` minus the number with `2` below `1`. -/
noncomputable def pairDiff (μ : YoungDiagram) : ℤ := ∑ T : SYT μ, contentVec T 1

theorem pairDiff_ratio {μ : YoungDiagram} (hn : 2 ≤ μ.cells.card) :
    (μ.cells.card : ℤ) * (μ.cells.card - 1) * pairDiff μ
      = 2 * molienContentSum μ * numStandardYoungTableaux μ := by
  have h1 := QOU.BraidKnot.FrobeniusCharacterRatio.ratio (μ := μ) rfl hn
  have h2 := QOU.BraidKnot.FrobeniusCharacterRatio.sum_content_two (μ := μ) hn
  have h3 : pairDiff μ = (QOU.BraidKnot.FrobeniusCharacterRatio.rowCount μ : ℤ)
      - QOU.BraidKnot.FrobeniusCharacterRatio.colCount μ := by
    rw [pairDiff]; exact_mod_cast h2
  rw [h3]
  exact h1

/-- Putting the largest entry back does not move the entry `2`. -/
theorem cellOf_insertMax {μ : YoungDiagram} (c : ℕ × ℕ) (hc : IsCornerCell μ c)
    (S : StandardYoungTableau (eraseCorner μ c hc)) (hn : 2 ≤ (eraseCorner μ c hc).cells.card) :
    cellOf (insertMax c hc S) 2 = cellOf S 2 := by
  have h2 : (2 : ℕ) ∈ Set.Icc 1 (eraseCorner μ c hc).cells.card := ⟨by norm_num, hn⟩
  have hm := (YoungDiagram.mem_cells _).mp (cellOf_mem S h2)
  have hm' := (mem_eraseCorner μ c hc _).mp hm
  refine cellOf_unique _ ((YoungDiagram.mem_cells _).mpr hm'.1) ?_
  change (if ((cellOf S 2).1, (cellOf S 2).2) = c then μ.cells.card
    else S.entry (cellOf S 2).1 (cellOf S 2).2) = 2
  rw [if_neg hm'.2, entry_cellOf S h2]

/-- `d` obeys the branching rule of `dim`. -/
theorem pairDiff_branching {n : ℕ} (hn : 2 ≤ n) (Λ : Level (n + 1)) :
    pairDiff Λ.1 = ∑ μ : Level n with Covers μ.1 Λ.1, pairDiff μ.1 := by
  have hb : Function.Bijective (branchInv (μ := Λ.1)) :=
    ⟨branchInv_injective, branchInv_surjective (by rw [Λ.2]; exact n.succ_pos)⟩
  rw [sum_covers_corner Λ pairDiff, pairDiff, ← (Equiv.ofBijective _ hb).sum_comp,
    Fintype.sum_sigma]
  refine sum_congr rfl fun c _ => sum_congr rfl fun S _ => ?_
  have hcard : 2 ≤ (eraseCorner Λ.1 c.1 c.2).cells.card := by
    have := (covers_eraseCorner c.2).2; have := Λ.2; omega
  simp only [contentVec]
  exact congrArg _ (cellOf_insertMax c.1 c.2 S hcard)

/-! ### Diagrams with at most two boxes -/

theorem cells_eq_of_card_one {μ : YoungDiagram} (h : μ.cells.card = 1) : μ.cells = {(0, 0)} := by
  obtain ⟨c, hc⟩ := card_eq_one.mp h
  have h0 : (0, 0) ∈ μ.cells := (YoungDiagram.mem_cells _).mpr
    (μ.up_left_mem (Nat.zero_le _) (Nat.zero_le _)
      ((YoungDiagram.mem_cells c).mp (hc ▸ mem_singleton_self c)))
  rw [hc] at h0 ⊢
  rw [mem_singleton.mp h0]

theorem contentSum_eq_zero {μ : YoungDiagram} (h : μ.cells.card < 2) : molienContentSum μ = 0 := by
  obtain h | h : μ.cells.card = 0 ∨ μ.cells.card = 1 := by omega
  · rw [molienContentSum, card_eq_zero.mp h, sum_empty]
  · rw [molienContentSum, cells_eq_of_card_one h, sum_singleton]; rfl

theorem contentSum_addCell {μ : YoungDiagram} {s : ℕ × ℕ} (hs : IsAddableCell μ s) :
    molienContentSum (addCell μ s hs) = content s + molienContentSum μ := by
  have hc : (addCell μ s hs).cells = insert s μ.cells := rfl
  rw [molienContentSum, hc, sum_insert fun h => hs.1 ((YoungDiagram.mem_cells s).mp h)]
  rfl

theorem addable_of_card_one {μ : YoungDiagram} (h : μ.cells.card = 1) (s : ℕ × ℕ) :
    IsAddableCell μ s ↔ s = (0, 1) ∨ s = (1, 0) := by
  have hm : ∀ x, x ∈ μ ↔ x = (0, 0) := fun x => by
    rw [← YoungDiagram.mem_cells, cells_eq_of_card_one h, mem_singleton]
  obtain ⟨i, j⟩ := s
  simp only [IsAddableCell, hm, Prod.mk.injEq]
  omega

/-! ### The mean content -/

section Content

variable {R : Type*} [CommRing R] {q : R} (hq : ∀ n, 0 < n → IsUnit (qnum q n))
include hq

/-- One box added to the diagram with one box: `(1 + q) ∑ p(□, □ + s) (j - i) = 1 - q`. -/
theorem sum_boxWeight_card_one {μ : YoungDiagram} (h : μ.cells.card = 1) :
    (1 + q) * ∑ s, boxWeight q μ s * (content s.1 : R) = 1 - q := by
  have hh : hookLength μ (0, 0) = 1 := by
    simp [hookLength, cells_eq_of_card_one h, filter_singleton]
  have hw : ∀ s : {s : ℕ × ℕ // IsAddableCell μ s},
      boxWeight q μ s = q ^ s.1.1 * Ring.inverse (1 + q) := fun s => by
    have hc : (addCell μ s.1 s.2).cells = insert s.1 μ.cells := rfl
    have h00 : (0, 0) ∈ μ := (YoungDiagram.mem_cells _).mp (by rw [cells_eq_of_card_one h]; simp)
    have h2 : hookLength (addCell μ s.1 s.2) (0, 0) = 2 := by
      rw [hookLength_addCell_of_mem μ s.1 s.2 _ h00, hh]
      rcases (addable_of_card_one h s.1).mp s.2 with e | e <;> simp [e]
    have e1 : hookProd q μ = 1 := by
      rw [hookProd, cells_eq_of_card_one h, prod_singleton, hh]; simp [qnum]
    have e2 : hookProd q (addCell μ s.1 s.2) = 1 + q := by
      rw [hookProd, hc, prod_insert fun h' => s.2.1 ((YoungDiagram.mem_cells _).mp h'),
        cells_eq_of_card_one h, prod_singleton, h2, hookLength_addCell_self]
      simp [qnum, sum_range_succ]
    rw [boxWeight, e1, e2, mul_one]
  have hu : IsUnit (1 + q) := by simpa [qnum, sum_range_succ] using hq 2 two_pos
  let a : {s : ℕ × ℕ // IsAddableCell μ s} := ⟨(0, 1), (addable_of_card_one h _).mpr (Or.inl rfl)⟩
  let b : {s : ℕ × ℕ // IsAddableCell μ s} := ⟨(1, 0), (addable_of_card_one h _).mpr (Or.inr rfl)⟩
  have hab : a ≠ b := fun e => by simpa [a, b] using congrArg (fun x => x.1.1) e
  have huniv : (univ : Finset {s : ℕ × ℕ // IsAddableCell μ s}) = {a, b} := by
    ext s
    simp only [mem_univ, mem_insert, mem_singleton, true_iff]
    exact ((addable_of_card_one h s.1).mp s.2).imp Subtype.ext Subtype.ext
  rw [huniv, sum_pair hab, hw, hw]
  simp only [a, b, content]
  push_cast
  linear_combination (1 - q) * Ring.mul_inverse_cancel _ hu

/-- The mean of `F` weighted by any function `g` that branches like `dim`. -/
theorem sum_branching_succ {n : ℕ} (g : YoungDiagram → ℤ)
    (hg : ∀ Λ : Level (n + 1), g Λ.1 = ∑ μ : Level n with Covers μ.1 Λ.1, g μ.1) :
    ∑ Λ : Level (n + 1), q ^ nPart Λ.1 * Ring.inverse (hookProd q Λ.1) * (g Λ.1 : R)
      = ∑ μ : Level n, q ^ nPart μ.1 * Ring.inverse (hookProd q μ.1) * (g μ.1 : R) := by
  simp only [hg, sum_filter, Int.cast_sum, mul_sum, Int.cast_ite, Int.cast_zero, mul_ite, mul_zero]
  rw [sum_comm]
  refine sum_congr rfl fun μ _ => ?_
  rw [← sum_filter, sum_covers_addable μ fun Λ =>
    q ^ nPart Λ * Ring.inverse (hookProd q Λ) * (g μ.1 : R)]
  have h := coherence hq μ.1
  calc _ = (q ^ nPart μ.1 * Ring.inverse (hookProd q μ.1) * (g μ.1 : R)) *
        ∑ s : {s : ℕ × ℕ // IsAddableCell μ.1 s},
          q ^ s.1.1 * hookProd q μ.1 * Ring.inverse (hookProd q (addCell μ.1 s.1 s.2)) := by
        rw [mul_sum]
        refine sum_congr rfl fun s _ => ?_
        rw [QOU.SchurWeyl.nPart_addCell, pow_add]
        linear_combination (-(q ^ nPart μ.1 * q ^ s.1.1
          * Ring.inverse (hookProd q (addCell μ.1 s.1 s.2)) * (g μ.1 : R)))
          * Ring.inverse_mul_cancel _ (isUnit_hookProd hq μ.1)
    _ = _ := by rw [h, mul_one]

/-- `(1 + q) E d = 1 - q`, the mean of `d` weighted by `q^{b(λ)} / ∏ {h}_q`. -/
theorem sum_pairDiff : ∀ n : ℕ, 2 ≤ n →
    (1 + q) * ∑ μ : Level n, q ^ nPart μ.1 * Ring.inverse (hookProd q μ.1) * (pairDiff μ.1 : R)
      = 1 - q
  | 0, h => absurd h (by norm_num)
  | 1, h => absurd h (by norm_num)
  | 2, _ => by
    have e : ∑ μ : Level 2, q ^ nPart μ.1 * Ring.inverse (hookProd q μ.1) * (pairDiff μ.1 : R)
        = mean q 2 fun μ => (molienContentSum μ : R) := by
      refine sum_congr rfl fun μ _ => ?_
      have h := pairDiff_ratio (μ := μ.1) (by rw [μ.2])
      rw [μ.2] at h
      have h' : pairDiff μ.1 = molienContentSum μ.1 * numStandardYoungTableaux μ.1 := by
        push_cast at h; linarith
      rw [qPlancherel_eq hq, h']
      push_cast; ring
    have h1 : ∀ μ : Level 1, (1 + q) * ∑ s : {s : ℕ × ℕ // IsAddableCell μ.1 s},
        boxWeight q μ.1 s * (molienContentSum (addCell μ.1 s.1 s.2) : R) = 1 - q := fun μ => by
      rw [← sum_boxWeight_card_one hq μ.2]
      simp only [contentSum_addCell, contentSum_eq_zero (μ := μ.1) (by rw [μ.2]; norm_num), add_zero]
    have h2 := mean_one hq 1
    rw [e, mean_succ hq 1, mean, mul_sum]
    calc _ = ∑ μ : Level 1, qPlancherel q μ.1 * 1 * (1 - q) :=
          sum_congr rfl fun μ _ => by rw [← h1 μ]; ring
      _ = 1 - q := by rw [← sum_mul]; exact (congrArg (· * (1 - q)) h2).trans (one_mul _)
  | n + 3, _ => by
    rw [sum_branching_succ hq pairDiff fun Λ => pairDiff_branching (by omega) Λ]
    exact sum_pairDiff (n + 2) (by omega)

/-- **The mean content sum**: `2 (1 + q) E κ(λ) = (1 - q) n (n - 1)`. -/
theorem mean_content (n : ℕ) :
    2 * (1 + q) * mean q n (fun μ => (molienContentSum μ : R)) = (1 - q) * (n * (n - 1)) := by
  rcases Nat.lt_or_ge n 2 with h | h
  · have hz : ∀ μ : Level n, molienContentSum μ.1 = 0 := fun μ =>
      contentSum_eq_zero (by rw [μ.2]; exact h)
    have : (n : R) * (n - 1) = 0 := by
      obtain rfl | rfl : n = 0 ∨ n = 1 := by omega
      all_goals simp
    simp [mean, hz, this]
  · have e : 2 * mean q n (fun μ => (molienContentSum μ : R)) = n * (n - 1) *
        ∑ μ : Level n, q ^ nPart μ.1 * Ring.inverse (hookProd q μ.1) * (pairDiff μ.1 : R) := by
      rw [mean, mul_sum, mul_sum]
      refine sum_congr rfl fun μ _ => ?_
      have := congrArg (Int.cast (R := R)) (pairDiff_ratio (μ := μ.1) (by rw [μ.2]; exact h))
      rw [μ.2] at this
      push_cast at this
      rw [qPlancherel_eq hq]
      linear_combination (-(q ^ nPart μ.1 * Ring.inverse (hookProd q μ.1))) * this
    linear_combination (1 + q) * e + (n : R) * (n - 1) * sum_pairDiff hq n h

end Content

/-! ### Sums over the rows -/

/-- A box in row `i` forces at least `i + 1` boxes. -/
theorem fst_lt_card {μ : YoungDiagram} {c : ℕ × ℕ} (hc : c ∈ μ.cells) : c.1 < μ.cells.card := by
  have h : (range (c.1 + 1)).image (fun i => (i, 0)) ⊆ μ.cells := fun x hx => by
    obtain ⟨i, hi, rfl⟩ := mem_image.mp hx
    exact (YoungDiagram.mem_cells _).mpr (μ.up_left_mem (Nat.lt_succ_iff.mp (mem_range.mp hi))
      (Nat.zero_le _) ((YoungDiagram.mem_cells c).mp hc))
  have h1 := card_le_card h
  rw [card_image_of_injective _ fun a b e => (Prod.ext_iff.mp e).1, card_range] at h1
  exact h1

theorem sum_cells_eq {M : Type*} [AddCommMonoid M] {μ : YoungDiagram} {N : ℕ}
    (hN : μ.cells.card ≤ N) (f : ℕ × ℕ → M) :
    ∑ c ∈ μ.cells, f c = ∑ i ∈ range N, ∑ j ∈ range (μ.rowLen i), f (i, j) := by
  rw [sum_sigma']
  refine sum_nbij' (fun c => ⟨c.1, c.2⟩) (fun x => (x.1, x.2)) ?_ ?_ (fun _ _ => rfl)
    (fun _ _ => rfl) (fun _ _ => rfl)
  · intro c hc
    rw [mem_sigma, mem_range, mem_range]
    exact ⟨(fst_lt_card hc).trans_le hN,
      YoungDiagram.mem_iff_lt_rowLen.mp ((YoungDiagram.mem_cells c).mp hc)⟩
  · intro x hx
    rw [mem_sigma, mem_range, mem_range] at hx
    exact (YoungDiagram.mem_cells _).mpr (YoungDiagram.mem_iff_lt_rowLen.mpr hx.2)

section Rows

variable {R : Type*} [CommRing R]

theorem sum_odd (r : ℕ) : ∑ j ∈ range r, (2 * (j : R) + 1) = (r : R) ^ 2 := by
  induction r with
  | zero => simp
  | succ r ih => rw [sum_range_succ, ih]; push_cast; ring

/-- `∑ λ_i² = 2 κ(λ) + 2 b(λ) + n`. -/
theorem sum_row_sq {μ : YoungDiagram} {N : ℕ} (hN : μ.cells.card ≤ N) :
    ∑ i ∈ range N, (μ.rowLen i : R) ^ 2
      = 2 * (molienContentSum μ : R) + 2 * (nPart μ : R) + (μ.cells.card : R) := by
  simp only [← sum_odd]
  rw [← sum_cells_eq hN fun c => 2 * (c.2 : R) + 1, molienContentSum, nPart, card_eq_sum_ones]
  push_cast
  rw [mul_sum, mul_sum, ← sum_add_distrib, ← sum_add_distrib]
  refine sum_congr rfl fun c _ => ?_
  rw [content]; push_cast; ring

theorem sum_pow_row (q : R) {μ : YoungDiagram} {N : ℕ} (hN : μ.cells.card ≤ N) :
    ∑ i ∈ range N, q ^ i * (μ.rowLen i : R) = ∑ c ∈ μ.cells, q ^ c.1 := by
  rw [sum_cells_eq hN fun c => q ^ c.1]
  refine sum_congr rfl fun i _ => ?_
  change _ = ∑ _j ∈ range (μ.rowLen i), q ^ i
  rw [sum_const, card_range, nsmul_eq_mul, mul_comm]

/-- Counting the boxes row by row from below. -/
theorem sum_lowerCells (f : ℕ → R) (μ : YoungDiagram) :
    ∑ k ∈ range μ.cells.card, f k * (lowerCells (k + 1) μ : R)
      = ∑ c ∈ μ.cells, ∑ k ∈ range c.1, f k := by
  simp only [lowerCells, card_filter, Nat.cast_sum, mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun c hc => ?_
  simp only [Nat.cast_ite, Nat.cast_one, Nat.cast_zero, mul_ite, mul_one, mul_zero]
  rw [← sum_filter]
  congr 1
  ext k
  have := fst_lt_card hc
  simp only [mem_filter, mem_range]
  omega

theorem nPart_eq_sum_lowerCells (μ : YoungDiagram) :
    (nPart μ : R) = ∑ k ∈ range μ.cells.card, (lowerCells (k + 1) μ : R) := by
  have h := sum_lowerCells (R := R) (fun _ => 1) μ
  simp only [one_mul, sum_const, card_range, nsmul_eq_mul, mul_one] at h
  rw [h, nPart, Nat.cast_sum]

theorem sum_pow_eq_sum_lowerCells (q : R) (μ : YoungDiagram) :
    ∑ c ∈ μ.cells, q ^ c.1 = (μ.cells.card : R)
      - (1 - q) * ∑ k ∈ range μ.cells.card, q ^ k * (lowerCells (k + 1) μ : R) := by
  rw [sum_lowerCells (fun k => q ^ k), mul_sum, card_eq_sum_ones, Nat.cast_sum, ← sum_sub_distrib]
  refine sum_congr rfl fun c _ => ?_
  rw [mul_neg_geom_sum]; simp

theorem mean_add (q : R) (n : ℕ) (F G : YoungDiagram → R) :
    mean q n (fun μ => F μ + G μ) = mean q n F + mean q n G := by
  simp only [mean, mul_add, sum_add_distrib]

theorem mean_const_mul (q : R) (n : ℕ) (a : R) (F : YoungDiagram → R) :
    mean q n (fun μ => a * F μ) = a * mean q n F := by
  simp only [mean, mul_sum]
  exact sum_congr rfl fun _ _ => by ring

theorem mean_sum (q : R) (n : ℕ) {ι : Type*} (s : Finset ι) (F : ι → YoungDiagram → R) :
    mean q n (fun μ => ∑ i ∈ s, F i μ) = ∑ i ∈ s, mean q n (F i) := by
  simp only [mean, mul_sum]
  exact sum_comm

theorem mean_congr (q : R) (n : ℕ) {F G : YoungDiagram → R} (h : ∀ μ : Level n, F μ.1 = G μ.1) :
    mean q n F = mean q n G :=
  sum_congr rfl fun μ _ => by rw [h μ]

/-- `E ∑_{i<N} (λ_i - n (1 - q) q^i)²` in terms of the three means. -/
theorem mean_sq_rows {q : R} (hq : ∀ n, 0 < n → IsUnit (qnum q n)) {n N : ℕ} (hN : n ≤ N) :
    mean q n (fun μ => ∑ i ∈ range N, ((μ.rowLen i : R) - n * ((1 - q) * q ^ i)) ^ 2)
      = 2 * mean q n (fun μ => (molienContentSum μ : R))
        + 2 * ∑ k ∈ range n, mean q n (fun μ => (lowerCells (k + 1) μ : R)) + n
        - 2 * n * (1 - q) * (n - (1 - q) *
          ∑ k ∈ range n, q ^ k * mean q n (fun μ => (lowerCells (k + 1) μ : R)))
        + n ^ 2 * (1 - q) ^ 2 * ∑ i ∈ range N, (q ^ 2) ^ i := by
  have h : ∀ μ : Level n, ∑ i ∈ range N, ((μ.1.rowLen i : R) - n * ((1 - q) * q ^ i)) ^ 2
      = 2 * (molienContentSum μ.1 : R) + (2 * ∑ k ∈ range n, (lowerCells (k + 1) μ.1 : R)
        + (2 * n * (1 - q) * (1 - q) * ∑ k ∈ range n, q ^ k * (lowerCells (k + 1) μ.1 : R)
        + (n - 2 * n * (1 - q) * n + n ^ 2 * (1 - q) ^ 2 * ∑ i ∈ range N, (q ^ 2) ^ i) * 1)) := by
    intro μ
    have hc : μ.1.cells.card ≤ N := μ.2.le.trans hN
    have e1 := sum_row_sq (R := R) hc
    have e2 := (sum_pow_row q hc).trans (sum_pow_eq_sum_lowerCells q μ.1)
    rw [nPart_eq_sum_lowerCells, μ.2] at e1
    rw [μ.2] at e2
    calc _ = ∑ i ∈ range N, (μ.1.rowLen i : R) ^ 2
          - 2 * n * (1 - q) * ∑ i ∈ range N, q ^ i * (μ.1.rowLen i : R)
          + n ^ 2 * (1 - q) ^ 2 * ∑ i ∈ range N, (q ^ 2) ^ i := by
          rw [mul_sum, mul_sum, ← sum_sub_distrib, ← sum_add_distrib]
          refine sum_congr rfl fun i _ => ?_
          rw [← pow_mul, mul_comm 2 i, pow_mul]; ring
      _ = _ := by rw [e1, e2]; ring
  rw [mean_congr q n (G := fun μ => 2 * (molienContentSum μ : R)
      + (2 * ∑ k ∈ range n, (lowerCells (k + 1) μ : R)
        + (2 * n * (1 - q) * (1 - q) * ∑ k ∈ range n, q ^ k * (lowerCells (k + 1) μ : R)
        + (n - 2 * n * (1 - q) * n + n ^ 2 * (1 - q) ^ 2 * ∑ i ∈ range N, (q ^ 2) ^ i) * 1))) h,
    mean_add, mean_add, mean_add, mean_const_mul, mean_const_mul,
    mean_const_mul, mean_const_mul, mean_one hq, mean_sum, mean_sum]
  simp only [mean_const_mul]
  ring

end Rows

/-! ### The bound -/

section Order

variable {A : Type*} [CommRing A] [LinearOrder A] [IsStrictOrderedRing A] {q : A}
  (h0 : 0 < q) (h1 : q < 1) (hq : ∀ n, 0 < n → IsUnit (qnum q n))
include h0 h1 hq

/-- **Mean square of the rows.** `(1 - q²) E ∑_{i<N} (λ_i - n (1 - q) q^i)² ≤ 4 q n` for `0 < q < 1`. -/
theorem mean_sq_rows_le (n N : ℕ) :
    (1 - q ^ 2) * mean q n
        (fun μ => ∑ i ∈ range N, ((μ.rowLen i : A) - n * ((1 - q) * q ^ i)) ^ 2) ≤ 4 * q * n := by
  have hq1 : 0 ≤ 1 - q := (sub_pos.mpr h1).le
  have hq2 : 0 ≤ 1 - q ^ 2 := by nlinarith
  have hn : (0 : A) ≤ n := Nat.cast_nonneg n
  have hmono : mean q n (fun μ => ∑ i ∈ range N, ((μ.rowLen i : A) - n * ((1 - q) * q ^ i)) ^ 2)
      ≤ mean q n (fun μ => ∑ i ∈ range (max n N), ((μ.rowLen i : A) - n * ((1 - q) * q ^ i)) ^ 2) :=
    mean_mono h0 hq fun μ => sum_le_sum_of_subset_of_nonneg
      (range_subset_range.mpr (le_max_right _ _)) fun _ _ _ => sq_nonneg _
  refine (mul_le_mul_of_nonneg_left hmono hq2).trans ?_
  rw [mean_sq_rows hq (le_max_left n N)]
  set a := mean q n (fun μ => (molienContentSum μ : A)) with ha
  set B := ∑ k ∈ range n, mean q n (fun μ => (lowerCells (k + 1) μ : A)) with hB
  set D := ∑ k ∈ range n, q ^ k * mean q n (fun μ => (lowerCells (k + 1) μ : A)) with hD
  set G := ∑ i ∈ range (max n N), (q ^ 2) ^ i with hG
  have ea : 2 * (1 + q) * a = (1 - q) * (n * (n - 1)) := mean_content hq n
  have eB : (1 - q) * B ≤ n * q := by
    have h2 : B ≤ ∑ k ∈ range n, (n * q) * q ^ k := sum_le_sum fun k _ =>
      (mean_lowerCells_le h0 hq (k + 1) n).trans_eq (by ring)
    have h3 := mul_neg_geom_sum q n
    calc (1 - q) * B ≤ (1 - q) * ∑ k ∈ range n, (n * q) * q ^ k := mul_le_mul_of_nonneg_left h2 hq1
      _ = n * q * (1 - q ^ n) := by rw [← mul_sum, ← h3]; ring
      _ ≤ n * q * 1 := mul_le_mul_of_nonneg_left (by linarith [pow_pos h0 n]) (mul_nonneg hn h0.le)
      _ = n * q := mul_one _
  have eD : (1 - q ^ 2) * D ≤ n * q := by
    have h2 : D ≤ ∑ k ∈ range n, (n * q) * (q ^ 2) ^ k := sum_le_sum fun k _ =>
      (mul_le_mul_of_nonneg_left (mean_lowerCells_le h0 hq (k + 1) n) (pow_pos h0 k).le).trans_eq
        (by ring)
    have h3 := mul_neg_geom_sum (q ^ 2) n
    calc (1 - q ^ 2) * D ≤ (1 - q ^ 2) * ∑ k ∈ range n, (n * q) * (q ^ 2) ^ k :=
          mul_le_mul_of_nonneg_left h2 hq2
      _ = n * q * (1 - (q ^ 2) ^ n) := by rw [← mul_sum, ← h3]; ring
      _ ≤ n * q * 1 := mul_le_mul_of_nonneg_left (by linarith [pow_pos (pow_pos h0 2) n])
          (mul_nonneg hn h0.le)
      _ = n * q := mul_one _
  have eG : (1 - q ^ 2) * G ≤ 1 := by
    rw [hG, mul_neg_geom_sum]; linarith [pow_pos (pow_pos h0 2) (max n N)]
  have p1 := mul_le_mul_of_nonneg_left eB (by linarith : (0 : A) ≤ 2 * (1 + q))
  have p2 := mul_le_mul_of_nonneg_left eD (mul_nonneg (mul_nonneg two_pos.le hn) (sq_nonneg (1 - q)))
  have p3 := mul_le_mul_of_nonneg_left eG (mul_nonneg (sq_nonneg (n : A)) (sq_nonneg (1 - q)))
  linear_combination (1 - q) * ea + p1 + p2 + p3

/-- **Law of large numbers for the rows, with a rate**:
`(1 - q²) t² P(|λ_i - n (1 - q) q^i| ≥ t) ≤ 4 q n`. -/
theorem prob_row_le (n i : ℕ) {t : A} (ht : 0 ≤ t) :
    (1 - q ^ 2) * t ^ 2 * ∑ μ : Level n with t ≤ |(μ.1.rowLen i : A) - n * ((1 - q) * q ^ i)|,
      qPlancherel q μ.1 ≤ 4 * q * n := by
  have hq2 : 0 ≤ 1 - q ^ 2 := by nlinarith
  refine le_trans ?_ (mean_sq_rows_le h0 h1 hq n (i + 1))
  rw [mul_assoc]
  refine mul_le_mul_of_nonneg_left ?_ hq2
  rw [mul_sum, sum_filter, mean]
  refine sum_le_sum fun μ _ => ?_
  have hM := qPlancherel_nonneg h0 hq μ.1
  have hs : ((μ.1.rowLen i : A) - n * ((1 - q) * q ^ i)) ^ 2
      ≤ ∑ j ∈ range (i + 1), ((μ.1.rowLen j : A) - n * ((1 - q) * q ^ j)) ^ 2 :=
    single_le_sum (f := fun j => ((μ.1.rowLen j : A) - n * ((1 - q) * q ^ j)) ^ 2)
      (fun _ _ => sq_nonneg _) (self_mem_range_succ i)
  split_ifs with h
  · rw [mul_comm]
    refine mul_le_mul_of_nonneg_left (le_trans ?_ hs) hM
    rw [← sq_abs ((μ.1.rowLen i : A) - _)]
    exact pow_le_pow_left₀ ht h 2
  · exact mul_nonneg hM (sum_nonneg fun _ _ => sq_nonneg _)

end Order

/-! ### The columns, for `q > 1` -/

/-- Conjugation carries the law at `q` to the law at `q⁻¹`. -/
theorem mean_transpose {R : Type*} [CommRing R] (q : Rˣ)
    (hq : ∀ n, 0 < n → IsUnit (qnum (q : R) n)) (n : ℕ) (F : YoungDiagram → R) :
    mean (q : R) n (fun μ => F μ.transpose) = mean ((q⁻¹ : Rˣ) : R) n F := by
  have hc : ∀ μ : YoungDiagram, μ.transpose.cells.card = μ.cells.card :=
    PlancherelWeightBar.card_cells_transpose
  refine sum_nbij' (fun μ => ⟨μ.1.transpose, (hc μ.1).trans μ.2⟩)
    (fun μ => ⟨μ.1.transpose, (hc μ.1).trans μ.2⟩) (fun _ _ => mem_univ _) (fun _ _ => mem_univ _)
    (fun μ _ => Subtype.ext (by simp)) (fun μ _ => Subtype.ext (by simp)) fun μ _ => ?_
  rw [QOU.QPlancherelSymmetry.qPlancherel_inv_transpose q hq]

/-- **Mean square of the columns**: for `q > 1` and `p = q⁻¹`, the columns `λ'_j` satisfy
`(1 - p²) E ∑_{j<N} (λ'_j - n (1 - p) p^j)² ≤ 4 p n` under `M_{n,q}`. -/
theorem mean_sq_cols_le {A : Type*} [CommRing A] [LinearOrder A] [IsStrictOrderedRing A] (q : Aˣ)
    (h1 : 1 < (q : A)) (hq : ∀ n, 0 < n → IsUnit (qnum (q : A) n)) (n N : ℕ) :
    (1 - ((q⁻¹ : Aˣ) : A) ^ 2) * mean (q : A) n (fun μ => ∑ j ∈ range N,
        ((μ.colLen j : A) - n * ((1 - ((q⁻¹ : Aˣ) : A)) * ((q⁻¹ : Aˣ) : A) ^ j)) ^ 2)
      ≤ 4 * ((q⁻¹ : Aˣ) : A) * n := by
  have hi : (q : A) * ((q⁻¹ : Aˣ) : A) = 1 := q.mul_inv
  have p0 : 0 < ((q⁻¹ : Aˣ) : A) := pos_of_mul_pos_right (hi ▸ one_pos) (by linarith)
  have p1 : ((q⁻¹ : Aˣ) : A) < 1 := by nlinarith
  have hp : ∀ n, 0 < n → IsUnit (qnum ((q⁻¹ : Aˣ) : A) n) := fun n hn =>
    isUnit_of_mul_isUnit_right (QOU.QPlancherelSymmetry.pow_mul_qnum_inv hi n ▸ hq n hn)
  have h := mean_sq_rows_le p0 p1 hp n N
  rw [← mean_transpose q hq] at h
  simpa only [YoungDiagram.rowLen_transpose] using h

/-- **The rows and columns of a q-Plancherel random diagram.** Let `p > 0` be a unit with every
`{k}_p` a unit.

* If `p < 1`, the rows satisfy `(1 - p²) E ∑_{i<N} (λ_i - n (1 - p) p^i)² ≤ 4 p n` under `M_{n,p}`, and
  `(1 - p²) t² P(|λ_i - n (1 - p) p^i| ≥ t) ≤ 4 p n` for every `t ≥ 0`.
* If `1 < p`, the columns satisfy the first bound with `p⁻¹` in place of `p`. -/
theorem row_column_law {A : Type*} [CommRing A] [LinearOrder A] [IsStrictOrderedRing A] (p : Aˣ)
    (h0 : 0 < (p : A)) (hp : ∀ k, 0 < k → IsUnit (qnum (p : A) k)) (n : ℕ) :
    ((p : A) < 1 →
      (∀ N : ℕ, (1 - (p : A) ^ 2) * mean (p : A) n
        (fun μ => ∑ i ∈ range N, ((μ.rowLen i : A) - n * ((1 - (p : A)) * (p : A) ^ i)) ^ 2)
          ≤ 4 * p * n) ∧
      ∀ (i : ℕ) (t : A), 0 ≤ t → (1 - (p : A) ^ 2) * t ^ 2 *
        ∑ μ : Level n with t ≤ |(μ.1.rowLen i : A) - n * ((1 - (p : A)) * (p : A) ^ i)|,
          qPlancherel (p : A) μ.1 ≤ 4 * p * n) ∧
    (1 < (p : A) → ∀ N : ℕ, (1 - ((p⁻¹ : Aˣ) : A) ^ 2) * mean (p : A) n (fun μ => ∑ j ∈ range N,
        ((μ.colLen j : A) - n * ((1 - ((p⁻¹ : Aˣ) : A)) * ((p⁻¹ : Aˣ) : A) ^ j)) ^ 2)
      ≤ 4 * ((p⁻¹ : Aˣ) : A) * n) :=
  ⟨fun h1 => ⟨fun N => mean_sq_rows_le h0 h1 hp n N, fun i _ ht => prob_row_le h0 h1 hp n i ht⟩,
    fun h1 N => mean_sq_cols_le p h1 hp n N⟩

end QOU.QPlancherelRowLaw
