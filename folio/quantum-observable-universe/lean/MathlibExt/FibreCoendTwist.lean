import MathlibExt.FibreCoendBraided
import Mathlib.CategoryTheory.Endomorphism

/-!
# Twists as functionals on the coend of a fibre functor

A natural endomorphism `θ` of the identity functor of `C` defines the functional
`τ_θ(t_X(ψ, x)) = ψ(F(θ_X) x)` (`twistFunctional`). It is cocentral, and composition goes to
convolution. If `C` is recovered as comodules, every cocentral functional arises exactly once
(`idEndEquiv`). The balancing and duality axioms of a ribbon twist become identities of `τ_θ`
(`twist_balancing_iff`, `twist_duality_iff`). Under a pairing with a Hopf algebra `U`, `τ_θ` is
evaluation at the element `w` through which `θ` acts, and the two identities become
`Δ(w) = ℛ₂₁ ℛ (w ⊗ w)` and `S(w) = w` (`HopfPairing`).
-/

set_option autoImplicit false

namespace MathlibExt.FibreCoend

open CategoryTheory MonoidalCategory TensorProduct Module

universe w v u

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  {F : FibreFunctor.{w, v, u} R C}

/-- A natural endomorphism of the identity functor of `C`. -/
@[ext] structure IdEnd (C : Type u) [Category.{v} C] where
  app : ∀ X : C, X ⟶ X
  nat : ∀ {X Y : C} (f : X ⟶ Y), f ≫ app Y = app X ≫ f

/-- The composite of two natural endomorphisms of the identity. -/
def IdEnd.comp (θ η : IdEnd C) : IdEnd C where
  app X := η.app X ≫ θ.app X
  nat f := by rw [← Category.assoc, η.nat, Category.assoc, θ.nat, Category.assoc]

/-- The identity. -/
def IdEnd.id : IdEnd C := ⟨fun X => 𝟙 X, fun f => by simp⟩

/-- The functional `τ_θ(t_X(ψ, x)) = ψ(F(θ_X) x)`. -/
noncomputable def twistFunctional (F : FibreFunctor.{w, v, u} R C) (θ : IdEnd C) :
    Dual R (Coend F) :=
  ofNatEnd ⟨fun X => F.map (θ.app X), fun X Y f x => by rw [← F.map_comp, θ.nat, F.map_comp]⟩

@[simp] theorem act_twistFunctional (θ : IdEnd C) (X : C) (x : F.obj X) :
    act (twistFunctional F θ) X x = F.map (θ.app X) x := act_ofNatEnd _ X x

theorem twistFunctional_comp (θ η : IdEnd C) :
    twistFunctional F (θ.comp η) = conv (twistFunctional F θ) (twistFunctional F η) :=
  act_injective fun X x => by
    simp only [act_twistFunctional, act_conv, IdEnd.comp, F.map_comp]

theorem twistFunctional_id :
    twistFunctional F IdEnd.id = Coalgebra.counit (R := R) (A := Coend F) :=
  act_injective fun X x => by rw [act_twistFunctional, act_counit]; exact F.map_id X x

theorem isComoduleMap_map {X Y : C} (f : X ⟶ Y) :
    IsComoduleMap (F := F) (F.map f) := fun x => coact_nat f x

theorem twistFunctional_cocentral (θ : IdEnd C) : Cocentral (twistFunctional F θ) :=
  (cocentral_iff _).2 fun X => by
    rw [show act (twistFunctional F θ) X = F.map (θ.app X) from
      LinearMap.ext fun x => act_twistFunctional θ X x]
    exact isComoduleMap_map _

/-- The functor to comodules is fully faithful: every comodule map between fibres comes from
exactly one morphism. This holds when `C` is recovered as the comodules of its coend. -/
def FullyFaithfulToComodules (F : FibreFunctor.{w, v, u} R C) : Prop :=
  ∀ (X Y : C) (g : F.obj X →ₗ[R] F.obj Y), IsComoduleMap g → ∃! f : X ⟶ Y, F.map f = g

