import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic

/-!
# The minimal total hook length of a partition of `n`

Lean for `prop:binding-period-involution-statistic-hook-minimum` (bean qou-gdvu): the
combinatorial half of `rem:binding-period-involution-statistic-degree`. Natural numbers only.

* `sum_hookLength`: for a Young diagram, `∑_c h(c) = ∑_{(i,j)} (i + j + 1)` (0-indexed), by
  the reflections `j ↦ rowLen i − 1 − j` (arms) and `i ↦ colLen j − 1 − i` (legs).
* `hMinClosed_le_sum_level`: any `n` cells of `ℕ × ℕ` have total level `i + j + 1` at least
  `hMinClosed n = ∑_{k ≥ 0, T_k ≤ n−1} (n − T_k)`, because at most `T_k` cells have level `≤ k`.
* `minDiagram`, `sum_level_minDiagram`: the staircase of level `≤ k` plus `n − T_k` cells of level
  `k + 1` is a Young diagram attaining the bound.
* `hMin_eq_closed`, `hMinClosed_eq`, `hMinClosed_tri`: the minimum is `hMinClosed n`,
  `= 2n − 1 + ∑_{k ≥ 2} (n − T_k)`, and `6 · hMinClosed (T k) = k(k+1)(2k+1)`.
* `involution_statistic_hook_minimum`: the bundle, with `n² − H_min(n) = 1, 4, 8, 14` for
  `n = 2, …, 5`.

NOT proved here: that `n² − H_min(n)` is the degree of the involution-statistic polynomial for
general `n` (it rests on the `q`-hook-length formula, cited), and the `n^{3/2}` asymptotic.

Axioms: `propext`, `Classical.choice`, `Quot.sound`.
-/

namespace QOU.MassTheory.InvolutionStatisticHookMinimum

open Finset

/-- Triangular numbers `T 0 = 0`, `T (k+1) = T k + (k+1)`. -/
def tri : ℕ → ℕ
  | 0 => 0
  | k + 1 => tri k + (k + 1)

theorem tri_mono {a b : ℕ} (h : a ≤ b) : tri a ≤ tri b := by
  induction h with
  | refl => exact le_rfl
  | step _ ih => exact ih.trans (by simp [tri])

theorem le_tri (k : ℕ) : k ≤ tri k := by
  induction k with
  | zero => simp [tri]
  | succ k ih => simp [tri]

/-- The closed form `∑_{k ≥ 0, T_k ≤ n-1} (n − T_k)` (truncated subtraction drops `T_k ≥ n`). -/
def hMinClosed (n : ℕ) : ℕ := ∑ k ∈ range n, (n - tri k)

/-- The level `i + j + 1` of a cell `(i, j)` (0-indexed). -/
def level (c : ℕ × ℕ) : ℕ := c.1 + c.2 + 1

/-- The cells of level `≤ k`: the staircase `(k, k − 1, …, 1)`. -/
def cellsLE (k : ℕ) : Finset (ℕ × ℕ) := (range k).biUnion fun d => antidiagonal d

theorem mem_cellsLE {k : ℕ} {c : ℕ × ℕ} : c ∈ cellsLE k ↔ level c ≤ k := by
  simp only [cellsLE, mem_biUnion, mem_range, mem_antidiagonal, level]
  constructor
  · rintro ⟨d, hd, rfl⟩; omega
  · intro h; exact ⟨c.1 + c.2, by omega, rfl⟩

theorem card_cellsLE (k : ℕ) : (cellsLE k).card = tri k := by
  induction k with
  | zero => simp [cellsLE, tri]
  | succ k ih =>
    rw [cellsLE, range_add_one, biUnion_insert, card_union_of_disjoint, ← cellsLE, ih,
      Nat.card_antidiagonal, tri]
    · ring
    · rw [disjoint_left]
      intro c hc hc'
      rw [mem_antidiagonal] at hc
      have := mem_cellsLE.1 hc'
      simp [level] at this; omega

