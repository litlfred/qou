import QOU.Transcendental.MathlibExt.Subdivision.HomExtCoord

/-!
# Subdivision: `ofCoords`

* `ofCoords`: the point of the simplex with given coordinates.
* `sum_coords`: the coordinates have sum one.
* `toTop_map_apply`: a structure map adds up the coordinates over its fibres.
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

variable {m n : ℕ}

theorem sum_coords (x : simplex.{u} n) : ∑ i, x.down.1 i = 1 :=
  (Finsupp.sum_fintype _ _ fun _ => rfl).symm.trans x.down.3

/-- The point of the simplex with given coordinates. -/
noncomputable def ofCoords (f : Fin (n + 1) → ℝ) (h₀ : ∀ i, 0 ≤ f i) (h₁ : ∑ i, f i = 1) :
    simplex.{u} n :=
  ⟨⟨Finsupp.equivFunOnFinite.symm f, h₀, (Finsupp.sum_fintype _ _ fun _ => rfl).trans h₁⟩⟩

theorem ofCoords_apply (f : Fin (n + 1) → ℝ) (h₀ : ∀ i, 0 ≤ f i) (h₁ : ∑ i, f i = 1)
    (i : Fin (n + 1)) : (ofCoords.{u} f h₀ h₁).down.1 i = f i := rfl

theorem toTop_map_apply (θ : ⦋n⦌ ⟶ ⦋m⦌) (t : simplex.{u} n) (i : Fin (m + 1)) :
    (SimplexCategory.toTop.{u}.map θ t).down.1 i =
      ∑ j with θ.toOrderHom j = i, t.down.1 j := by
  change (t.down.1.mapDomain _) i = _
  rw [Finsupp.mapDomain, Finsupp.sum_apply, Finsupp.sum_fintype _ _ fun _ => by simp]
  simp only [Finsupp.single_apply, Finset.sum_filter]
  rfl

end TopCat
