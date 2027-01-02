import QOU.Transcendental.MathlibExt.Subdivision.ContinuousSimplexIff
import QOU.Transcendental.MathlibExt.Subdivision.CombComb

/-!
# Subdivision: `continuous_comb`

* `continuous_comb`

Archimedean step: T3 `continuous_comb`
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}} {m n l : ℕ}

theorem continuous_comb (v : Fin (m + 1) → simplex.{u} n) : Continuous fun t => comb t v := by
  refine continuous_simplex_iff.mpr fun i => ?_
  change Continuous fun t : simplex.{u} m => ∑ j : Fin (m + 1), t.down.1 j * (v j).down.1 i
  exact continuous_finsetSum _ fun j _ => (continuous_simplex_iff.mp continuous_id j).mul continuous_const

end TopCat
