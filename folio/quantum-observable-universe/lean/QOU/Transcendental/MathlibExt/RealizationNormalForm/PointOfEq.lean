import QOU.Transcendental.MathlibExt.RealizationNormalForm.NormalFormPointOf

/-!
# RealizationNormalForm: `IsNormalForm.pointOf_eq`

* `IsNormalForm.pointOf_eq`

Archimedean step: T3 `IsNormalForm.pointOf_eq`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

theorem IsNormalForm.pointOf_eq {x : K _⦋n⦌} {t : simplex.{u} n} {y : K _⦋m⦌} {s : simplex.{u} m}
    (h : IsNormalForm x t y s) : pointOf x t = pointOf y s := by
  obtain ⟨_, l, θ, r, σ, _, _, rfl, _, e, rfl⟩ := h
  rw [← pointOf_map, e, pointOf_map]

end SSet
