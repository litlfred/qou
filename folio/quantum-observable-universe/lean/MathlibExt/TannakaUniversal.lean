import MathlibExt.TannakaMonoidal
import Mathlib.RingTheory.Bialgebra.Hom

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The universal property of the coend of a fibre functor

A bialgebra `B` that coacts on all fibres, naturally and compatibly with tensor products, does so through
a unique bialgebra map from the coend (`existsUnique_bialgHom`). For linear maps into an `R`-module the
statement needs only naturality (`ofCoaction`).
-/

set_option autoImplicit false

namespace MathlibExt.FibreCoend

open CategoryTheory MonoidalCategory TensorProduct Module

universe w v u

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  {F : FibreFunctor.{w, v, u} R C}

section

variable {N : Type*} [AddCommGroup N] [Module R N] (θ : ∀ X, F.obj X →ₗ[R] F.obj X ⊗[R] N)
  (nat : ∀ {X Y : C} (f : X ⟶ Y) (x : F.obj X), θ Y (F.map f x) = (F.map f).rTensor N (θ X x))

/-- The linear map from the coend given by a natural family `F X → F X ⊗ N`. -/
noncomputable def ofCoaction : Coend F →ₗ[R] N :=
  lift (fun X => LinearMap.mk₂ R (fun ψ x => TensorProduct.lid R N (ψ.rTensor N (θ X x)))
      (fun _ _ _ => by beta_reduce; rw [LinearMap.rTensor_add, LinearMap.add_apply, map_add])
      (fun _ _ _ => by beta_reduce; rw [LinearMap.rTensor_smul, LinearMap.smul_apply, map_smul])
      (fun _ _ _ => by simp only [map_add])
      (fun _ _ _ => by simp only [map_smul]))
    fun X Y f ψ x => by
      change TensorProduct.lid R N ((ψ ∘ₗ F.map f).rTensor N (θ X x)) =
        TensorProduct.lid R N (ψ.rTensor N (θ Y (F.map f x)))
      rw [nat, LinearMap.rTensor_comp, LinearMap.comp_apply]

theorem ofCoaction_coeff (X : C) (ψ : Dual R (F.obj X)) (x : F.obj X) :
    ofCoaction θ nat (coeff X ψ x) = TensorProduct.lid R N (ψ.rTensor N (θ X x)) := by
  rw [ofCoaction]; erw [lift_coeff]; (try rfl)

theorem lid_rTensor_lTensor {M A : Type*} [AddCommGroup M] [Module R M] [AddCommGroup A] [Module R A]
    (ψ : Dual R M) (f : A →ₗ[R] N) (t : M ⊗[R] A) :
    TensorProduct.lid R N (ψ.rTensor N (f.lTensor M t)) =
      f (TensorProduct.lid R A (ψ.rTensor A t)) := by
  induction t with
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul m a => simp

theorem lTensor_ofCoaction (X : C) (x : F.obj X) :
    (ofCoaction θ nat).lTensor (F.obj X) (coact X x) = θ X x :=
  F.ext_rTensor fun ψ => (TensorProduct.lid R N).injective <| by
    rw [lid_rTensor_lTensor, dual_coact, ofCoaction_coeff]

omit nat in
/-- A linear map from the coend is determined by the family it induces. -/
theorem lTensor_coact_injective {f g : Coend F →ₗ[R] N}
    (h : ∀ X x, f.lTensor (F.obj X) (coact X x) = g.lTensor (F.obj X) (coact X x)) : f = g :=
  coend_ext fun X ψ x => by
    rw [← dual_coact X ψ x, ← lid_rTensor_lTensor, ← lid_rTensor_lTensor, h]

end

variable (F) in
/-- A coaction of a bialgebra `B` on the fibre functor: a natural family of coactions on the fibres that
is compatible with the unit and with tensor products. -/
structure FibreCoaction (B : Type*) [Ring B] [Bialgebra R B] where
  θ : ∀ X, F.obj X →ₗ[R] F.obj X ⊗[R] B
  nat : ∀ {X Y : C} (f : X ⟶ Y) (x : F.obj X), θ Y (F.map f x) = (F.map f).rTensor B (θ X x)
  coassoc : ∀ X x, TensorProduct.assoc R _ _ _ ((θ X).rTensor B (θ X x)) =
    (Coalgebra.comul (R := R) (A := B)).lTensor (F.obj X) (θ X x)
  counit : ∀ X x,
    TensorProduct.rid R _ ((Coalgebra.counit (R := R) (A := B)).lTensor (F.obj X) (θ X x)) = x
  unit : θ (𝟙_ C) (F.unit 1) = F.unit 1 ⊗ₜ 1
  tens : ∀ X Y x y, θ (X ⊗ Y) (F.mu X Y (x ⊗ₜ y)) = (F.mu X Y).toLinearMap.rTensor B
    (FGComodule.mulMap (F.obj X) (F.obj Y) B (θ X x ⊗ₜ θ Y y))

