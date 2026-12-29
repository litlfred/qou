import MathlibExt.HomotopyGroupFunctor
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.Topology.Category.TopCat.Basic
import Mathlib.RingTheory.TensorProduct.Maps

/-!
# Homotopy groups with coefficients

* `piTensor`: the map `k ⊗ π_(n+2)(X, x) → k ⊗ π_(n+2)(Y, y)` of a map of pointed spaces.
* `piTensor_bijective`: it is bijective if the map of homotopy groups is.
-/

open CategoryTheory TensorProduct

universe u

namespace TopCat

variable {X Y : TopCat.{u}} (k : Type u) [CommRing k]

/-- The map `k ⊗ π_(n+2)(X, x) → k ⊗ π_(n+2)(Y, y)` of a map of pointed spaces. -/
noncomputable def piTensor (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y) (n : ℕ) :
    k ⊗[ℤ] Additive (HomotopyGroup.Pi (n + 2) X x) →ₗ[k]
      k ⊗[ℤ] Additive (HomotopyGroup.Pi (n + 2) Y y) :=
  AlgebraTensorModule.map LinearMap.id
    (MonoidHom.toAdditive (HomotopyGroupFunctor.homotopyGroupHom f.hom h)).toIntLinearMap

/-- It is bijective if the map of homotopy groups is. -/
theorem piTensor_bijective (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y) (n : ℕ)
    (hf : Function.Bijective (HomotopyGroupFunctor.homotopyGroupMap (N := Fin (n + 2)) f.hom h)) :
    Function.Bijective (piTensor k f h n) := by
  let g : Additive (HomotopyGroup.Pi (n + 2) X x) →ₗ[ℤ] Additive (HomotopyGroup.Pi (n + 2) Y y) :=
    (MonoidHom.toAdditive (HomotopyGroupFunctor.homotopyGroupHom f.hom h)).toIntLinearMap
  have hg : Function.Bijective g := hf
  have e : ⇑(piTensor k f h n) = (LinearEquiv.ofBijective g hg).lTensor k := funext fun t => by
    induction t using TensorProduct.induction_on with
    | zero => rw [map_zero, map_zero]
    | add a b ha hb => rw [map_add, map_add, ha, hb]
    | tmul r a => rfl
  rw [e]
  exact LinearEquiv.bijective _

end TopCat
