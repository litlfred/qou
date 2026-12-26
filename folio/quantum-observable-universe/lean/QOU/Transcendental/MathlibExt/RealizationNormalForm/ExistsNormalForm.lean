import QOU.Transcendental.MathlibExt.RealizationNormalForm.Interior

/-!
# RealizationNormalForm: `exists_normalForm`

* `exists_normalForm`: **Normal form.** Every point of the realization is `[y, s]` with `y`
  nondegenerate and `s` in the interior of the simplex.

Archimedean step: T3 `exists_normalForm`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

/-- **Normal form.** Every point of the realization is `[y, s]` with `y` nondegenerate and `s` in the
interior of the simplex. -/
theorem exists_normalForm (p : toTop.obj K) : ∃ (m : ℕ) (y : K _⦋m⦌) (s : simplex.{u} m),
    y ∈ K.nonDegenerate m ∧ Interior s ∧ pointOf y s = p := by
  obtain ⟨n, x, t, rfl⟩ := exists_pointOf p
  obtain ⟨m, y, s, h⟩ := exists_isNormalForm x t
  exact ⟨m, y, s, h.1, h.interior, h.pointOf_eq.symm⟩

end SSet