/-- **The natural endomorphisms of the identity functor are the cocentral functionals** when `C`
is recovered as comodules. -/
noncomputable def idEndEquiv (hF : FullyFaithfulToComodules F) :
    IdEnd C ≃ {φ : Dual R (Coend F) // Cocentral φ} where
  toFun θ := ⟨twistFunctional F θ, twistFunctional_cocentral θ⟩
  invFun φ :=
    { app := fun X => (hF X X _ ((cocentral_iff _).1 φ.2 X)).choose
      nat := fun {X Y} f => by
        have h : ∀ X, F.map (hF X X _ ((cocentral_iff _).1 φ.2 X)).choose = act φ.1 X :=
          fun X => (hF X X _ ((cocentral_iff _).1 φ.2 X)).choose_spec.1
        refine (hF X Y _ (isComoduleMap_map _)).unique rfl (LinearMap.ext fun x => ?_)
        rw [F.map_comp, F.map_comp, h, h, act_nat] }
  left_inv θ := IdEnd.ext <| funext fun X => by
    refine (hF X X _ (isComoduleMap_map (θ.app X))).unique ?_ rfl
    refine ((hF X X _ ((cocentral_iff _).1 (twistFunctional_cocentral (F := F) θ) X)).choose_spec.1).trans
      (LinearMap.ext fun x => act_twistFunctional θ X x)
  right_inv φ := Subtype.ext <| act_injective fun X x => by
    rw [act_twistFunctional]
    exact LinearMap.congr_fun (hF X X _ ((cocentral_iff _).1 φ.2 X)).choose_spec.1 x

/-! ## The balancing and duality axioms -/

section Braided

variable [BraidedCategory C]

/-- The convolution `r₂₁ ⋆ r ⋆ (φ ⊗ φ)`. -/
noncomputable def balForm (φ : Dual R (Coend F)) : Dual R (Coend F ⊗[R] Coend F) :=
  conv rFlip (conv rForm (LinearMap.mul' R R ∘ₗ TensorProduct.map φ φ))

/-- The balancing axiom under the functor. -/
theorem twist_balancing_iff (θ : IdEnd C) :
    twistFunctional F θ ∘ₗ LinearMap.mul' R (Coend F) = balForm (twistFunctional F θ) ↔
      ∀ X Y : C, F.map (θ.app (X ⊗ Y))
        = F.map ((θ.app X ⊗ₘ θ.app Y) ≫ (β_ X Y).hom ≫ (β_ Y X).hom) := by
  rw [balForm, balancing_iff]
  refine forall₂_congr fun X Y => ⟨fun h => ?_, fun h x y => ?_⟩
  · refine LinearMap.ext fun u => ?_
    obtain ⟨u, rfl⟩ := (F.mu X Y).surjective u
    induction u with
    | zero => simp
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul x y =>
      have := h x y
      simp only [act_twistFunctional] at this
      rw [this, F.map_comp (θ.app X ⊗ₘ θ.app Y), F.mu_nat]
  · simp only [act_twistFunctional]
    rw [h, F.map_comp (θ.app X ⊗ₘ θ.app Y), F.mu_nat]

end Braided

/-- The duality axiom under the functor. -/
theorem twist_duality_iff [RightRigidCategory C] (θ : IdEnd C) :
    twistFunctional F θ ∘ₗ HopfAlgebra.antipode R (A := Coend F) = twistFunctional F θ ↔
      ∀ X : C, F.map (θ.app Xᘁ) = F.map ((θ.app X)ᘁ) := by
  rw [comp_antipode_iff]
  refine forall_congr' fun X => ⟨fun h => LinearMap.ext fun ξ => pair_injective X Xᘁ fun x => ?_,
    fun h ξ x => ?_⟩
  · have := h ξ x
    simp only [act_twistFunctional] at this
    rw [this, pair_mate]
  · simp only [act_twistFunctional]
    rw [h, pair_mate]

/-! ## Pairing with a Hopf algebra -/

section Pairing

variable {U : Type*} [Ring U] [HopfAlgebra R U]

/-- The functional `⟨a, h⟩ ⟨b, h'⟩` on `A ⊗ A` defined by `h ⊗ h'`. -/
noncomputable def form₂ (p : U →ₗ[R] Dual R (Coend F)) :
    U ⊗[R] U →ₗ[R] Dual R (Coend F ⊗[R] Coend F) :=
  TensorProduct.lift <| LinearMap.mk₂ R
    (fun h h' => LinearMap.mul' R R ∘ₗ TensorProduct.map (p h) (p h'))
    (fun _ _ _ => by beta_reduce; rw [map_add, TensorProduct.map_add_left, LinearMap.comp_add])
    (fun _ _ _ => by beta_reduce; rw [map_smul, TensorProduct.map_smul_left, LinearMap.comp_smul])
    (fun _ _ _ => by beta_reduce; rw [map_add, TensorProduct.map_add_right, LinearMap.comp_add])
    (fun _ _ _ => by beta_reduce; rw [map_smul, TensorProduct.map_smul_right, LinearMap.comp_smul])

theorem form₂_tmul (p : U →ₗ[R] Dual R (Coend F)) (h h' : U) :
    form₂ p (h ⊗ₜ h') = LinearMap.mul' R R ∘ₗ TensorProduct.map (p h) (p h') := by
  rw [form₂, TensorProduct.lift.tmul]; rfl

@[simp] theorem form₂_tmul_tmul (p : U →ₗ[R] Dual R (Coend F)) (h h' : U) (a b : Coend F) :
    form₂ p (h ⊗ₜ h') (a ⊗ₜ b) = p h a * p h' b := by
  rw [form₂_tmul]; rfl

theorem form₂_comm (p : U →ₗ[R] Dual R (Coend F)) (t : U ⊗[R] U) :
    form₂ p (TensorProduct.comm R U U t)
      = form₂ p t ∘ₗ (TensorProduct.comm R (Coend F) (Coend F)).toLinearMap := by
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, LinearMap.add_comp, ha, hb]
  | tmul h h' =>
    refine TensorProduct.ext (LinearMap.ext₂ fun a b => ?_)
    simp [mul_comm]

variable [RightRigidCategory C]

/-- A pairing `⟨a, h⟩` of the coend with a Hopf algebra `U`: products go to coproducts on both
sides, and the antipodes are adjoint. -/
structure HopfPairing (F : FibreFunctor.{w, v, u} R C) (U : Type*) [Ring U] [HopfAlgebra R U] where
  form : U →ₗ[R] Dual R (Coend F)
  form_mul : ∀ h h', form (h * h') = conv (form h) (form h')
  form_antipode : ∀ h, form (HopfAlgebra.antipode R h) = form h ∘ₗ HopfAlgebra.antipode R
  mul_form : ∀ h, form h ∘ₗ LinearMap.mul' R (Coend F) = form₂ form (Coalgebra.comul (R := R) h)

theorem conv_add_left' {D : Type*} [AddCommGroup D] [Module R D] [Coalgebra R D]
    (φ φ' χ : Dual R D) : conv (φ + φ') χ = conv φ χ + conv φ' χ := by
  simp only [conv, TensorProduct.map_add_left, LinearMap.comp_add, LinearMap.add_comp]

theorem conv_add_right' {D : Type*} [AddCommGroup D] [Module R D] [Coalgebra R D]
    (φ χ χ' : Dual R D) : conv φ (χ + χ') = conv φ χ + conv φ χ' := by
  simp only [conv, TensorProduct.map_add_right, LinearMap.comp_add, LinearMap.add_comp]

theorem conv_zero_left' {D : Type*} [AddCommGroup D] [Module R D] [Coalgebra R D]
    (χ : Dual R D) : conv 0 χ = 0 := by
  simp only [conv, TensorProduct.map_zero_left, LinearMap.comp_zero, LinearMap.zero_comp]

theorem conv_zero_right' {D : Type*} [AddCommGroup D] [Module R D] [Coalgebra R D]
    (φ : Dual R D) : conv φ 0 = 0 := by
  simp only [conv, TensorProduct.map_zero_right, LinearMap.comp_zero, LinearMap.zero_comp]

/-- Products in `U ⊗ U` go to convolutions. -/
theorem HopfPairing.form₂_mul (P : HopfPairing F U) (s t : U ⊗[R] U) :
    form₂ P.form (s * t) = conv (form₂ P.form s) (form₂ P.form t) := by
  induction s with
  | zero => rw [zero_mul, map_zero, conv_zero_left']
  | add a b ha hb => rw [add_mul, map_add, ha, hb, map_add, conv_add_left']
  | tmul g g' =>
    induction t with
    | zero => rw [mul_zero, map_zero, conv_zero_right']
    | add a b ha hb => rw [mul_add, map_add, ha, hb, map_add, conv_add_right']
    | tmul h h' =>
      refine act₂_injective fun X Y x y => ext_dt fun ψ φ => ?_
      rw [Algebra.TensorProduct.tmul_mul_tmul, act₂_conv]
      simp only [form₂_tmul, act₂_map, dt_tmul, P.form_mul, act_conv]

/-- If `θ` acts through `w ∈ U`, then `τ_θ(a) = ⟨a, w⟩`. -/
theorem HopfPairing.twistFunctional_eq (P : HopfPairing F U) (θ : IdEnd C) (w : U)
    (hw : ∀ X x, F.map (θ.app X) x = act (P.form w) X x) : twistFunctional F θ = P.form w :=
  act_injective fun X x => by rw [act_twistFunctional, hw]

/-- If moreover the braiding acts through `ℛ`, the balancing identity reads
`Δ(w) = ℛ₂₁ ℛ (w ⊗ w)` under the pairing. -/
theorem HopfPairing.balancing_iff [BraidedCategory C] (P : HopfPairing F U) (𝓡 : U ⊗[R] U)
    (hr : (rForm : Dual R (Coend F ⊗[R] Coend F)) = form₂ P.form 𝓡) (w : U) :
    P.form w ∘ₗ LinearMap.mul' R (Coend F) = balForm (P.form w) ↔
      form₂ P.form (Coalgebra.comul (R := R) w)
        = form₂ P.form (TensorProduct.comm R U U 𝓡 * (𝓡 * (w ⊗ₜ w))) := by
  rw [P.mul_form, balForm, P.form₂_mul, P.form₂_mul, form₂_comm, ← hr, form₂_tmul]
  rfl

theorem HopfPairing.duality_iff (P : HopfPairing F U) (w : U) :
    P.form w ∘ₗ HopfAlgebra.antipode R = P.form w ↔
      P.form (HopfAlgebra.antipode R w) = P.form w := by
  rw [P.form_antipode]

end Pairing

end MathlibExt.FibreCoend
