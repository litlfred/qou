import QOU.Transcendental.MathlibExt.IndiscreteSeparation.StepSumPush

/-!
# IndiscreteSeparation: `stepFun_pointOf`

* `stepFun`: `stepSum`, as a function on the realization.
* `stepFun_pointOf`

Archimedean step: T3 `stepFun_pointOf`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {n m : ℕ}

variable {D : Type u}

/-- `stepSum`, as a function on the realization. -/
noncomputable def stepFun (W : D → ℝ → ℝ) (p : toTop.obj (indiscrete D)) : ℝ :=
  (descFun (S := ULift.{u} ℝ) (fun _ v t => ⟨stepSum W v (coords t)⟩)
    (fun _ _ θ v t => congrArg ULift.up (stepSum_push W θ v t)) p).down

theorem stepFun_pointOf (W : D → ℝ → ℝ) (v : indiscrete D _⦋n⦌) (t : simplex.{u} n) :
    stepFun W (pointOf v t) = stepSum W v (coords t) :=
  congrArg ULift.down (descFun_pointOf _ _ v t)

end SSet
