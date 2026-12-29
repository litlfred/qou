import MathlibExt.FibreCoend

/-!
# The two legs of a matrix coefficient lie in the same channel

`t_X(ψ, x)` in the coend of a fibre functor has two legs, `ψ` and `x`. Dinaturality moves every
morphism of `C` from one leg to the other. Hence:

* `coeff_channel_ne`: if `f ≫ e` is zero, a coefficient whose first leg is in the image of `e` and
  whose second leg is in the image of `f` vanishes. For the idempotents of a decomposition of `X`,
  the first and the second leg always lie in the same summand.
* `coeff_factor`: a channel that factors through `Y` is a coefficient of `Y`, in both legs.
* `coeff_singlet`: a channel that factors through the unit object is a scalar, so its second leg
  carries nothing. `coeff_singlet_right` is the same with the legs exchanged.
* `mul_singlet`, `mul_singlet_eq_zero`: the same for a product of two coefficients. If the form
  `p : X ⊗ Y ⟶ 𝟙` vanishes on the second legs, the singlet of the first legs vanishes too.

No basis of `F X` is chosen and `C` need not be braided.
-/

set_option autoImplicit false

namespace MathlibExt.FibreCoend

open CategoryTheory MonoidalCategory TensorProduct Module

universe w v u

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  {F : FibreFunctor.{w, v, u} R C}

/-- **Different channels do not pair.** -/
theorem coeff_channel_ne {X Y Z : C} (f : X ⟶ Y) (e : Y ⟶ Z) (h : ∀ x, F.map (f ≫ e) x = 0)
    (ψ : Dual R (F.obj Z)) (x : F.obj X) :
    coeff Y (ψ ∘ₗ F.map e) (F.map f x) = 0 := by
  rw [coeff_dinat, ← F.map_comp, h, map_zero]

/-- A channel that factors through `Y` is a coefficient of `Y` in both legs. -/
theorem coeff_factor {X Y Z : C} (p : X ⟶ Y) (i : Y ⟶ Z) (ψ : Dual R (F.obj Z)) (x : F.obj X) :
    coeff X (ψ ∘ₗ F.map (p ≫ i)) x = coeff Y (ψ ∘ₗ F.map i) (F.map p x) := by
  rw [← coeff_dinat]
  congr 2
  exact LinearMap.ext fun y => by simp [F.map_comp]

/-- **A singlet has a trivial second leg**: the coefficient is the value of the form `p` on the
second leg, times the unit. -/
theorem coeff_singlet {X : C} (p : X ⟶ 𝟙_ C) (x : F.obj X) :
    coeff X (F.unit.symm.toLinearMap ∘ₗ F.map p) x = F.unit.symm (F.map p x) • (1 : Coend F) := by
  rw [coeff_dinat, one_eq, ← map_smul]
  congr 1
  rw [← map_smul, smul_eq_mul, mul_one, LinearEquiv.apply_symm_apply]

/-- **The same on the other side**: if the second leg is a singlet `i : 𝟙 ⟶ X`, the coefficient is a
scalar, the value of the first leg on that singlet. -/
theorem coeff_singlet_right {X : C} (i : 𝟙_ C ⟶ X) (ψ : Dual R (F.obj X)) :
    coeff X ψ (F.map i (F.unit 1)) = ψ (F.map i (F.unit 1)) • (1 : Coend F) := by
  rw [← coeff_dinat, one_eq, ← LinearMap.smul_apply, ← map_smul]
  congr 2
  refine LinearMap.ext fun a => ?_
  obtain ⟨r, rfl⟩ := F.unit.surjective a
  have : F.unit r = r • F.unit 1 := by rw [← map_smul, smul_eq_mul, mul_one]
  simp only [LinearMap.comp_apply, LinearMap.smul_apply, LinearEquiv.coe_coe,
    LinearEquiv.symm_apply_apply, smul_eq_mul]
  rw [this, map_smul, map_smul, smul_eq_mul, mul_comm]

/-- The product of two coefficients with the first legs contracted by `p` is `p` of the second
legs. The contraction is written with the dual bases of `F X` and `F Y`. -/
theorem mul_singlet {X Y : C} (p : X ⊗ Y ⟶ 𝟙_ C) (x : F.obj X) (y : F.obj Y) :
    ∑ i, ∑ j, F.unit.symm (F.map p (F.mu X Y (F.e X i ⊗ₜ F.e Y j))) •
        (coeff X (F.e' X i) x * coeff Y (F.e' Y j) y) =
      F.unit.symm (F.map p (F.mu X Y (x ⊗ₜ y))) • (1 : Coend F) := by
  rw [← coeff_singlet]
  have h : F.unit.symm.toLinearMap ∘ₗ F.map p = ∑ i, ∑ j,
      F.unit.symm (F.map p (F.mu X Y (F.e X i ⊗ₜ F.e Y j))) • dtens X Y (F.e' X i) (F.e' Y j) := ?_
  · rw [h]
    simp only [coeff_mul_coeff, map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply]
  refine dual_ext_mu fun a b => ?_
  simp only [LinearMap.sum_apply, LinearMap.smul_apply, dtens_mu, LinearMap.comp_apply,
    LinearEquiv.coe_coe, smul_eq_mul]
  conv_lhs => rw [← F.sum_e X a, ← F.sum_e Y b]
  simp only [TensorProduct.sum_tmul, TensorProduct.tmul_sum, TensorProduct.smul_tmul_smul, map_sum,
    map_smul, smul_eq_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => by ring

/-- If the form vanishes on the second legs, the singlet of the first legs is zero. -/
theorem mul_singlet_eq_zero {X Y : C} (p : X ⊗ Y ⟶ 𝟙_ C) (x : F.obj X) (y : F.obj Y)
    (h : F.map p (F.mu X Y (x ⊗ₜ y)) = 0) :
    ∑ i, ∑ j, F.unit.symm (F.map p (F.mu X Y (F.e X i ⊗ₜ F.e Y j))) •
        (coeff X (F.e' X i) x * coeff Y (F.e' Y j) y) = 0 := by
  rw [mul_singlet, h, map_zero, zero_smul]

end MathlibExt.FibreCoend
