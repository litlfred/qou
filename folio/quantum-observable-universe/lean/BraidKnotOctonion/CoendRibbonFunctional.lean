import MathlibExt.FibreCoendFunctor
import MathlibExt.FibreCoendTwist

/-!
# The ribbon twist as a functional on the coend

The proposition "the ribbon twist as a cocentral functional on the coend", for a strong monoidal
functor `T` from a braided category with duals to finitely generated projective modules over a
commutative ring. The coend, its Hopf algebra structure and its universal form are constructed from
the category and the functor in `MathlibExt.FibreCoend*`; nothing about them is assumed.
-/

set_option autoImplicit false

namespace QOU.CoendRibbon

open CategoryTheory MonoidalCategory TensorProduct Module MathlibExt.FibreCoend

universe v u w

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- The functionals act additively, linearly, and the counit acts as the identity. -/
theorem act_linear (F : FibreFunctor.{w, v, u} R C) (φ φ' : Dual R (Coend F)) (r : R) (X : C) :
    act (φ + φ') X = act φ X + act φ' X ∧ act (r • φ) X = r • act φ X ∧
      act (Coalgebra.counit (R := R) (A := Coend F)) X = LinearMap.id := by
  refine ⟨?_, ?_, LinearMap.ext fun x => act_counit X x⟩
  · ext x; simp [act_apply, add_smul, Finset.sum_add_distrib]
  · ext x; simp [act_apply, mul_smul, Finset.smul_sum]

/-- A form on the coend through which the braiding acts is the universal form. -/
theorem rForm_unique [BraidedCategory C] (F : FibreFunctor.{w, v, u} R C)
    (ρ : Dual R (Coend F ⊗[R] Coend F))
    (h : ∀ (X Y : C) (x : F.obj X) (y : F.obj Y), br X Y (x ⊗ₜ y) = ∑ i, ∑ j,
      ρ (coeff X (F.e' X i) x ⊗ₜ coeff Y (F.e' Y j) y) • (F.e Y j ⊗ₜ[R] F.e X i)) :
    ρ = rForm := by
  have key : ∀ (X Y : C) (x : F.obj X) (y : F.obj Y), act₂ ρ X Y (x ⊗ₜ y) = act₂ rForm X Y (x ⊗ₜ y) := by
    intro X Y x y
    rw [act₂_rForm, h, act₂_tmul]; simp
  apply TensorProduct.ext'
  intro a b
  induction a using coend_induction with
  | h0 => simp
  | ha a a' ha ha' => simp only [TensorProduct.add_tmul, map_add, ha, ha']
  | h X ψ x =>
    induction b using coend_induction with
    | h0 => simp
    | ha b b' hb hb' => simp only [TensorProduct.tmul_add, map_add, hb, hb']
    | h Y φ y => rw [← dt_act₂, ← dt_act₂, key]

variable [BraidedCategory C] [RightRigidCategory C]
  (T : C ⥤ ModuleCat.{w} R) [T.Monoidal]
  [∀ X, Module.Finite R (T.obj X)] [∀ X, Module.Projective R (T.obj X)]

/-- The coend `A_T = ∫^X T(X)^* ⊗ T(X)`, a Hopf algebra. -/
abbrev Coef : Type max u w := Coend (ofFunctor T)

omit [RightRigidCategory C] in
/-- **Universal form.** The coend is dual quasitriangular, and the braiding of `C` acts through its
form. -/
theorem universal_form :
    (∀ (X Y : C) (x : T.obj X) (y : T.obj Y),
      br (F := ofFunctor T) X Y (x ⊗ₜ y) = ∑ i, ∑ j,
        rForm (coeff (F := ofFunctor T) X ((ofFunctor T).e' X i) x
          ⊗ₜ coeff Y ((ofFunctor T).e' Y j) y) • ((ofFunctor T).e Y j ⊗ₜ[R] (ofFunctor T).e X i)) ∧
    (conv rForm rInv = Coalgebra.counit (R := R) (A := Coef T ⊗[R] Coef T) ∧
      conv rInv rForm = Coalgebra.counit (R := R) (A := Coef T ⊗[R] Coef T)) ∧
    (∀ a b c : Coef T, rForm ((a * b) ⊗ₜ c) = LinearMap.mul' R R (TensorProduct.map
      (TensorProduct.curry rForm a) (TensorProduct.curry rForm b) (Coalgebra.comul (R := R) c))) ∧
    (∀ a b c : Coef T, rForm (a ⊗ₜ (b * c)) = LinearMap.mul' R R (TensorProduct.map
      ((TensorProduct.curry rForm).flip c) ((TensorProduct.curry rForm).flip b)
      (Coalgebra.comul (R := R) a))) ∧
    (∀ t : Coef T ⊗[R] Coef T,
      TensorProduct.lid R _ (TensorProduct.map rForm (LinearMap.mul' R (Coef T))
        (Coalgebra.comul (R := R) t))
      = TensorProduct.rid R _ (TensorProduct.map
        (LinearMap.mul' R (Coef T) ∘ₗ (TensorProduct.comm R _ _).toLinearMap) rForm
        (Coalgebra.comul (R := R) t))) :=
  ⟨br_tmul (F := ofFunctor T), ⟨rForm_conv_rInv, rInv_conv_rForm⟩, rForm_mul_left, rForm_mul_right, rForm_comm⟩

/-- **The ribbon twist as a cocentral functional on the coend.** -/
theorem coend_ribbon_functional :
    -- (1) functionals under convolution are the natural endomorphisms of `T`
    (Function.Bijective (fun φ : Dual R (Coef T) =>
        (⟨act φ, fun _ _ f x => act_nat φ f x⟩ : NatEnd (ofFunctor T))) ∧
      (∀ (φ φ' : Dual R (Coef T)) (X : C) (x : T.obj X),
        act (F := ofFunctor T) (conv φ φ') X x = act φ X (act φ' X x)) ∧
      (∀ φ : Dual R (Coef T), Cocentral φ ↔ ∀ X, IsComoduleMap (act φ X)) ∧
      (∀ θ : IdEnd C, Cocentral (twistFunctional (ofFunctor T) θ)) ∧
      (FullyFaithfulToComodules (ofFunctor T) →
        ∀ φ : Dual R (Coef T), Cocentral φ → ∃! θ : IdEnd C, twistFunctional (ofFunctor T) θ = φ)) ∧
    -- (2) a natural automorphism of the identity is a convolution-invertible cocentral functional
    (∀ θ η : IdEnd C, θ.comp η = IdEnd.id → η.comp θ = IdEnd.id →
      Cocentral (twistFunctional (ofFunctor T) θ) ∧
      (∀ X (x : T.obj X), act (twistFunctional (ofFunctor T) θ) X x = T.map (θ.app X) x) ∧
      conv (twistFunctional (ofFunctor T) θ) (twistFunctional (ofFunctor T) η)
        = Coalgebra.counit (R := R) (A := Coef T) ∧
      conv (twistFunctional (ofFunctor T) η) (twistFunctional (ofFunctor T) θ)
        = Coalgebra.counit (R := R) (A := Coef T)) ∧
    -- (3) balancing and duality
    (∀ θ : IdEnd C,
      (twistFunctional (ofFunctor T) θ ∘ₗ LinearMap.mul' R (Coef T)
          = balForm (twistFunctional (ofFunctor T) θ) ↔
        ∀ X Y : C, T.map (θ.app (X ⊗ Y))
          = T.map ((θ.app X ⊗ₘ θ.app Y) ≫ (β_ X Y).hom ≫ (β_ Y X).hom)) ∧
      (twistFunctional (ofFunctor T) θ ∘ₗ HopfAlgebra.antipode R (A := Coef T)
          = twistFunctional (ofFunctor T) θ ↔
        ∀ X : C, T.map (θ.app Xᘁ) = T.map ((θ.app X)ᘁ))) := by
  refine ⟨⟨natEndEquiv.bijective, act_conv, cocentral_iff, twistFunctional_cocentral, fun hF φ hφ => ?_⟩, ?_, fun θ => ⟨?_, ?_⟩⟩
  · refine ⟨(idEndEquiv hF).symm ⟨φ, hφ⟩,
      congrArg Subtype.val ((idEndEquiv hF).apply_symm_apply ⟨φ, hφ⟩), fun θ h => ?_⟩
    rw [Equiv.eq_symm_apply]
    exact Subtype.ext h
  · intro θ η h h'
    refine ⟨twistFunctional_cocentral θ, act_twistFunctional (F := ofFunctor T) θ, ?_, ?_⟩
    · rw [← twistFunctional_comp, h, twistFunctional_id]
    · rw [← twistFunctional_comp, h', twistFunctional_id]
  · refine (twist_balancing_iff θ).trans (forall₂_congr fun X Y => ?_)
    exact ⟨fun h => ModuleCat.hom_ext h, fun h => congrArg ModuleCat.Hom.hom h⟩
  · refine (twist_duality_iff θ).trans (forall_congr' fun X => ?_)
    exact ⟨fun h => ModuleCat.hom_ext h, fun h => congrArg ModuleCat.Hom.hom h⟩

/-- For a faithful functor the two identities of the functional are the balancing and duality axioms
in `C` itself. -/
theorem axioms_of_faithful [T.Faithful] (θ : IdEnd C) :
    (twistFunctional (ofFunctor T) θ ∘ₗ LinearMap.mul' R (Coef T)
        = balForm (twistFunctional (ofFunctor T) θ) ↔
      ∀ X Y : C, θ.app (X ⊗ Y) = (θ.app X ⊗ₘ θ.app Y) ≫ (β_ X Y).hom ≫ (β_ Y X).hom) ∧
    (twistFunctional (ofFunctor T) θ ∘ₗ HopfAlgebra.antipode R (A := Coef T)
        = twistFunctional (ofFunctor T) θ ↔ ∀ X : C, θ.app Xᘁ = (θ.app X)ᘁ) :=
  ⟨((coend_ribbon_functional T).2.2 θ).1.trans
      (forall₂_congr fun _ _ => T.map_injective.eq_iff),
    ((coend_ribbon_functional T).2.2 θ).2.trans (forall_congr' fun _ => T.map_injective.eq_iff)⟩

/-- **After transcription.** Let the coend be paired with a Hopf algebra `U`, let the braiding act
through `ℛ ∈ U ⊗ U` and the twist through `w ∈ U`. Then `τ_θ(a) = ⟨a, w⟩`, and under the pairing
balancing reads `Δ(w) = ℛ₂₁ ℛ (w ⊗ w)` and duality reads `S(w) = w`. -/
theorem twist_functional_pairing {U : Type*} [Ring U] [HopfAlgebra R U]
    (P : HopfPairing (ofFunctor T) U) (𝓡 : U ⊗[R] U)
    (hr : (rForm : Dual R (Coef T ⊗[R] Coef T)) = form₂ P.form 𝓡) (θ : IdEnd C) (w : U)
    (hw : ∀ (X : C) (x : T.obj X), T.map (θ.app X) x = act (F := ofFunctor T) (P.form w) X x) :
    (∀ a : Coef T, twistFunctional (ofFunctor T) θ a = P.form w a) ∧
    ((∀ X Y : C, T.map (θ.app (X ⊗ Y))
        = T.map ((θ.app X ⊗ₘ θ.app Y) ≫ (β_ X Y).hom ≫ (β_ Y X).hom)) ↔
      form₂ P.form (Coalgebra.comul (R := R) w)
        = form₂ P.form (TensorProduct.comm R U U 𝓡 * (𝓡 * (w ⊗ₜ w)))) ∧
    ((∀ X : C, T.map (θ.app Xᘁ) = T.map ((θ.app X)ᘁ)) ↔
      P.form (HopfAlgebra.antipode R w) = P.form w) := by
  have h := P.twistFunctional_eq θ w hw
  have h3 := (coend_ribbon_functional T).2.2 θ
  rw [h] at h3
  exact ⟨fun a => by rw [h], h3.1.symm.trans (P.balancing_iff 𝓡 hr w),
    h3.2.symm.trans (P.duality_iff w)⟩

/-- **Every item of the proposition in one statement.** (0) The coend is dual quasitriangular, and the braiding of `C` acts through its
form (`universal_form`), and no other form has this property (`rForm_unique`). (1)–(3) are `coend_ribbon_functional`, with the correspondence between the natural endomorphisms of the
identity and the cocentral functionals as a bijection. If `T` is faithful, the two identities of the functional in (3) are the axioms
in `C`. (4) Under a pairing of the coend with a Hopf algebra `U`, through which the braiding acts by `𝓡` and the twist by `w`, the
functional is `⟨·, w⟩`, balancing reads `Δ(w) = 𝓡₂₁ 𝓡 (w ⊗ w)` and duality reads `S(w) = w`. -/
theorem coend_ribbon_functional_every_item :
    ((∀ (X Y : C) (x : T.obj X) (y : T.obj Y),
      br (F := ofFunctor T) X Y (x ⊗ₜ y) = ∑ i, ∑ j,
        rForm (coeff (F := ofFunctor T) X ((ofFunctor T).e' X i) x
          ⊗ₜ coeff Y ((ofFunctor T).e' Y j) y) • ((ofFunctor T).e Y j ⊗ₜ[R] (ofFunctor T).e X i)) ∧
      (conv rForm rInv = Coalgebra.counit (R := R) (A := Coef T ⊗[R] Coef T) ∧
        conv rInv rForm = Coalgebra.counit (R := R) (A := Coef T ⊗[R] Coef T)) ∧
      (∀ a b c : Coef T, rForm ((a * b) ⊗ₜ c) = LinearMap.mul' R R (TensorProduct.map
        (TensorProduct.curry rForm a) (TensorProduct.curry rForm b) (Coalgebra.comul (R := R) c))) ∧
      (∀ a b c : Coef T, rForm (a ⊗ₜ (b * c)) = LinearMap.mul' R R (TensorProduct.map
        ((TensorProduct.curry rForm).flip c) ((TensorProduct.curry rForm).flip b)
        (Coalgebra.comul (R := R) a))) ∧
      (∀ t : Coef T ⊗[R] Coef T,
        TensorProduct.lid R _ (TensorProduct.map rForm (LinearMap.mul' R (Coef T))
          (Coalgebra.comul (R := R) t))
        = TensorProduct.rid R _ (TensorProduct.map
          (LinearMap.mul' R (Coef T) ∘ₗ (TensorProduct.comm R _ _).toLinearMap) rForm
          (Coalgebra.comul (R := R) t))) ∧
      ∀ ρ : Dual R (Coef T ⊗[R] Coef T), (∀ (X Y : C) (x : T.obj X) (y : T.obj Y),
          br (F := ofFunctor T) X Y (x ⊗ₜ y) = ∑ i, ∑ j, ρ (coeff (F := ofFunctor T) X ((ofFunctor T).e' X i) x
            ⊗ₜ coeff Y ((ofFunctor T).e' Y j) y) • ((ofFunctor T).e Y j ⊗ₜ[R] (ofFunctor T).e X i)) → ρ = rForm) ∧
    -- (1) functionals under convolution are the natural endomorphisms of `T`
    (Function.Bijective (fun φ : Dual R (Coef T) =>
        (⟨act φ, fun _ _ f x => act_nat φ f x⟩ : NatEnd (ofFunctor T))) ∧
      (∀ (φ φ' : Dual R (Coef T)) (X : C) (x : T.obj X),
        act (F := ofFunctor T) (conv φ φ') X x = act φ X (act φ' X x)) ∧
      (∀ (φ φ' : Dual R (Coef T)) (r : R) (X : C), act (F := ofFunctor T) (φ + φ') X = act φ X + act φ' X ∧
        act (F := ofFunctor T) (r • φ) X = r • act φ X ∧
        act (F := ofFunctor T) (Coalgebra.counit (R := R) (A := Coef T)) X = LinearMap.id) ∧
      (∀ φ : Dual R (Coef T), Cocentral φ ↔ ∀ X, IsComoduleMap (act φ X)) ∧
      (FullyFaithfulToComodules (ofFunctor T) →
        Function.Bijective (fun θ : IdEnd C =>
          (⟨twistFunctional (ofFunctor T) θ, twistFunctional_cocentral θ⟩ : {φ : Dual R (Coef T) // Cocentral φ})))) ∧
    -- (2) a natural automorphism of the identity is a convolution-invertible cocentral functional
    (∀ θ η : IdEnd C, θ.comp η = IdEnd.id → η.comp θ = IdEnd.id →
      Cocentral (twistFunctional (ofFunctor T) θ) ∧
      (∀ X (x : T.obj X), act (twistFunctional (ofFunctor T) θ) X x = T.map (θ.app X) x) ∧
      conv (twistFunctional (ofFunctor T) θ) (twistFunctional (ofFunctor T) η)
        = Coalgebra.counit (R := R) (A := Coef T) ∧
      conv (twistFunctional (ofFunctor T) η) (twistFunctional (ofFunctor T) θ)
        = Coalgebra.counit (R := R) (A := Coef T)) ∧
    -- (3) balancing and duality, and the faithful case
    (∀ θ : IdEnd C,
      ((twistFunctional (ofFunctor T) θ ∘ₗ LinearMap.mul' R (Coef T)
          = balForm (twistFunctional (ofFunctor T) θ) ↔
        ∀ X Y : C, T.map (θ.app (X ⊗ Y))
          = T.map ((θ.app X ⊗ₘ θ.app Y) ≫ (β_ X Y).hom ≫ (β_ Y X).hom)) ∧
      (twistFunctional (ofFunctor T) θ ∘ₗ HopfAlgebra.antipode R (A := Coef T)
          = twistFunctional (ofFunctor T) θ ↔
        ∀ X : C, T.map (θ.app Xᘁ) = T.map ((θ.app X)ᘁ))) ∧
      (T.Faithful →
        (twistFunctional (ofFunctor T) θ ∘ₗ LinearMap.mul' R (Coef T)
            = balForm (twistFunctional (ofFunctor T) θ) ↔
          ∀ X Y : C, θ.app (X ⊗ Y) = (θ.app X ⊗ₘ θ.app Y) ≫ (β_ X Y).hom ≫ (β_ Y X).hom) ∧
        (twistFunctional (ofFunctor T) θ ∘ₗ HopfAlgebra.antipode R (A := Coef T)
            = twistFunctional (ofFunctor T) θ ↔ ∀ X : C, θ.app Xᘁ = (θ.app X)ᘁ))) ∧
    -- (4) after transcription
    ∀ {U : Type*} [Ring U] [HopfAlgebra R U] (P : HopfPairing (ofFunctor T) U) (𝓡 : U ⊗[R] U),
      (rForm : Dual R (Coef T ⊗[R] Coef T)) = form₂ P.form 𝓡 → ∀ (θ : IdEnd C) (w : U),
      (∀ (X : C) (x : T.obj X), T.map (θ.app X) x = act (F := ofFunctor T) (P.form w) X x) →
      (∀ a : Coef T, twistFunctional (ofFunctor T) θ a = P.form w a) ∧
      ((∀ X Y : C, T.map (θ.app (X ⊗ Y))
          = T.map ((θ.app X ⊗ₘ θ.app Y) ≫ (β_ X Y).hom ≫ (β_ Y X).hom)) ↔
        form₂ P.form (Coalgebra.comul (R := R) w)
          = form₂ P.form (TensorProduct.comm R U U 𝓡 * (𝓡 * (w ⊗ₜ w)))) ∧
      ((∀ X : C, T.map (θ.app Xᘁ) = T.map ((θ.app X)ᘁ)) ↔
        P.form (HopfAlgebra.antipode R w) = P.form w) := by
  obtain ⟨⟨a1, a2, a3, -, a5⟩, b, c⟩ := coend_ribbon_functional T
  refine ⟨?_, ⟨a1, a2, act_linear (ofFunctor T), a3, fun hF => ⟨fun θ η h => ?_, fun φ => ?_⟩⟩, b,
    fun θ => ⟨c θ, fun hT => axioms_of_faithful T θ⟩, fun P 𝓡 hr θ w hw => twist_functional_pairing T P 𝓡 hr θ w hw⟩
  · obtain ⟨u1, u2, u3, u4, u5⟩ := universal_form T
    exact ⟨u1, u2, u3, u4, u5, fun ρ h => rForm_unique (ofFunctor T) ρ h⟩
  · have h' := congrArg Subtype.val h
    exact (a5 hF _ (twistFunctional_cocentral η)).unique h' rfl
  · obtain ⟨θ, h, -⟩ := a5 hF φ.1 φ.2
    exact ⟨θ, Subtype.ext h⟩

end QOU.CoendRibbon
