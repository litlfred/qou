import QOU.Transcendental.MathlibExt.Subdivision.SdDegAffineSingle

set_option backward.isDefEq.respectTransparency false

/-!
# Subdivision: `sdDeg_affine`

* `sdDeg_affine`: subdivision of affine chains.

Archimedean step: T3 `sdDeg_affine`
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}} {m n l : ℕ}

/-- Subdivision of affine chains. -/
theorem sdDeg_affine (z : ((SSet.chains k).obj (SSet.indiscrete (simplex.{u} n))).X m) :
    (sdDeg k m).app _ (((SSet.chains k).map (affine n)).f m z) =
      ((SSet.chains k).map (affine n)).f m (SSet.indiscrete.sd k (centre n) m z) := by
  refine LinearMap.congr_fun (f := ((sdDeg k m).app _).hom ∘ₗ
      (((SSet.chains k).map (affine n)).f m).hom)
    (g := (((SSet.chains k).map (affine n)).f m).hom ∘ₗ SSet.indiscrete.sd k (centre n) m)
    ((SSet.chainsBasis _ m).ext fun v => ?_) z
  rw [SSet.chainsBasis_apply]
  exact sdDeg_affine_single v

end TopCat
