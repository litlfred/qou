import MathlibExt.DualQuasiBialgebra.OfBialgebra

/-!
# The tensor product of comodules is linear in the maps

For a bialgebra over a commutative ring `R`, the tensor product of its comodules is additive and `R`-linear in the maps.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory

namespace DualQuasiBialgebra.Comod

universe u w
variable {R : Type u} {H : Type w} [CommRing R] [Ring H] [Bialgebra R H]

/-- The tensor product of comodules is additive in the maps. -/
instance : MonoidalPreadditive (Comod (ofBialgebra R H)) where
  whiskerLeft_zero := Hom.ext (TensorProduct.ext' fun _ _ => TensorProduct.tmul_zero _ _)
  zero_whiskerRight := Hom.ext (TensorProduct.ext' fun _ _ => TensorProduct.zero_tmul _ _)
  whiskerLeft_add _ _ := Hom.ext (TensorProduct.ext' fun _ _ => TensorProduct.tmul_add _ _ _)
  add_whiskerRight _ _ := Hom.ext (TensorProduct.ext' fun _ _ => TensorProduct.add_tmul _ _ _)

/-- The tensor product of comodules is linear in the maps. -/
instance : MonoidalLinear R (Comod (ofBialgebra R H)) where
  whiskerLeft_smul _ _ _ _ _ := Hom.ext (TensorProduct.ext' fun _ _ => TensorProduct.tmul_smul _ _ _)
  smul_whiskerRight _ _ _ _ _ := Hom.ext (TensorProduct.ext' fun _ _ => (TensorProduct.smul_tmul' _ _ _).symm)

/-- The associator of comodules on elements. -/
theorem assoc_hom_lin_apply (X Y Z : Comod (ofBialgebra R H)) (t : (X.carrier ⊗[R] Y.carrier) ⊗[R] Z.carrier) :
    (α_ X Y Z).hom.lin t = TensorProduct.assoc R X.carrier Y.carrier Z.carrier t :=
  assocEquiv_ofBialgebra X.coaction Y.coaction Z.coaction t

/-- The inverse associator of comodules on elements. -/
theorem assoc_inv_lin_apply (X Y Z : Comod (ofBialgebra R H))
    (t : X.carrier ⊗[R] (Y.carrier ⊗[R] Z.carrier)) :
    (α_ X Y Z).inv.lin t = (TensorProduct.assoc R X.carrier Y.carrier Z.carrier).symm t := by
  have h := congrArg (fun f => Hom.lin f ((TensorProduct.assoc R X.carrier Y.carrier Z.carrier).symm t))
    (α_ X Y Z).hom_inv_id
  have h1 := assocEquiv_ofBialgebra X.coaction Y.coaction Z.coaction
    ((TensorProduct.assoc R X.carrier Y.carrier Z.carrier).symm t)
  rw [LinearEquiv.apply_symm_apply] at h1
  exact (congrArg (α_ X Y Z).inv.lin h1).symm.trans h

end DualQuasiBialgebra.Comod
