import QOU.Transcendental.MathlibExt.RealizationNormalForm.IsNormalFormSelf

/-!
# RealizationNormalForm: `IsNormalForm.interior`

* `IsNormalForm.interior`

Archimedean step: T3 `IsNormalForm.interior`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

theorem IsNormalForm.interior {x : K _⦋n⦌} {t : simplex.{u} n} {y : K _⦋m⦌} {s : simplex.{u} m}
    (h : IsNormalForm x t y s) : Interior s := by
  obtain ⟨_, l, θ, r, σ, _, i, _, e, _, rfl⟩ := h
  exact i.push σ (SimplexCategory.epi_iff_surjective.mp e)

end SSet
