import QOU.Transcendental.MathlibExt.IndiscreteSeparation.StepFunPointOf

/-!
# IndiscreteSeparation: `continuous_stepFun`

* `continuous_stepFun`

Archimedean step: T3 `continuous_stepFun`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {n m : ℕ}

variable {D : Type u}

theorem continuous_stepFun (W : D → ℝ → ℝ) (hW : ∀ d, Continuous (W d)) :
    Continuous (stepFun W) := by
  rw [continuous_iff]
  intro n v
  simp only [stepFun_pointOf]
  refine continuous_finset_sum _ fun i _ => ((hW _).comp ?_).sub ((hW _).comp ?_)
  · exact continuous_finset_sum _ fun j _ => continuous_coords j
  · exact continuous_finset_sum _ fun j _ => continuous_coords j

end SSet
