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
  refine continuous_uliftUp.comp (Continuous.subtype_mk (continuous_pi fun i => ?_) _)
  refine continuous_finset_sum _ fun j _ => Continuous.mul ?_ continuous_const
  exact (continuous_apply j).comp (continuous_subtype_val.comp continuous_uliftDown)

end TopCat
