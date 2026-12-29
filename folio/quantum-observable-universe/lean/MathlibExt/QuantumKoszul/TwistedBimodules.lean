import MathlibExt.QuantumKoszul.TwistedRegular

/-!
# Isomorphisms and tensor products of twisted regular bimodules

`Canon σ` is the bimodule `A` whose right multiplication is twisted by `σ⁻¹`, for an automorphism `σ` of an algebra `A`.

* `canon_iso_iff`: `Canon σ` and `Canon τ` are isomorphic bimodules exactly when `σ⁻¹` and `τ⁻¹` differ by an inner automorphism.
* `canon_iso_eq`: every isomorphism `Canon σ → Canon τ` is right multiplication by such a unit.
* `IsBalancedTensor`: the universal property of the tensor product over the non-commutative ring `A`.
* `canon_tensor`: `Canon σ ⊗ Canon τ` over `A` is `Canon (τ ∘ σ)`, by `x ⊗ y ↦ x σ⁻¹(y)`. So `Canon σ⁻¹` is the inverse of `Canon σ`.
-/

set_option autoImplicit false

open MulOpposite

namespace MathlibExt.QuantumKoszul

universe u

variable {R A : Type u} [CommRing R] [Ring A] [Algebra R A]

/-- `M` and `N` are isomorphic as bimodules over `A`. -/
def BimoduleIso (A M N : Type u) [Ring A] [AddCommGroup M] [Module A M] [Module Aᵐᵒᵖ M] [AddCommGroup N] [Module A N]
    [Module Aᵐᵒᵖ N] : Prop :=
  ∃ f : M ≃+ N, (∀ (a : A) x, f (a • x) = a • f x) ∧ ∀ (a : A) x, f (op a • x) = op a • f x

