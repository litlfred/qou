import QOU.MassTheory.HookMinimumExact

/-!
# `QOU.MassTheory.HookMinimumCount` — the partitions of least total hook length

Write `n = T_k + r` with `r ≤ k + 1`, where `T_k = k(k+1)/2`. `InvolutionStatisticHookMinimum`
gives the least total hook length `H_min(n)` of a partition of `n` and one partition that has it.
This file finds all of them:

* `sum_level_eq_hMin_iff`: a set of `n` cells has least total level exactly when it contains the
  staircase `(k, k − 1, …, 1)` and lies in the staircase `(k + 1, k, …, 1)`;
* `card_minimisers`: so the partitions of `n` with total hook length `H_min(n)` number
  `(k + 1).choose r`: any `r` of the `k + 1` cells next to the staircase can be added.

The minimiser is therefore unique exactly at the triangular numbers.

## Method

`level c + (k + 1 − level c)₊ = (k + 1) + (level c − (k + 1))₊` for every cell `c`. The sum over a
set `s` is `sum_level_excess`: the total level is a constant that depends on `#s` only, plus the
levels in excess of `k + 1`, plus the deficits of the staircase cells that `s` misses.
-/

namespace QOU.MassTheory.HookMinimumCount

open Finset QOU.MassTheory.InvolutionStatisticHookMinimum QOU.MassTheory.HookMinimumExact

/-- The total deficit `∑ (k + 1 − level c)` of the staircase `(k, k − 1, …, 1)`. -/
def deficit (k : ℕ) : ℕ := ∑ c ∈ cellsLE k, (k + 1 - level c)

theorem six_deficit (k : ℕ) : 6 * deficit k = k * (k + 1) * (k + 2) := by
  have h : deficit k + ∑ c ∈ cellsLE k, level c = (k + 1) * tri k := by
    rw [deficit, ← sum_add_distrib, ← card_cellsLE k, mul_comm, ← smul_eq_mul, ← sum_const]
    refine sum_congr rfl fun c hc => ?_
    have := mem_cellsLE.1 hc
    omega
  rw [sum_level_cellsLE] at h
  have h1 := hMinClosed_tri k
  have h2 := two_tri k
  nlinarith

/-- **The total level of a set of cells**, as a constant plus two non-negative corrections. -/
theorem sum_level_excess (s : Finset (ℕ × ℕ)) (k : ℕ) :
    ∑ c ∈ s, level c + deficit k =
      (k + 1) * s.card + ∑ c ∈ s, (level c - (k + 1)) + ∑ c ∈ cellsLE k \ s, (k + 1 - level c) := by
  have h1 : ∑ c ∈ s, level c + ∑ c ∈ s, (k + 1 - level c) =
      (k + 1) * s.card + ∑ c ∈ s, (level c - (k + 1)) := by
    rw [mul_comm, ← smul_eq_mul, ← sum_const, ← sum_add_distrib, ← sum_add_distrib]
    exact sum_congr rfl fun c _ => by omega
  have h2 : ∑ c ∈ s, (k + 1 - level c) = ∑ c ∈ cellsLE k ∩ s, (k + 1 - level c) := by
    refine (sum_subset inter_subset_right fun c hc hn => ?_).symm
    have : ¬ level c ≤ k := fun h => hn (mem_inter.2 ⟨mem_cellsLE.2 h, hc⟩)
    omega
  have h3 := sum_inter_add_sum_sdiff (cellsLE k) s fun c => k + 1 - level c
  rw [deficit]
  omega

