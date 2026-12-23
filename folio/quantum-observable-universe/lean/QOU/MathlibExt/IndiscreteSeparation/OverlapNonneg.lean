import QOU.Transcendental.MathlibExt.IndiscreteSeparation.ContinuousLevel

/-!
# IndiscreteSeparation: `overlap_nonneg`

* `overlap_nonneg`
* `step_le`
* `level_sub`
* `level_add_le`: two different values are taken on disjoint sets.
* `le_level`: a step function agrees with itself on the whole interval.
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {n m : ℕ}

variable {D : Type u}

theorem overlap_nonneg {r r' a b : ℝ} (h : r ≤ r') (h' : a ≤ b) :
    0 ≤ (min r' b - min r' a) - (min r b - min r a) := by
  rcases le_total r a with h1 | h1 <;> rcases le_total r b with h2 | h2 <;>
    rcases le_total r' a with h3 | h3 <;> rcases le_total r' b with h4 | h4 <;>
    simp only [min_eq_left, min_eq_right, h1, h2, h3, h4] <;> linarith

variable {w : Fin (m + 1) → D} {b : Fin (m + 1) → ℝ}

theorem step_le (hb : ∀ j, 0 ≤ b j) (j : Fin (m + 1)) : stepStart b j ≤ stepEnd b j := by
  rw [stepEnd_eq]; linarith [hb j]

theorem level_sub (d : D) (r r' : ℝ) : level w b d r' - level w b d r =
    ∑ j, Set.indicator {j | w j = d} (fun j => (min r' (stepEnd b j) - min r' (stepStart b j)) -
      (min r (stepEnd b j) - min r (stepStart b j))) j := by
  rw [level, level, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun j _ => ?_
  exact (congrFun (Set.indicator_sub _ _ _) j).symm

/-- Two different values are taken on disjoint sets. -/
theorem level_add_le (hb : ∀ j, 0 ≤ b j) {d d' : D} (hd : d ≠ d') {r r' : ℝ} (h₀ : 0 ≤ r)
    (h : r ≤ r') :
    (level w b d r' - level w b d r) + (level w b d' r' - level w b d' r) ≤ r' - r := by
  rw [level_sub, level_sub, ← Finset.sum_add_distrib]
  have e : ∑ j, ((min r' (stepEnd b j) - min r' (stepStart b j)) -
      (min r (stepEnd b j) - min r (stepStart b j))) ≤ r' - r := by
    rw [Finset.sum_sub_distrib, sum_increment_univ b (min r'), sum_increment_univ b (min r),
      min_eq_right (h₀.trans h), min_eq_right h₀]
    rcases le_total r (∑ j, b j) with h1 | h1 <;> rcases le_total r' (∑ j, b j) with h2 | h2 <;>
      simp only [min_eq_left, min_eq_right, h1, h2] <;> linarith
  refine (Finset.sum_le_sum fun j _ => ?_).trans e
  have hj := overlap_nonneg h (step_le hb j)
  by_cases h1 : w j = d
  · rw [Set.indicator_of_mem (show j ∈ {j | w j = d} from h1),
      Set.indicator_of_notMem (show j ∉ {j | w j = d'} from fun h2 => hd (h1.symm.trans h2)),
      add_zero]
  · rw [Set.indicator_of_notMem (show j ∉ {j | w j = d} from h1), zero_add]
    by_cases h2 : w j = d'
    · rw [Set.indicator_of_mem (show j ∈ {j | w j = d'} from h2)]
    · rw [Set.indicator_of_notMem (show j ∉ {j | w j = d'} from h2)]; exact hj

/-- A step function agrees with itself on the whole interval. -/
theorem le_level (hb : ∀ j, 0 ≤ b j) (i : Fin (m + 1)) :
    b i ≤ level w b (w i) (stepEnd b i) - level w b (w i) (stepStart b i) := by
  have h := step_le hb i
  rw [level_sub]
  refine le_trans ?_ (Finset.single_le_sum (fun j _ => ?_) (Finset.mem_univ i))
  swap
  · by_cases h2 : w j = w i
    · rw [Set.indicator_of_mem (show j ∈ {j | w j = w i} from h2)]
      exact overlap_nonneg h (step_le hb j)
    · rw [Set.indicator_of_notMem (show j ∉ {j | w j = w i} from h2)]
  rw [Set.indicator_of_mem (show i ∈ {j | w j = w i} from rfl), min_self, min_self,
    min_eq_right h, min_eq_left h]
  linarith [stepEnd_eq b i]

end SSet
