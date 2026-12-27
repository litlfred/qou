import BraidKnotOctonion.RSKWordSum
import HeckeTemperleyLieb.WenzlWeightVanishing

/-!
# Rows of the insertion tableau against letter counts

Let `λ` be the shape of the insertion tableau of a word `w`, and `Nᵢ` the number of letters `i` in
`w`. The entries in row `r` are at least `r`, so with the defect `S = ∑ w - b(λ)`, where
`b(λ) = ∑ r λᵣ`:

* `b(λ) ≤ ∑ w` (`nPart_le_sum`);
* `|(λ₀ + ⋯ + λ_{k-1}) - (N₀ + ⋯ + N_{k-1})| ≤ S`, the left side without the absolute value being
  nonnegative (`sum_count_le`, `sum_rowLen_le`);
* `|λᵢ - Nᵢ| ≤ S` (`abs_rowLen_sub_count_le`).

The number of rows is at most one more than the largest letter (`colLen_le`).
-/

set_option autoImplicit false

open Finset QOU.QBeta.WenzlWeight

namespace Schensted

variable (w : List ℕ)

/-- An entry of the insertion tableau is at least the index of its row. -/
theorem row_le_pEntry {i j : ℕ} (h : (i, j) ∈ pShape w) : i ≤ pEntry w i j := by
  induction i with
  | zero => exact Nat.zero_le _
  | succ i ih =>
    have h' : (i, j) ∈ pShape w := (pShape w).up_left_mem (Nat.le_succ i) le_rfl h
    exact (ih h').trans_lt ((insertWordSSYT w).col_strict (Nat.lt_succ_self i) h)

/-- The sum of a function of the entries is the sum over the letters. -/
theorem sum_cells_pEntry {M : Type*} [AddCommMonoid M] (g : ℕ → M) :
    ∑ c ∈ (pShape w).cells, g (pEntry w c.1 c.2) = (w.map g).sum := by
  have h := congrArg (fun s : Multiset ℕ => (s.map g).sum) (cells_map_pEntry w)
  simpa only [Multiset.map_map, Multiset.map_coe, Multiset.sum_coe] using h

theorem sum_entries : ∑ c ∈ (pShape w).cells, pEntry w c.1 c.2 = w.sum := by
  simpa using sum_cells_pEntry w id

/-- `b(λ)` is at most the sum of the letters. -/
theorem nPart_le_sum : nPart (pShape w) ≤ w.sum := by
  rw [← sum_entries w]
  exact sum_le_sum fun c hc => row_le_pEntry w ((YoungDiagram.mem_cells c).mp hc)

theorem card_pShape : (pShape w).cells.card = w.length := by
  have h := congrArg Multiset.card (cells_map_pEntry w)
  simpa using h

/-- The boxes in the first `k` rows. -/
theorem sum_rowLen (μ : YoungDiagram) (k : ℕ) :
    ∑ i ∈ range k, μ.rowLen i = (μ.cells.filter fun c => c.1 < k).card := by
  rw [card_eq_sum_card_fiberwise (f := Prod.fst) (t := range k) fun c hc =>
    mem_coe.mpr (mem_range.mpr (mem_filter.mp (mem_coe.mp hc)).2)]
  refine sum_congr rfl fun i hi => ?_
  rw [YoungDiagram.rowLen_eq_card, filter_filter]
  refine congrArg card (filter_congr fun c _ => ?_)
  exact ⟨fun h => ⟨h ▸ mem_range.mp hi, h⟩, fun h => h.2⟩

/-- The letters below `k`. -/
theorem sum_count (k : ℕ) :
    ∑ i ∈ range k, w.count i = ((pShape w).cells.filter fun c => pEntry w c.1 c.2 < k).card := by
  rw [card_filter, sum_cells_pEntry w fun a => if a < k then 1 else 0]
  induction w with
  | nil => simp
  | cons a w ih =>
    simp only [List.count_cons, sum_add_distrib, ih, List.map_cons, List.sum_cons]
    rw [add_comm]
    simp

/-- The first `k` rows hold at least as many boxes as there are letters below `k`. -/
theorem sum_count_le (k : ℕ) :
    ∑ i ∈ range k, w.count i ≤ ∑ i ∈ range k, (pShape w).rowLen i := by
  rw [sum_count, sum_rowLen]
  exact card_le_card (monotone_filter_right _ fun c h => h) |>.trans (card_le_card fun c hc => by
    obtain ⟨h1, h2⟩ := mem_filter.mp hc
    exact mem_filter.mpr ⟨h1, (row_le_pEntry w ((YoungDiagram.mem_cells c).mp h1)).trans_lt h2⟩)

/-- The excess of the first `k` rows is at most the defect. -/
theorem sum_rowLen_le (k : ℕ) :
    ∑ i ∈ range k, (pShape w).rowLen i + nPart (pShape w) ≤ ∑ i ∈ range k, w.count i + w.sum := by
  rw [sum_count, sum_rowLen, ← sum_entries w, nPart, card_filter, card_filter, ← sum_add_distrib,
    ← sum_add_distrib]
  refine sum_le_sum fun c hc => ?_
  have := row_le_pEntry w ((YoungDiagram.mem_cells c).mp hc)
  split_ifs <;> omega

/-- **Rows and letter counts differ by at most the defect.** -/
theorem abs_rowLen_sub_count_le (i : ℕ) :
    |((pShape w).rowLen i : ℤ) - w.count i| ≤ (w.sum : ℤ) - nPart (pShape w) := by
  have h1 := sum_count_le w i
  have h2 := sum_count_le w (i + 1)
  have h3 := sum_rowLen_le w i
  have h4 := sum_rowLen_le w (i + 1)
  rw [sum_range_succ, sum_range_succ] at h2 h4
  rw [abs_le]
  constructor <;> omega

/-- The number of rows exceeds `m` by at most the sum of the excesses `a + 1 - m` of the letters. -/
theorem colLen_le (m : ℕ) : (pShape w).colLen 0 ≤ m + (w.map fun a => a + 1 - m).sum := by
  rcases Nat.eq_zero_or_pos ((pShape w).colLen 0) with h | h
  · omega
  · have hm : ((pShape w).colLen 0 - 1, 0) ∈ pShape w :=
      YoungDiagram.mem_iff_lt_colLen.mpr (by omega)
    have h1 := row_le_pEntry w hm
    have h2 : pEntry w ((pShape w).colLen 0 - 1) 0 + 1 - m ≤ (w.map fun a => a + 1 - m).sum :=
      List.single_le_sum (fun _ _ => Nat.zero_le _) _ (List.mem_map_of_mem (pEntry_mem hm))
    omega

end Schensted