/-- **The sets of least total level.** For `T_k ≤ n ≤ T_{k+1}`, a set of `n` cells has total level
`H_min(n)` exactly when it lies between the staircases of `k` and of `k + 1` rows. -/
theorem sum_level_eq_hMin_iff (s : Finset (ℕ × ℕ)) (k : ℕ) (h1 : tri k ≤ s.card)
    (h2 : s.card ≤ tri (k + 1)) :
    ∑ c ∈ s, level c = hMinClosed s.card ↔ cellsLE k ⊆ s ∧ s ⊆ cellsLE (k + 1) := by
  have hx := sum_level_excess s k
  have h6 := six_hMin s.card k h1 h2
  have hd := six_deficit k
  have hc : hMinClosed s.card + deficit k = (k + 1) * s.card := by nlinarith
  have hiff : ∑ c ∈ s, level c = hMinClosed s.card ↔
      ∑ c ∈ s, (level c - (k + 1)) = 0 ∧ ∑ c ∈ cellsLE k \ s, (k + 1 - level c) = 0 := by
    omega
  rw [hiff, sum_eq_zero_iff, sum_eq_zero_iff]
  constructor
  · rintro ⟨ha, hb⟩
    refine ⟨fun c hc' => ?_, fun c hc' => mem_cellsLE.2 ?_⟩
    · by_contra hn
      have := hb c (mem_sdiff.2 ⟨hc', hn⟩)
      have := mem_cellsLE.1 hc'
      omega
    · have := ha c hc'
      omega
  · rintro ⟨ha, hb⟩
    refine ⟨fun c hc' => ?_, fun c hc' => ?_⟩
    · have := mem_cellsLE.1 (hb hc')
      omega
    · exact absurd (ha (mem_sdiff.1 hc').1) (mem_sdiff.1 hc').2

/-- The staircase `(k, k − 1, …, 1)` with a set `t` of cells of level `k + 1` added. -/
def addCells (k : ℕ) (t : Finset (ℕ × ℕ)) (ht : t ⊆ antidiagonal k) : YoungDiagram where
  cells := cellsLE k ∪ t
  isLowerSet := by
    intro a b hba hb
    simp only [coe_union, Set.mem_union, mem_coe] at hb ⊢
    obtain ⟨h1, h2⟩ := Prod.mk_le_mk.1 hba
    rcases hb with hb | hb
    · left; rw [mem_cellsLE] at hb ⊢; simp only [level] at hb ⊢; omega
    · have ha := mem_antidiagonal.1 (ht hb)
      by_cases h : level b ≤ k
      · exact Or.inl (mem_cellsLE.2 h)
      · right
        simp only [level] at h
        rwa [show b = a from Prod.ext (by omega) (by omega)]

theorem disjoint_cellsLE (k : ℕ) {t : Finset (ℕ × ℕ)} (ht : t ⊆ antidiagonal k) :
    Disjoint (cellsLE k) t :=
  disjoint_left.2 fun c hc hc' => by
    have h1 := mem_cellsLE.1 hc
    have h2 := mem_antidiagonal.1 (ht hc')
    simp only [level] at h1
    omega

theorem cellsLE_succ (k : ℕ) : cellsLE (k + 1) = cellsLE k ∪ antidiagonal k := by
  rw [cellsLE, range_add_one, biUnion_insert, union_comm, ← cellsLE]

theorem cellsLE_subset_succ (k : ℕ) : cellsLE k ⊆ cellsLE (k + 1) := by
  rw [cellsLE_succ]; exact subset_union_left

/-- **The number of partitions of least total hook length:** for `n = T_k + r` with `r ≤ k + 1`
there are `(k + 1).choose r` of them. -/
theorem card_minimisers (n k r : ℕ) (hn : n = tri k + r) (hr : r ≤ k + 1)
    [Fintype {μ : YoungDiagram // μ.cells.card = n}] :
    (univ.filter fun μ : {μ : YoungDiagram // μ.cells.card = n} =>
      ∑ c ∈ μ.1.cells, hookLength μ.1 c = hMinClosed n).card = (k + 1).choose r := by
  have key : ∀ μ : YoungDiagram, μ.cells.card = n →
      (∑ c ∈ μ.cells, hookLength μ c = hMinClosed n ↔
        cellsLE k ⊆ μ.cells ∧ μ.cells ⊆ cellsLE (k + 1)) := by
    intro μ hμ
    rw [sum_hookLength, ← hμ]
    exact sum_level_eq_hMin_iff _ k (by omega) (by simp only [tri]; omega)
  rw [show (k + 1).choose r = (powersetCard r (antidiagonal k)).card by
    rw [card_powersetCard, Nat.card_antidiagonal]]
  have hcard : ∀ t (ht : t ∈ powersetCard r (antidiagonal k)),
      (addCells k t (mem_powersetCard.1 ht).1).cells.card = n := by
    intro t ht
    obtain ⟨h1, h2⟩ := mem_powersetCard.1 ht
    show (cellsLE k ∪ t).card = n
    rw [card_union_of_disjoint (disjoint_cellsLE k h1), card_cellsLE, h2, hn]
  refine card_bij' (fun μ _ => μ.1.cells \ cellsLE k)
    (fun t ht => ⟨addCells k t (mem_powersetCard.1 ht).1, hcard t ht⟩) ?_ ?_ ?_ ?_
  · intro μ hμ
    obtain ⟨h1, h2⟩ := (key μ.1 μ.2).1 (mem_filter.1 hμ).2
    refine mem_powersetCard.2 ⟨?_, ?_⟩
    · rw [cellsLE_succ] at h2
      exact fun c hc => (mem_union.1 (h2 (mem_sdiff.1 hc).1)).resolve_left (mem_sdiff.1 hc).2
    · rw [card_sdiff_of_subset h1, μ.2, card_cellsLE]
      omega
  · intro t ht
    obtain ⟨h1, _⟩ := mem_powersetCard.1 ht
    refine mem_filter.2 ⟨mem_univ _, (key _ (hcard t ht)).2 ⟨subset_union_left, ?_⟩⟩
    show cellsLE k ∪ t ⊆ _
    rw [cellsLE_succ]
    exact union_subset_union_right h1
  · intro μ hμ
    obtain ⟨h1, _⟩ := (key μ.1 μ.2).1 (mem_filter.1 hμ).2
    refine Subtype.ext (YoungDiagram.ext ?_)
    show cellsLE k ∪ (μ.1.cells \ cellsLE k) = _
    rw [union_sdiff_of_subset h1]
  · intro t ht
    exact union_sdiff_cancel_left (disjoint_cellsLE k (mem_powersetCard.1 ht).1)

end QOU.MassTheory.HookMinimumCount
