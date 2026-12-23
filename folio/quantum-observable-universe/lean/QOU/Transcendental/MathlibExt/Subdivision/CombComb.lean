import QOU.Transcendental.MathlibExt.Subdivision.CombApply

/-!
# Subdivision: `comb_comb`

* `comb_comb`

Archimedean step: T3 `comb_comb`
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}} {m n l : ℕ}

theorem comb_comb (s : simplex.{u} l) (w : Fin (l + 1) → simplex.{u} m)
    (v : Fin (m + 1) → simplex.{u} n) : comb (comb s w) v = comb s fun i => comb (w i) v := by
  refine hom_ext_coord fun i => ?_
  simp only [comb_apply, Finset.sum_mul, Finset.mul_sum, mul_assoc]
  exact Finset.sum_comm

end TopCat
