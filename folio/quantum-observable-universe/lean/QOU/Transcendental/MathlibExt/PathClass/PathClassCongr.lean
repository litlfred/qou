import QOU.MathlibExt.PathClass.FgCongr

/-!
# PathClass: `pathClass_congr`

* `pathClass_congr`: paths with the same values have the same class.

Archimedean step: T3 `pathClass_congr`
-/

open CategoryTheory unitInterval

universe u

variable {X : Type u} [TopologicalSpace X] {x y z x' y' : X}

/-- Paths with the same values have the same class. -/
theorem pathClass_congr {γ : Path x y} {γ' : Path x' y'} (h : ∀ t, γ t = γ' t) (hx : x = x')
    (hy : y = y') :
    pathClass γ = eqToHom (fg_congr hx) ≫ pathClass γ' ≫ eqToHom (fg_congr hy.symm) := by
  subst hx hy
  obtain rfl : γ = γ' := Path.ext (funext h)
  simp
