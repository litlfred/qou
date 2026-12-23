import MathlibExt.FibreCoend

/-!
# Functionals on the coend of a fibre functor

The fibre `F X` is a right comodule over the coend through `δ_X(x) = Σ_i e_i ⊗ t_X(e^i, x)`. A
functional `φ` on the coend therefore acts on every fibre by `(id ⊗ φ) ∘ δ_X` (`act`).

* `natEndEquiv`: functionals are the natural endomorphisms of `F`; convolution is composition
  (`act_conv`) and the counit is the identity (`act_counit`).
* `cocentral_iff`: `φ(a₁) a₂ = a₁ φ(a₂)` exactly when every `act φ X` is a comodule map.
-/

set_option autoImplicit false

namespace MathlibExt.FibreCoend

open CategoryTheory MonoidalCategory TensorProduct Module

universe w v u

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  {F : FibreFunctor.{w, v, u} R C}

/-- Vectors of a fibre are separated by the functionals. -/
theorem FibreFunctor.ext_dual {X : C} {x y : F.obj X} (h : ∀ ψ : Dual R (F.obj X), ψ x = ψ y) :
    x = y := by
  rw [← F.sum_e X x, ← F.sum_e X y]
  simp only [h]

/-! ## The coaction and the action of functionals -/

/-- The right coaction `δ_X(x) = Σ_i e_i ⊗ t_X(e^i, x)`. -/
noncomputable def coact (X : C) : F.obj X →ₗ[R] F.obj X ⊗[R] Coend F :=
  ∑ i, (TensorProduct.mk R (F.obj X) (Coend F) (F.e X i)) ∘ₗ coeff X (F.e' X i)

theorem coact_apply (X : C) (x : F.obj X) :
    coact X x = ∑ i, F.e X i ⊗ₜ[R] coeff X (F.e' X i) x := by
  simp [coact]

theorem dual_coact (X : C) (ψ : Dual R (F.obj X)) (x : F.obj X) :
    TensorProduct.lid R (Coend F) (ψ.rTensor (Coend F) (coact X x)) = coeff X ψ x := by
  conv_rhs => rw [← F.sum_e' X ψ]
  simp [coact_apply]

/-- Elements of `F X ⊗ M` are separated by the functionals on `F X`. -/
theorem FibreFunctor.ext_rTensor {X : C} {M : Type*} [AddCommGroup M] [Module R M]
    {a b : F.obj X ⊗[R] M} (h : ∀ ψ : Dual R (F.obj X), ψ.rTensor M a = ψ.rTensor M b) : a = b := by
  have key : ∀ a : F.obj X ⊗[R] M,
      a = ∑ i, F.e X i ⊗ₜ[R] TensorProduct.lid R M ((F.e' X i).rTensor M a) := fun a => by
    induction a with
    | zero => simp
    | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, Finset.sum_add_distrib, ← ha, ← hb]
    | tmul x m =>
      conv_lhs => rw [← F.sum_e X x]
      simp [TensorProduct.sum_tmul, TensorProduct.smul_tmul]
  rw [key a, key b]
  simp only [h]

/-- The coaction is natural. -/
theorem coact_nat {X Y : C} (f : X ⟶ Y) (x : F.obj X) :
    coact Y (F.map f x) = (F.map f).rTensor (Coend F) (coact X x) := by
  refine F.ext_rTensor fun ψ => (TensorProduct.lid R (Coend F)).injective ?_
  rw [dual_coact, ← LinearMap.comp_apply (ψ.rTensor _), ← LinearMap.rTensor_comp]
  exact (coeff_dinat f ψ x).symm.trans (dual_coact X _ x).symm

/-- The coaction is coassociative. -/
theorem coact_coassoc (X : C) (x : F.obj X) :
    TensorProduct.assoc R _ _ _ ((coact X).rTensor (Coend F) (coact X x))
      = (Coalgebra.comul (R := R) (A := Coend F)).lTensor (F.obj X) (coact X x) := by
  simp only [coact_apply, map_sum, LinearMap.rTensor_tmul, LinearMap.lTensor_tmul, comul_coeff,
    TensorProduct.sum_tmul, TensorProduct.tmul_sum, TensorProduct.assoc_tmul]
  exact Finset.sum_comm

/-- The coaction is counital. -/
theorem coact_counit (X : C) (x : F.obj X) :
    TensorProduct.rid R _ ((Coalgebra.counit (R := R) (A := Coend F)).lTensor (F.obj X) (coact X x))
      = x := by
  simp only [coact_apply, map_sum, LinearMap.lTensor_tmul, counit_coeff, TensorProduct.rid_tmul]
  exact F.sum_e X x

/-- The endomorphism `(id ⊗ φ) ∘ δ_X` of `F X` defined by a functional `φ`. -/
noncomputable def act (φ : Dual R (Coend F)) (X : C) : F.obj X →ₗ[R] F.obj X :=
  (TensorProduct.rid R (F.obj X)).toLinearMap ∘ₗ φ.lTensor (F.obj X) ∘ₗ coact X

theorem act_apply (φ : Dual R (Coend F)) (X : C) (x : F.obj X) :
    act φ X x = ∑ i, φ (coeff X (F.e' X i) x) • F.e X i := by
  simp [act, coact_apply]

/-- `ψ((id ⊗ φ) δ_X x) = φ(t_X(ψ, x))`. -/
@[simp] theorem dual_act (φ : Dual R (Coend F)) (X : C) (ψ : Dual R (F.obj X)) (x : F.obj X) :
    ψ (act φ X x) = φ (coeff X ψ x) := by
  conv_rhs => rw [← F.sum_e' X ψ]
  simp [act_apply, mul_comm]

theorem act_nat (φ : Dual R (Coend F)) {X Y : C} (f : X ⟶ Y) (x : F.obj X) :
    act φ Y (F.map f x) = F.map f (act φ X x) :=
  F.ext_dual fun ψ => by
    rw [dual_act, ← coeff_dinat, ← dual_act]; rfl

theorem act_injective {φ φ' : Dual R (Coend F)} (h : ∀ X x, act φ X x = act φ' X x) : φ = φ' :=
  coend_ext fun X ψ x => by rw [← dual_act, h, dual_act]

/-- The natural endomorphisms of the fibre functor. -/
abbrev NatEnd (F : FibreFunctor.{w, v, u} R C) : Type _ :=
  {η : ∀ X, Module.End R (F.obj X) // ∀ (X Y : C) (f : X ⟶ Y) x, η Y (F.map f x) = F.map f (η X x)}

/-- The functional `t_X(ψ, x) ↦ ψ(η_X x)` of a natural endomorphism. -/
noncomputable def ofNatEnd (η : NatEnd F) : Dual R (Coend F) :=
  lift (fun X => (LinearMap.lcomp R R (η.1 X))) fun X Y f ψ x => by
    simp [η.2]

@[simp] theorem ofNatEnd_coeff (η : NatEnd F) (X : C) (ψ : Dual R (F.obj X)) (x : F.obj X) :
    ofNatEnd η (coeff X ψ x) = ψ (η.1 X x) := by
  rw [ofNatEnd, lift_coeff]; rfl

theorem act_ofNatEnd (η : NatEnd F) (X : C) (x : F.obj X) : act (ofNatEnd η) X x = η.1 X x :=
  F.ext_dual fun ψ => by rw [dual_act, ofNatEnd_coeff]

/-- The convolution product `φ ⋆ φ' = (φ ⊗ φ') ∘ Δ` of functionals on a coalgebra. -/
noncomputable def conv {D : Type*} [AddCommGroup D] [Module R D] [Coalgebra R D]
    (φ φ' : Dual R D) : Dual R D :=
  LinearMap.mul' R R ∘ₗ TensorProduct.map φ φ' ∘ₗ Coalgebra.comul

theorem conv_coeff (φ φ' : Dual R (Coend F)) (X : C) (ψ : Dual R (F.obj X)) (x : F.obj X) :
    conv φ φ' (coeff X ψ x) = φ (coeff X ψ (act φ' X x)) := by
  simp [conv, comul_coeff, act_apply, mul_comm]

/-- Convolution is composition. -/
theorem act_conv (φ φ' : Dual R (Coend F)) (X : C) (x : F.obj X) :
    act (conv φ φ') X x = act φ X (act φ' X x) :=
  F.ext_dual fun ψ => by rw [dual_act, conv_coeff, dual_act]

theorem act_counit (X : C) (x : F.obj X) : act (Coalgebra.counit (R := R) (A := Coend F)) X x = x :=
  F.ext_dual fun ψ => by rw [dual_act, counit_coeff]

/-- **Functionals on the coend are the natural endomorphisms of the fibre functor.** -/
noncomputable def natEndEquiv : Dual R (Coend F) ≃ NatEnd F where
  toFun φ := ⟨act φ, fun _ _ f x => act_nat φ f x⟩
  invFun := ofNatEnd
  left_inv _ := act_injective fun X x => act_ofNatEnd _ X x
  right_inv η := Subtype.ext (funext fun X => LinearMap.ext fun x => act_ofNatEnd η X x)

/-! ## Cocentral functionals and comodule maps -/

/-- `φ(a₁) a₂ = a₁ φ(a₂)`. -/
def Cocentral (φ : Dual R (Coend F)) : Prop :=
  ∀ a, TensorProduct.lid R _ (φ.rTensor _ (Coalgebra.comul (R := R) a))
    = TensorProduct.rid R _ (φ.lTensor _ (Coalgebra.comul (R := R) a))

/-- A linear map between fibres that commutes with the coactions. -/
def IsComoduleMap {X Y : C} (g : F.obj X →ₗ[R] F.obj Y) : Prop :=
  ∀ x, coact Y (g x) = g.rTensor (Coend F) (coact X x)

/-- A functional is cocentral exactly when all the endomorphisms it defines are comodule maps. -/
theorem cocentral_iff (φ : Dual R (Coend F)) : Cocentral φ ↔ ∀ X, IsComoduleMap (act φ X) := by
  have h1 : ∀ X ψ x, TensorProduct.lid R _ (φ.rTensor _ (Coalgebra.comul (R := R) (coeff X ψ x)))
      = coeff X (ψ ∘ₗ act φ X) x := fun X ψ x => by
    have : ψ ∘ₗ act φ X = ∑ i, φ (coeff X ψ (F.e X i)) • F.e' X i := by
      rw [← F.sum_e' X (ψ ∘ₗ act φ X)]; simp
    simp [comul_coeff, this]
  have h2 : ∀ X ψ x, TensorProduct.rid R _ (φ.lTensor _ (Coalgebra.comul (R := R) (coeff X ψ x)))
      = coeff X ψ (act φ X x) := fun X ψ x => by
    simp [comul_coeff, act_apply]
  constructor
  · intro h X x
    refine F.ext_rTensor fun ψ => (TensorProduct.lid R (Coend F)).injective ?_
    rw [dual_coact, ← LinearMap.comp_apply (ψ.rTensor _), ← LinearMap.rTensor_comp, dual_coact,
      ← h1, ← h2]
    exact (h _).symm
  · intro h a
    refine LinearMap.congr_fun (f := (TensorProduct.lid R _).toLinearMap ∘ₗ φ.rTensor _ ∘ₗ
      Coalgebra.comul (R := R)) (g := (TensorProduct.rid R _).toLinearMap ∘ₗ φ.lTensor _ ∘ₗ
      Coalgebra.comul (R := R)) (coend_ext fun X ψ x => ?_) a
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe]
    rw [h1, h2, ← dual_coact X ψ (act φ X x), h X x, ← LinearMap.comp_apply (ψ.rTensor _), ← LinearMap.rTensor_comp,
      dual_coact]

end MathlibExt.FibreCoend
