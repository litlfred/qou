import QOU.Transcendental.MathlibExt.Subdivision.SdDegBd

/-!
# Barycentric subdivision of singular chains

* `TopCat.comb`: the affine combination of points of a simplex.
* `TopCat.sd`: the subdivision operator on singular chains, natural in the space.
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}} {m n l : ℕ}

variable (k) in
/-- Barycentric subdivision, a natural chain map. -/
noncomputable def sd : chains.{u} k ⟶ chains k where
  app X :=
    { f := fun n => (sdDeg k n).app X
      comm' := fun i j h => by
        obtain rfl : j + 1 = i := h
        exact NatTrans.congr_app (sdDeg_bd j) X }
  naturality X Y f := HomologicalComplex.hom_ext _ _ fun n => (sdDeg k n).naturality f

end TopCat
