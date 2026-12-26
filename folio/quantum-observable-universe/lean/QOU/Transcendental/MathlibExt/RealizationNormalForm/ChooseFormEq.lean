import QOU.Transcendental.MathlibExt.RealizationNormalForm.IsNormalFormMap

/-!
# RealizationNormalForm: `chooseForm_eq`

* `chooseForm`: a choice of a normal form.
* `chooseForm_eq`

Archimedean step: T3 `chooseForm_eq`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

/-- A choice of a normal form. -/
noncomputable def chooseForm (x : K _⦋n⦌) (t : simplex.{u} n) :
    Σ m : ℕ, (K _⦋m⦌) × simplex.{u} m :=
  ⟨_, (exists_isNormalForm x t).choose_spec.choose,
    (exists_isNormalForm x t).choose_spec.choose_spec.choose⟩

theorem chooseForm_eq {x : K _⦋n⦌} {t : simplex.{u} n} {y : K _⦋m⦌} {s : simplex.{u} m}
    (h : IsNormalForm x t y s) : chooseForm x t = ⟨m, y, s⟩ :=
  (exists_isNormalForm x t).choose_spec.choose_spec.choose_spec.unique h

end SSet
