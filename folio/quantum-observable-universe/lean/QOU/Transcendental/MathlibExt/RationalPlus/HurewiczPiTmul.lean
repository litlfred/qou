import QOU.Transcendental.MathlibExt.RationalPlus.HomologyEquivNaturality

/-!
# RationalPlus: `hurewiczPi_tmul`

* `hurewiczPi`: **The Hurewicz map** `k ⊗ π_(n+2)(X, x) → H_(n+2)(X; k)` of a pointed space.
* `hurewiczPi_tmul`

Archimedean step: T3 `hurewiczPi_tmul`
-/

open CategoryTheory Opposite Simplicial TensorProduct SSet groupHomology

universe u

namespace TopCat

variable {X Y : TopCat.{u}} (k : Type u) [CommRing k]

/-- **The Hurewicz map** `k ⊗ π_(n+2)(X, x) → H_(n+2)(X; k)` of a pointed space. -/
noncomputable def hurewiczPi (X : TopCat.{u}) (x : X) (n : ℕ) :
    k ⊗[ℤ] Additive (HomotopyGroup.Pi (n + 2) X x) →ₗ[k] SSet.H k (toSSet.obj X) (n + 2) :=
  hurewiczTensor k (singVertex x) n ∘ₗ
    (AlgebraTensorModule.congr (LinearEquiv.refl k k)
      (MulEquiv.toAdditive (piIso (n + 1) X x)).toIntLinearEquiv).toLinearMap

theorem hurewiczPi_tmul (x : X) (n : ℕ) (r : k) (a : HomotopyGroup.Pi (n + 2) X x) :
    hurewiczPi k X x n (r ⊗ₜ Additive.ofMul a) =
      hurewiczTensor k (singVertex x) n (r ⊗ₜ Additive.ofMul (piIso (n + 1) X x a)) := rfl

end TopCat
