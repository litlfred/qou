import QOU.Transcendental.MathlibExt.Subdivision.HomExtCoord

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
def comb (t : simplex.{u} m) (v : Fin (m + 1) → simplex.{u} n) : simplex.{u} n :=
  ⟨⟨fun i => ∑ j : Fin (m + 1), t.down.1 j * (v j).down.1 i, by
    change ∑ i, ∑ j, _ = _
    rw [Finset.sum_comm]
    simp_rw [← Finset.mul_sum]
    have h (j) : ∑ i, (v j).down.1 i = 1 := (v j).down.2
    simp_rw [h, mul_one]
    exact t.down.2⟩⟩

theorem comb_apply (t : simplex.{u} m) (v : Fin (m + 1) → simplex.{u} n) (i : Fin (n + 1)) :
    (comb t v).down.1 i = ∑ j : Fin (m + 1), t.down.1 j * (v j).down.1 i := rfl

end TopCat
