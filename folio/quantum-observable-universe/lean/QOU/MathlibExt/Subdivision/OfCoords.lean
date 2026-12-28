import QOU.Transcendental.MathlibExt.Subdivision.HomExtCoord

/-!
# Subdivision: `ofCoords`

* `ofCoords`: the point of the simplex with given coordinates.
* `sum_coords`: the coordinates have sum one.
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

variable {n : ℕ}

theorem sum_coords (x : simplex.{u} n) : ∑ i, x.down.1 i = 1 :=
  (Finsupp.sum_fintype _ _ fun _ => rfl).symm.trans x.down.3

/-- The point of the simplex with given coordinates. -/
noncomputable def ofCoords (f : Fin (n + 1) → ℝ) (h₀ : ∀ i, 0 ≤ f i) (h₁ : ∑ i, f i = 1) :
    simplex.{u} n :=
  ⟨⟨Finsupp.equivFunOnFinite.symm f, h₀, (Finsupp.sum_fintype _ _ fun _ => rfl).trans h₁⟩⟩

theorem ofCoords_apply (f : Fin (n + 1) → ℝ) (h₀ : ∀ i, 0 ≤ f i) (h₁ : ∑ i, f i = 1)
    (i : Fin (n + 1)) : (ofCoords.{u} f h₀ h₁).down.1 i = f i := rfl

end TopCat
