import QOU.Transcendental.MathlibExt.IndiscreteSeparation.ContinuousStepFun

/-!
# IndiscreteSeparation: `continuous_level`

* `level`: the measure of the part of `[0, r]` on which the step function `(w, b)` has the value
  `d`.
* `continuous_level`

Archimedean step: T3 `continuous_level`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {n m : ℕ}

variable {D : Type u}

/-! ### The measure of the agreement with a fixed step function -/

/-- The measure of the part of `[0, r]` on which the step function `(w, b)` has the value `d`. -/
noncomputable def level (w : Fin (m + 1) → D) (b : Fin (m + 1) → ℝ) (d : D) (r : ℝ) : ℝ :=
  ∑ j, Set.indicator {j | w j = d} (fun j => min r (stepEnd b j) - min r (stepStart b j)) j

theorem continuous_level (w : Fin (m + 1) → D) (b : Fin (m + 1) → ℝ) (d : D) :
    Continuous (level w b d) := by
  refine continuous_finset_sum _ fun j _ => ?_
  by_cases h : w j = d
  · simp only [Set.indicator_of_mem (show j ∈ {j | w j = d} from h)]
    fun_prop
  · simp only [Set.indicator_of_notMem (show j ∉ {j | w j = d} from h)]
    exact continuous_const

end SSet
