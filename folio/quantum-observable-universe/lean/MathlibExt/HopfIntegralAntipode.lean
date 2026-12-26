/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.AffineGroupPoints

/-!
# The antipode exchanges left and right integrals

`H` is a commutative Hopf algebra over a commutative ring `R`.

* `antipode_antipode`: `S ∘ S = id`.
* `comul_antipode`: `Δ ∘ S = (S ⊗ S) ∘ τ ∘ Δ`, with `τ` the exchange of the two factors.
* `leftIntegral_comp_antipode`: if `I` is a right integral, then `I ∘ S` is a left integral.
* `rightIntegral_eq_zero`: if every left integral on `H` is zero, then so is every right integral.

The first two are the rules `(g⁻¹)⁻¹ = g` and `(g h)⁻¹ = h⁻¹ g⁻¹` in the groups of points of `H`,
applied to the universal points.
-/

open TensorProduct Coalgebra MathlibExt.AffineGroupPoints

namespace MathlibExt.HopfIntegralAntipode

variable {R H : Type*} [CommRing R] [CommRing H] [HopfAlgebra R H]

theorem antipode_antipode (x : H) :
    HopfAlgebra.antipode R (HopfAlgebra.antipode R x) = x := by
  let u : Pts R H H := AlgHom.id R H
  have h : (u⁻¹)⁻¹ = u := inv_inv u
  exact DFunLike.congr_fun (F := H →ₐ[R] H) h x

theorem productMap_include (t : H ⊗[R] H) :
    Algebra.TensorProduct.productMap (R := R) (S := H ⊗[R] H)
      Algebra.TensorProduct.includeLeft Algebra.TensorProduct.includeRight t = t := by
  induction t with
  | zero => rw [map_zero]
  | add a b ha hb => rw [map_add, ha, hb]
  | tmul a b =>
    rw [Algebra.TensorProduct.productMap_apply_tmul, Algebra.TensorProduct.includeLeft_apply,
      Algebra.TensorProduct.includeRight_apply, Algebra.TensorProduct.tmul_mul_tmul, one_mul,
      mul_one]

theorem productMap_include_antipode (t : H ⊗[R] H) :
    Algebra.TensorProduct.productMap (R := R) (S := H ⊗[R] H)
      (Algebra.TensorProduct.includeRight.comp antipodeAlgHom)
      (Algebra.TensorProduct.includeLeft.comp antipodeAlgHom) t =
      TensorProduct.map (HopfAlgebra.antipode R) (HopfAlgebra.antipode R)
        (TensorProduct.comm R H H t) := by
  induction t with
  | zero => rw [map_zero, map_zero, map_zero]
  | add a b ha hb => rw [map_add, map_add, map_add, ha, hb]
  | tmul a b =>
    rw [Algebra.TensorProduct.productMap_apply_tmul, AlgHom.comp_apply, AlgHom.comp_apply,
      Algebra.TensorProduct.includeLeft_apply, Algebra.TensorProduct.includeRight_apply,
      Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one, TensorProduct.comm_tmul,
      TensorProduct.map_tmul, antipodeAlgHom_apply, antipodeAlgHom_apply]

theorem comul_antipode (x : H) :
    comul (R := R) (HopfAlgebra.antipode R x) =
      TensorProduct.map (HopfAlgebra.antipode R) (HopfAlgebra.antipode R)
        (TensorProduct.comm R H H (comul x)) := by
  let i : Pts R H (H ⊗[R] H) := Algebra.TensorProduct.includeLeft
  let j : Pts R H (H ⊗[R] H) := Algebra.TensorProduct.includeRight
  have h : (i * j)⁻¹ = j⁻¹ * i⁻¹ := mul_inv_rev i j
  have hx := DFunLike.congr_fun (F := H →ₐ[R] H ⊗[R] H) h x
  exact (productMap_include _).symm.trans (hx.trans (productMap_include_antipode _))

/-- If `I` is a right integral, `(I ⊗ id) Δ x = I(x) 1`, then `I ∘ S` is a left integral. -/
theorem leftIntegral_comp_antipode (I : H →ₗ[R] R)
    (hI : ∀ x : H, TensorProduct.lid R H (I.rTensor H (comul x)) = algebraMap R H (I x)) (x : H) :
    TensorProduct.rid R H ((I ∘ₗ HopfAlgebra.antipode R).lTensor H (comul x)) =
      algebraMap R H ((I ∘ₗ HopfAlgebra.antipode R) x) := by
  have key : ∀ t : H ⊗[R] H, HopfAlgebra.antipode R
      (TensorProduct.rid R H ((I ∘ₗ HopfAlgebra.antipode R).lTensor H t)) =
      TensorProduct.lid R H (I.rTensor H (TensorProduct.map (HopfAlgebra.antipode R)
        (HopfAlgebra.antipode R) (TensorProduct.comm R H H t))) := fun t => by
    induction t with
    | zero => simp
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul a b => simp
  have h := key (comul x)
  rw [← comul_antipode, hI] at h
  rw [← antipode_antipode (R := R) (TensorProduct.rid R H _), h]
  exact (antipodeAlgHom (R := R) (H := H)).commutes _

/-- If every left integral on `H` is zero, then every right integral on `H` is zero. -/
theorem rightIntegral_eq_zero
    (h0 : ∀ J : H →ₗ[R] R, (∀ x : H, TensorProduct.rid R H (J.lTensor H (comul x)) =
      algebraMap R H (J x)) → J = 0)
    (I : H →ₗ[R] R)
    (hI : ∀ x : H, TensorProduct.lid R H (I.rTensor H (comul x)) = algebraMap R H (I x)) :
    I = 0 := by
  ext x
  have h := LinearMap.congr_fun (h0 _ (leftIntegral_comp_antipode I hI))
    (HopfAlgebra.antipode R x)
  rwa [LinearMap.comp_apply, antipode_antipode] at h

end MathlibExt.HopfIntegralAntipode