/-- **Lower bound.** Any `n` cells of the grid `ℕ × ℕ` have total level at least
`hMinClosed n`. -/
theorem hMinClosed_le_sum_level (s : Finset (ℕ × ℕ)) :
    hMinClosed s.card ≤ ∑ c ∈ s, level c := by
  set n := s.card
  have step1 : ∑ k ∈ range n, (s.filter fun c => k < level c).card ≤ ∑ c ∈ s, level c := by
    have e : ∑ k ∈ range n, (s.filter fun c => k < level c).card =
        ∑ c ∈ s, ((range n).filter fun k => k < level c).card := by
      simp only [card_filter]
      exact sum_comm
    rw [e]
    apply sum_le_sum
    intro c _
    calc ((range n).filter fun k => k < level c).card ≤ (range (level c)).card := by
          apply card_le_card
          intro k hk; simp only [mem_filter, mem_range] at hk ⊢; exact hk.2
      _ = level c := card_range _
  refine le_trans (sum_le_sum fun k _ => ?_) step1
  have hsplit := filter_card_add_filter_neg_card_eq_card (s := s) (fun c => k < level c)
  have hle : (s.filter fun c => ¬ k < level c).card ≤ tri k := by
    rw [← card_cellsLE k]
    apply card_le_card
    intro c hc
    simp only [mem_filter, not_lt] at hc
    exact mem_cellsLE.2 hc.2
  omega

