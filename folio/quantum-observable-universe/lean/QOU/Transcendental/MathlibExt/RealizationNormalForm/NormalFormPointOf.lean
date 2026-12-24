import QOU.Transcendental.MathlibExt.RealizationNormalForm.ChooseFormEq

/-!
# RealizationNormalForm: `normalForm_pointOf`

* `normalForm`: the normal form of a point of the realization.
* `normalForm_pointOf`

Archimedean step: T3 `normalForm_pointOf`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

/-- The normal form of a point of the realization. -/
noncomputable def normalForm : toTop.obj K → ULift.{u} (Σ m : ℕ, (K _⦋m⦌) × simplex.{u} m) :=
  descFun (fun _ x t => ⟨chooseForm x t⟩) fun m n θ x t => by
    obtain ⟨_, y, s, h⟩ := exists_isNormalForm (K.map θ.op x) t
    exact congrArg ULift.up ((chooseForm_eq h).trans (chooseForm_eq h.map).symm)

theorem normalForm_pointOf {x : K _⦋n⦌} {t : simplex.{u} n} {y : K _⦋m⦌} {s : simplex.{u} m}
    (h : IsNormalForm x t y s) : normalForm (pointOf x t) = ⟨⟨m, y, s⟩⟩ :=
  (descFun_pointOf _ _ x t).trans (congrArg ULift.up (chooseForm_eq h))

end SSet