/-- **Isomorphisms of twisted regular bimodules** are the right multiplications by units that intertwine the twists. -/
theorem canon_iso_iff (σ τ : A ≃ₐ[R] A) :
    BimoduleIso A (Canon σ) (Canon τ) ↔ ∃ w : Aˣ, ∀ z, σ.symm z * w = w * τ.symm z := by
  constructor
  · rintro ⟨f, h1, h2⟩
    let w : A := f (1 : A)
    let v : A := f.symm (1 : A)
    have hf : ∀ x : A, (f x : A) = x * w := fun x => (congrArg f (mul_one x).symm).trans (h1 x (1 : A))
    have hv : v * w = 1 := (hf v).symm.trans (f.apply_symm_apply (1 : A))
    have hw : w * v = 1 := f.injective ((hf (w * v)).trans ((mul_assoc w v w).trans ((congrArg (w * ·) hv).trans (mul_one w))))
    refine ⟨⟨w, v, hw, hv⟩, fun z => ?_⟩
    exact (hf (σ.symm z)).symm.trans ((congrArg f (one_mul (σ.symm z)).symm).trans (h2 z (1 : A)))
  · rintro ⟨w, h⟩
    let g : A ≃+ A :=
      { toFun := fun x => x * w
        invFun := fun x => x * ↑w⁻¹
        left_inv := fun x => Units.mul_inv_cancel_right x w
        right_inv := fun x => Units.inv_mul_cancel_right x w
        map_add' := fun x y => add_mul x y w }
    have h2 : ∀ a x : A, x * σ.symm a * w = x * w * τ.symm a := fun a x => by rw [mul_assoc, h, mul_assoc]
    exact ⟨(g : Canon σ ≃+ Canon τ), fun a x => mul_assoc a (show A from x) w, fun a x => h2 a x⟩

/-- **The isomorphisms themselves**: an additive map `Canon σ → Canon τ` is an isomorphism of bimodules exactly when it is right
multiplication by a unit `w` with `σ⁻¹(z) w = w τ⁻¹(z)` for all `z`. -/
theorem canon_iso_eq (σ τ : A ≃ₐ[R] A) (f : Canon σ →+ Canon τ) :
    (Function.Bijective f ∧ (∀ (a : A) x, f (a • x) = a • f x) ∧ ∀ (a : A) x, f (op a • x) = op a • f x) ↔
      ∃ w : Aˣ, (∀ z, σ.symm z * w = w * τ.symm z) ∧ ∀ x : A, (show A from f x) = x * (w : A) := by
  constructor
  · rintro ⟨hb, h1, h2⟩
    obtain ⟨v₀, hv'⟩ := hb.2 (1 : A)
    let v : A := v₀
    let w : A := f (1 : A)
    have hf : ∀ x : A, (f x : A) = x * w := fun x => (congrArg f (mul_one x).symm).trans (h1 x (1 : A))
    have hv : v * w = 1 := (hf v).symm.trans hv'
    have hw : w * v = 1 := hb.1 ((hf (w * v)).trans ((mul_assoc w v w).trans ((congrArg (w * ·) hv).trans (mul_one w))))
    exact ⟨⟨w, v, hw, hv⟩, fun z => (hf (σ.symm z)).symm.trans ((congrArg f (one_mul (σ.symm z)).symm).trans (h2 z (1 : A))), hf⟩
  · rintro ⟨w, h, hf⟩
    refine ⟨⟨fun x y e => ?_, fun y => ⟨((show A from y) * (↑w⁻¹ : A) : A), (hf _).trans (Units.inv_mul_cancel_right _ w)⟩⟩,
        fun a x => ?_, fun a x => ?_⟩
    · exact w.isUnit.mul_right_cancel (((hf x).symm.trans e).trans (hf y))
    · exact (hf (a * (show A from x))).trans ((mul_assoc _ _ _).trans (congrArg (a * ·) (hf x).symm))
    · refine (hf ((show A from x) * σ.symm a)).trans ((mul_assoc _ _ _).trans ?_)
      rw [h, ← mul_assoc]
      exact congrArg (· * τ.symm a) (hf x).symm

/-- `P` is the tensor product `M ⊗ N` over `A` of two bimodules, by `μ`: the map `μ` is balanced and a map of bimodules, and every
balanced additive map from `M × N` to a commutative group factors through it in one way. -/
structure IsBalancedTensor (A M N P : Type u) [Ring A] [AddCommGroup M] [Module A M] [Module Aᵐᵒᵖ M] [AddCommGroup N] [Module A N]
    [Module Aᵐᵒᵖ N] [AddCommGroup P] [Module A P] [Module Aᵐᵒᵖ P] (μ : M →+ N →+ P) : Prop where
  balanced : ∀ (a : A) x y, μ (op a • x) y = μ x (a • y)
  left : ∀ (a : A) x y, μ (a • x) y = a • μ x y
  right : ∀ (a : A) x y, μ x (op a • y) = op a • μ x y
  universal : ∀ (X : Type u) [AddCommGroup X] (β : M →+ N →+ X), (∀ (a : A) x y, β (op a • x) y = β x (a • y)) →
    ∃! F : P →+ X, ∀ x y, F (μ x y) = β x y

/-- **The tensor product of twisted regular bimodules**, by the map `x ⊗ y ↦ x σ⁻¹(y)`. -/
theorem canon_tensor (σ τ : A ≃ₐ[R] A) :
    ∃ μ : Canon σ →+ Canon τ →+ Canon (σ.trans τ), (∀ x y : A, (μ x y : A) = x * σ.symm y) ∧
      IsBalancedTensor A (Canon σ) (Canon τ) (Canon (σ.trans τ)) μ := by
  let μ₀ : A →+ A →+ A := AddMonoidHom.mk' (fun x => AddMonoidHom.mk' (fun y => x * σ.symm y) fun y z => by
      beta_reduce; rw [map_add, mul_add])
    fun x x' => AddMonoidHom.ext fun y => add_mul x x' (σ.symm y)
  have k1 : ∀ a x y : A, x * σ.symm a * σ.symm y = x * σ.symm (a * y) := fun a x y => by rw [map_mul, mul_assoc]
  have k2 : ∀ a x y : A, x * σ.symm (y * τ.symm a) = x * σ.symm y * σ.symm (τ.symm a) := fun a x y => by rw [map_mul, mul_assoc]
  refine ⟨(μ₀ : Canon σ →+ Canon τ →+ Canon (σ.trans τ)), fun _ _ => rfl, ⟨fun a x y => k1 a x y,
    fun a x y => mul_assoc a (show A from x) (σ.symm y), fun a x y => k2 a x y, fun X _ β h => ?_⟩⟩
  refine ⟨(AddMonoidHom.flip β) (1 : A), fun x y => ?_, fun F hF => AddMonoidHom.ext fun x => ?_⟩
  · exact (h y x (1 : A)).trans (congrArg (β x) (mul_one (show A from y)))
  · have e : (show A from x) * σ.symm 1 = x := by rw [map_one, mul_one]
    exact (congrArg F e.symm).trans (hF x (1 : A))

/-- `Canon σ⁻¹` is the inverse of `Canon σ`, on both sides. -/
theorem canon_inverse (σ : A ≃ₐ[R] A) :
    (∃ μ : Canon σ →+ Canon σ.symm →+ Canon (AlgEquiv.refl : A ≃ₐ[R] A), IsBalancedTensor A _ _ _ μ) ∧
    ∃ μ : Canon σ.symm →+ Canon σ →+ Canon (AlgEquiv.refl : A ≃ₐ[R] A), IsBalancedTensor A _ _ _ μ := by
  constructor
  · obtain ⟨μ, -, h⟩ := canon_tensor σ σ.symm
    have h := Exists.intro μ h
    rwa [show σ.trans σ.symm = AlgEquiv.refl from AlgEquiv.ext fun x => σ.symm_apply_apply x] at h
  · obtain ⟨μ, -, h⟩ := canon_tensor σ.symm σ
    have h := Exists.intro μ h
    rwa [show σ.symm.trans σ = AlgEquiv.refl from AlgEquiv.ext fun x => σ.apply_symm_apply x] at h

end MathlibExt.QuantumKoszul
