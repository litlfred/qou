import Mathlib.RingTheory.TensorProduct.Basic

/-!
# Composition with an isomorphism before the extension of scalars

If a linear map `f : W → U` becomes bijective after its extension `A ⊗ W → U` to a larger ring `A`, so
does `f ∘ e` for a linear isomorphism `e : V ≃ W`.
-/

open TensorProduct

theorem LinearMap.liftBaseChange_comp_bijective {k A V W U : Type*} [CommRing k] [CommRing A]
    [Algebra k A] [AddCommGroup V] [Module k V] [AddCommGroup W] [Module k W] [AddCommGroup U]
    [Module k U] [Module A U] [IsScalarTower k A U] (f : W →ₗ[k] U) (e : V ≃ₗ[k] W)
    (h : Function.Bijective (f.liftBaseChange A)) :
    Function.Bijective ((f ∘ₗ e.toLinearMap).liftBaseChange A) := by
  have h₁ : ⇑((f ∘ₗ e.toLinearMap).liftBaseChange A) =
      f.liftBaseChange A ∘ LinearEquiv.lTensor A e := by
    funext x
    induction x with
    | zero => simp only [map_zero, Function.comp_apply]
    | add x y hx hy => rw [map_add, hx, hy, Function.comp_apply, Function.comp_apply,
        Function.comp_apply, map_add, map_add]
    | tmul a v =>
      rw [Function.comp_apply, LinearEquiv.lTensor_tmul, LinearMap.liftBaseChange_tmul,
        LinearMap.liftBaseChange_tmul, LinearMap.comp_apply, LinearEquiv.coe_coe]
  rw [h₁]
  exact h.comp (LinearEquiv.bijective _)
