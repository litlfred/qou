import QOU.MathlibExt.SmallChains.ContractibleSpaceSimplex

/-!
# SmallChains: `sdIter_affine`

* `sdIter_affine`

Archimedean step: T3 `sdIter_affine`
-/

open CategoryTheory Opposite Simplicial Limits

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X : TopCat.{u}}

theorem sdIter_affine (N m n : ℕ) (z : ((SSet.chains k).obj (SSet.indiscrete (simplex.{u} n))).X m) :
    ((sdIter k N).app _).f m (((SSet.chains k).map (affine n)).f m z) =
      ((SSet.chains k).map (affine n)).f m ((SSet.indiscrete.sd k (centre n) m)^[N] z) := by
  induction N with
  | zero => rfl
  | succ N ih =>
    rw [Function.iterate_succ_apply', ← sdDeg_affine, ← ih]
    rfl

end TopCat