/-- **Equality criterion.** If every cell has level at most `n = #s` and, for each `k < n`, the
cells of level `≤ k` number `min (T k) n`, the total level is `hMinClosed n`. -/
theorem sum_level_eq (s : Finset (ℕ × ℕ)) (h1 : ∀ c ∈ s, level c ≤ s.card)
    (h2 : ∀ k < s.card, (s.filter fun c => level c ≤ k).card = min (tri k) s.card) :
    ∑ c ∈ s, level c = hMinClosed s.card := by
  set n := s.card
  have step1 : ∑ k ∈ range n, (s.filter fun c => k < level c).card = ∑ c ∈ s, level c := by
    have e : ∑ k ∈ range n, (s.filter fun c => k < level c).card =
        ∑ c ∈ s, ((range n).filter fun k => k < level c).card := by
      simp only [card_filter]
      exact sum_comm
    rw [e]
    apply sum_congr rfl
    intro c hc
    have : ((range n).filter fun k => k < level c) = range (level c) := by
      ext k; simp only [mem_filter, mem_range]; have := h1 c hc; omega
    rw [this, card_range]
  rw [← step1, hMinClosed]
  apply sum_congr rfl
  intro k hk
  have hsplit := filter_card_add_filter_neg_card_eq_card (s := s) (fun c => k < level c)
  have hk' := h2 k (mem_range.1 hk)
  have : (s.filter fun c => ¬ k < level c) = s.filter fun c => level c ≤ k := by
    ext c; simp
  rw [this, hk'] at hsplit
  simp only [n] at hsplit ⊢
  omega

/-- The staircase attains the bound: its total level is `hMinClosed (T k)`. -/
theorem sum_level_cellsLE (k : ℕ) : ∑ c ∈ cellsLE k, level c = hMinClosed (tri k) := by
  have hc := card_cellsLE k
  rw [← hc]
  apply sum_level_eq
  · intro c h; rw [hc]; exact (mem_cellsLE.1 h).trans (le_tri k)
  · intro j _
    have : (cellsLE k).filter (fun c => level c ≤ j) = cellsLE (min j k) := by
      ext c; simp only [mem_filter, mem_cellsLE]; omega
    rw [this, card_cellsLE, hc]
    rcases le_total j k with h | h
    · rw [min_eq_left h, min_eq_left (tri_mono h)]
    · rw [min_eq_right h, min_eq_right (tri_mono h)]

/-- The staircase value: `6 · hMinClosed (T k) = k (k + 1) (2k + 1)`. -/
theorem hMinClosed_tri (k : ℕ) : 6 * hMinClosed (tri k) = k * (k + 1) * (2 * k + 1) := by
  rw [← sum_level_cellsLE]
  induction k with
  | zero => simp [cellsLE]
  | succ k ih =>
    rw [cellsLE, range_add_one, biUnion_insert, sum_union, ← cellsLE, mul_add, ih]
    · have : ∑ c ∈ antidiagonal k, level c = (k + 1) * (k + 1) := by
        rw [sum_congr rfl (g := fun _ => k + 1), sum_const, Nat.card_antidiagonal, smul_eq_mul]
        intro c hc; rw [mem_antidiagonal] at hc; simp [level, hc]
      rw [this]; ring
    · rw [disjoint_left]
      intro c hc hc'
      rw [mem_antidiagonal] at hc
      have := mem_cellsLE.1 hc'
      simp [level] at this; omega

/-! ## Hook lengths -/

/-- The hook length of a cell `(i, j)` of a Young diagram: arm `rowLen i − 1 − j`, leg
`colLen j − 1 − i`, plus the cell itself. -/
def hookLength (μ : YoungDiagram) (c : ℕ × ℕ) : ℕ :=
  (μ.rowLen c.1 - 1 - c.2) + (μ.colLen c.2 - 1 - c.1) + 1

theorem sum_arm (μ : YoungDiagram) :
    ∑ c ∈ μ.cells, (μ.rowLen c.1 - 1 - c.2) = ∑ c ∈ μ.cells, c.2 := by
  refine sum_nbij' (fun c => (c.1, μ.rowLen c.1 - 1 - c.2)) (fun c => (c.1, μ.rowLen c.1 - 1 - c.2))
    ?_ ?_ ?_ ?_ ?_
  · intro c hc
    have := YoungDiagram.mem_iff_lt_rowLen.1 ((YoungDiagram.mem_cells _).1 hc)
    exact (YoungDiagram.mem_cells _).2 (YoungDiagram.mem_iff_lt_rowLen.2 (by omega))
  · intro c hc
    have := YoungDiagram.mem_iff_lt_rowLen.1 ((YoungDiagram.mem_cells _).1 hc)
    exact (YoungDiagram.mem_cells _).2 (YoungDiagram.mem_iff_lt_rowLen.2 (by omega))
  · intro c hc
    have := YoungDiagram.mem_iff_lt_rowLen.1 ((YoungDiagram.mem_cells _).1 hc)
    ext <;> simp; omega
  · intro c hc
    have := YoungDiagram.mem_iff_lt_rowLen.1 ((YoungDiagram.mem_cells _).1 hc)
    ext <;> simp; omega
  · intro c _; rfl

theorem sum_leg (μ : YoungDiagram) :
    ∑ c ∈ μ.cells, (μ.colLen c.2 - 1 - c.1) = ∑ c ∈ μ.cells, c.1 := by
  refine sum_nbij' (fun c => (μ.colLen c.2 - 1 - c.1, c.2)) (fun c => (μ.colLen c.2 - 1 - c.1, c.2))
    ?_ ?_ ?_ ?_ ?_
  · intro c hc
    have := YoungDiagram.mem_iff_lt_colLen.1 ((YoungDiagram.mem_cells _).1 hc)
    exact (YoungDiagram.mem_cells _).2 (YoungDiagram.mem_iff_lt_colLen.2 (by omega))
  · intro c hc
    have := YoungDiagram.mem_iff_lt_colLen.1 ((YoungDiagram.mem_cells _).1 hc)
    exact (YoungDiagram.mem_cells _).2 (YoungDiagram.mem_iff_lt_colLen.2 (by omega))
  · intro c hc
    have := YoungDiagram.mem_iff_lt_colLen.1 ((YoungDiagram.mem_cells _).1 hc)
    ext <;> simp; omega
  · intro c hc
    have := YoungDiagram.mem_iff_lt_colLen.1 ((YoungDiagram.mem_cells _).1 hc)
    ext <;> simp; omega
  · intro c _; rfl

/-- **Total hook length = total level.** `∑_c h(c) = ∑_{(i,j)} (i + j + 1)`. -/
theorem sum_hookLength (μ : YoungDiagram) :
    ∑ c ∈ μ.cells, hookLength μ c = ∑ c ∈ μ.cells, level c := by
  simp only [hookLength, level, sum_add_distrib, sum_arm, sum_leg]
  ring

/-! ## The minimiser -/

/-- The diagram of `n` cells: the staircase of level `≤ k` plus `r` cells of level `k + 1`. -/
def minDiagram (k r : ℕ) (hr : r ≤ k + 1) : YoungDiagram where
  cells := cellsLE k ∪ (range r).image fun i => (i, k - i)
  isLowerSet := by
    intro a b hba hb
    simp only [coe_union, coe_image, coe_range, Set.mem_union, mem_coe, mem_cellsLE,
      Set.mem_image, Set.mem_Iio] at hb ⊢
    obtain ⟨h1, h2⟩ := Prod.mk_le_mk.1 hba
    rcases hb with hb | ⟨i, hi, rfl⟩
    · left; simp [level] at hb ⊢; omega
    · simp [level] at h1 h2 ⊢
      by_cases h : b.1 + b.2 + 1 ≤ k
      · left; exact h
      · right; exact ⟨b.1, by omega, Prod.ext rfl (by simp; omega)⟩

theorem card_minDiagram (k r : ℕ) (hr : r ≤ k + 1) :
    (minDiagram k r hr).cells.card = tri k + r := by
  simp only [minDiagram]
  rw [card_union_of_disjoint, card_cellsLE, card_image_of_injective _ (fun a b h => by
    simpa using congrArg Prod.fst h), card_range]
  rw [disjoint_left]
  intro c hc hc'
  obtain ⟨i, hi, rfl⟩ := mem_image.1 hc'
  have := mem_cellsLE.1 hc; simp [level] at this hi; omega

theorem sum_level_minDiagram (k r : ℕ) (hr : r < k + 1) :
    ∑ c ∈ (minDiagram k r hr.le).cells, level c = hMinClosed (tri k + r) := by
  rw [← card_minDiagram k r hr.le]
  apply sum_level_eq
  · intro c hc
    rw [card_minDiagram]
    simp only [minDiagram, mem_union, mem_cellsLE, mem_image, mem_range] at hc
    rcases hc with hc | ⟨i, hi, rfl⟩
    · exact hc.trans ((le_tri k).trans (Nat.le_add_right _ _))
    · simp [level]
      have := le_tri k
      by_cases h0 : r = 0
      · omega
      · omega
  · intro j _
    rw [card_minDiagram]
    rcases le_or_gt j k with h | h
    · have : (minDiagram k r hr.le).cells.filter (fun c => level c ≤ j) = cellsLE j := by
        ext c
        simp only [minDiagram, mem_filter, mem_union, mem_cellsLE, mem_image, mem_range]
        constructor
        · rintro ⟨_, h'⟩; exact h'
        · intro h'; exact ⟨Or.inl (h'.trans h), h'⟩
      rw [this, card_cellsLE, min_eq_left ((tri_mono h).trans (Nat.le_add_right _ _))]
    · have : (minDiagram k r hr.le).cells.filter (fun c => level c ≤ j) =
          (minDiagram k r hr.le).cells := by
        apply filter_true_of_mem
        intro c hc
        simp only [minDiagram, mem_union, mem_cellsLE, mem_image, mem_range] at hc
        rcases hc with hc | ⟨i, hi, rfl⟩
        · omega
        · simp [level]; omega
      rw [this, card_minDiagram, min_eq_right]
      have : tri (k + 1) ≤ tri j := tri_mono h
      simp [tri] at this; omega

