import QOU.Transcendental.MathlibExt.Subdivision.ContinuousComb

/-!
# Subdivision: `comb_vertices`

* `vertices`: the vertices of the simplex.
* `comb_vertices`

Archimedean step: T3 `comb_vertices`
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}} {m n l : ℕ}

/-- The vertices of the simplex. -/
def vertices (n : ℕ) (j : Fin (n + 1)) : simplex.{u} n :=
  ⟨⟨Pi.single j 1, show ∑ _, _ = _ by simp⟩⟩

theorem comb_vertices (t : simplex.{u} n) : comb t (vertices n) = t := by
  refine hom_ext_coord fun i => ?_
  rw [comb_apply]
  simp [vertices, Pi.single_apply]

end TopCat
