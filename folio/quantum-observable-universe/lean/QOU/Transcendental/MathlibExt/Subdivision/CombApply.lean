import QOU.MathlibExt.Subdivision.OfCoords

/-!
# Subdivision: `comb_apply`

* `comb`: the convex combination of `m + 1` points of a simplex with coefficients in a simplex.
* `comb_apply`

Archimedean step: T3 `comb_apply`
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}} {m n l : ℕ}

/-- The convex combination of `m + 1` points of a simplex with coefficients in a simplex. -/
noncomputable def comb (t : simplex.{u} m) (v : Fin (m + 1) → simplex.{u} n) : simplex.{u} n :=
  ofCoords (fun i => ∑ j : Fin (m + 1), t.down.1 j * (v j).down.1 i)
    (fun i => Finset.sum_nonneg fun j _ => mul_nonneg (t.down.2 j) ((v j).down.2 i)) (by
    rw [Finset.sum_comm]
    simp_rw [← Finset.mul_sum, sum_coords, mul_one]
    exact sum_coords t)

theorem comb_apply (t : simplex.{u} m) (v : Fin (m + 1) → simplex.{u} n) (i : Fin (n + 1)) :
    (comb t v).down.1 i = ∑ j : Fin (m + 1), t.down.1 j * (v j).down.1 i := rfl

end TopCat