/-- Every `n` lies in a band `T k ≤ n < T (k+1)`. -/
theorem exists_band (n : ℕ) : ∃ k, tri k ≤ n ∧ n < tri (k + 1) := by
  induction n with
  | zero => exact ⟨0, by simp [tri], by simp [tri]⟩
  | succ n ih =>
    obtain ⟨k, h1, h2⟩ := ih
    by_cases h : n + 1 < tri (k + 1)
    · exact ⟨k, by omega, h⟩
    · refine ⟨k + 1, by omega, ?_⟩
      simp [tri] at h2 ⊢; omega

/-- **The minimal total hook length.** For every `n`, every Young diagram with `n` cells has
total hook length at least `hMinClosed n`, and some Young diagram with `n` cells attains it:
`H_min(n) = ∑_{k ≥ 0, T_k ≤ n−1} (n − T_k)`. -/
theorem hMin_eq_closed (n : ℕ) :
    (∀ μ : YoungDiagram, μ.cells.card = n → hMinClosed n ≤ ∑ c ∈ μ.cells, hookLength μ c) ∧
    (∃ μ : YoungDiagram, μ.cells.card = n ∧ ∑ c ∈ μ.cells, hookLength μ c = hMinClosed n) := by
  refine ⟨fun μ hμ => ?_, ?_⟩
  · rw [sum_hookLength, ← hμ]; exact hMinClosed_le_sum_level _
  · obtain ⟨k, h1, h2⟩ := exists_band n
    have hr : n - tri k < k + 1 := by simp [tri] at h2; omega
    refine ⟨minDiagram k (n - tri k) hr.le, by rw [card_minDiagram]; omega, ?_⟩
    rw [sum_hookLength, sum_level_minDiagram k _ hr]
    congr 1; omega