variable (F) in
/-- The coaction of the coend itself. -/
noncomputable def FibreCoaction.univ : FibreCoaction F (Coend F) where
  θ := coact
  nat := coact_nat
  coassoc := coact_coassoc
  counit := coact_counit
  unit := coact_unit F 1
  tens X Y x y := coact_mu F X Y (x ⊗ₜ y)

/-- **The universal property of the coend.** Every coaction of a bialgebra `B` on the fibre functor is
`x ↦ x₀ ⊗ f(x₁)` for exactly one bialgebra map `f` from the coend to `B`. -/
theorem existsUnique_bialgHom {B : Type*} [Ring B] [Bialgebra R B] (c : FibreCoaction F B) :
    ∃! f : Coend F →ₐc[R] B, ∀ X x, c.θ X x = (f : Coend F →ₗ[R] B).lTensor (F.obj X) (coact X x) := by
  obtain ⟨θ, nat, coassoc, counit, unit, tens⟩ := c
  let g := ofCoaction θ nat
  let M : C → FGComodule R B := fun X =>
    { carrier := F.obj X
      finite := (fibreComodule F X).finite
      projective := (fibreComodule F X).projective
      coact := θ X
      coassoc := coassoc X
      counit := counit X }
  have hg : ∀ X ψ x, g (coeff X ψ x) = (M X).cf ψ x := fun X ψ x => ofCoaction_coeff θ nat X ψ x
  have hgl : ∀ X x, g.lTensor (F.obj X) (coact X x) = θ X x := lTensor_ofCoaction θ nat
  have h1 : g 1 = 1 := by
    rw [one_eq, ofCoaction_coeff, unit]
    simp
  have hm : ∀ a b, g (a * b) = g a * g b := fun a b => by
    have h : mul.compr₂ g = (LinearMap.mul R B).compl₁₂ g g := by
      refine coend_ext₂ fun X ψ x Y φ y => ?_
      simp only [LinearMap.compr₂_apply, LinearMap.compl₁₂_apply, LinearMap.mul_apply', mul_coeff, g,
        ofCoaction_coeff, tens]
      generalize θ X x = t
      generalize θ Y y = s
      induction t with
      | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, add_mul, ha, hb]
      | tmul x a =>
        induction s with
        | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, mul_add, ha, hb]
        | tmul y b =>
          simp only [FGComodule.mulMap_tmul, LinearMap.rTensor_tmul, TensorProduct.lid_tmul,
            LinearEquiv.coe_coe, dtens_mu, smul_mul_smul_comm]
    exact LinearMap.congr_fun₂ h a b
  let f : Coend F →ₐ[R] B := AlgHom.ofLinearMap g h1 hm
  have hcu : (Bialgebra.counitAlgHom R B).comp f = Bialgebra.counitAlgHom R (Coend F) :=
    AlgHom.toLinearMap_injective (coend_ext fun X ψ x => by
      change Coalgebra.counit (R := R) (g (coeff X ψ x)) = Coalgebra.counit (R := R) (coeff X ψ x)
      rw [hg]; erw [(M X).counit_cf, counit_coeff])
  have hco : (Algebra.TensorProduct.map f f).comp (Bialgebra.comulAlgHom R (Coend F)) =
      (Bialgebra.comulAlgHom R B).comp f :=
    AlgHom.toLinearMap_injective (coend_ext fun X ψ x => by
      change TensorProduct.map g g (Coalgebra.comul (R := R) (coeff X ψ x)) =
        Coalgebra.comul (R := R) (g (coeff X ψ x))
      rw [hg]; erw [(M X).comul_cf]
      change _ = ((M X).cf ψ).rTensor B (θ X x)
      rw [← hgl X x, coact_apply, comul_coeff]
      simp only [map_sum, TensorProduct.map_tmul, LinearMap.lTensor_tmul, LinearMap.rTensor_tmul, hg])
  refine ⟨BialgHom.ofAlgHom f hcu hco, fun X x => (hgl X x).symm, fun f' hf' => ?_⟩
  have h : (f' : Coend F →ₗ[R] B) = g := lTensor_coact_injective fun X x => by rw [hgl, ← hf']
  exact BialgHom.ext fun a => LinearMap.congr_fun h a

end MathlibExt.FibreCoend
