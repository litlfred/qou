import MathlibExt.IndiscreteChains
import MathlibExt.SingularChains
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import Mathlib.Topology.MetricSpace.Thickening

/-!
# Subdivision: `hom_ext_coord`

* `simplex`: the topological simplex.
* `hom_ext_coord`

Archimedean step: T3 `hom_ext_coord`
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

/-- The topological simplex. -/
noncomputable abbrev simplex (n : ℕ) : TopCat.{u} := SimplexCategory.toTop.{u}.obj ⦋n⦌

variable {k : Type u} [Ring k] {X Y : TopCat.{u}} {m n l : ℕ}

theorem hom_ext_coord {x y : simplex.{u} n} (h : ∀ i, x.down.1 i = y.down.1 i) : x = y :=
  ULift.ext (Convexity.StdSimplex.ext (Finsupp.ext h))

end TopCat