/-- The first two terms: `hMinClosed n = 2n − 1 + ∑_{2 ≤ k < n} (n − T_k)` for `n ≥ 1`. -/
theorem hMinClosed_eq (n : ℕ) (hn : 1 ≤ n) :
    hMinClosed n = 2 * n - 1 + ∑ k ∈ Ico 2 n, (n - tri k) := by
  rcases Nat.lt_or_ge n 2 with h | h
  · obtain rfl : n = 1 := by omega
    decide
  · rw [hMinClosed, ← sum_range_add_sum_Ico _ h]
    simp [sum_range_succ, tri]
    omega

/-- **Bundle for `prop:binding-period-involution-statistic-hook-minimum`.**
(1) For every `n`, the minimum over Young diagrams with `n` cells of the total hook length is
`hMinClosed n = ∑_{k ≥ 0, T_k ≤ n−1} (n − T_k)`: it is a lower bound and it is attained.
(2) For `n ≥ 1`, `hMinClosed n = 2n − 1 + ∑_{2 ≤ k < n} (n − T_k)`.
(3) At a triangular number, `6 · hMinClosed (T k) = k (k + 1)(2k + 1)` (square pyramidal).
(4) `n² − H_min(n)` equals `1, 4, 8, 14` for `n = 2, 3, 4, 5`. -/
theorem involution_statistic_hook_minimum :
    (∀ n : ℕ,
      (∀ μ : YoungDiagram, μ.cells.card = n → hMinClosed n ≤ ∑ c ∈ μ.cells, hookLength μ c) ∧
      (∃ μ : YoungDiagram, μ.cells.card = n ∧ ∑ c ∈ μ.cells, hookLength μ c = hMinClosed n)) ∧
    (∀ n : ℕ, 1 ≤ n → hMinClosed n = 2 * n - 1 + ∑ k ∈ Ico 2 n, (n - tri k)) ∧
    (∀ k : ℕ, 6 * hMinClosed (tri k) = k * (k + 1) * (2 * k + 1)) ∧
    ([2, 3, 4, 5].map fun n => n ^ 2 - hMinClosed n) = [1, 4, 8, 14] :=
  ⟨hMin_eq_closed, hMinClosed_eq, hMinClosed_tri, by decide⟩

end QOU.MassTheory.InvolutionStatisticHookMinimum
