import MathlibExt.FibreCoendFunctional
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.RingTheory.HopfAlgebra.Basic

/-!
# The antipode of the coend of a fibre functor on a rigid category

If every object `X` of `C` has a dual `Xᘁ`, then `F Xᘁ` is the dual module of `F X` (`dualEquiv`),
and `S t_X(ψ, x) = t_{Xᘁ}(⟨·, x⟩, ψ)` is an antipode, so the coend is a Hopf algebra. A functional
`φ` satisfies `φ ∘ S = φ` exactly when it acts on `F Xᘁ` by the transpose of its action on `F X`
(`comp_antipode_iff`).
-/

set_option autoImplicit false

namespace MathlibExt.FibreCoend

open CategoryTheory MonoidalCategory TensorProduct Module

universe w v u

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  {F : FibreFunctor.{w, v, u} R C}

theorem FibreFunctor.unit_eq (r : R) : F.unit r = r • F.unit 1 := by
  rw [← map_smul, smul_eq_mul, mul_one]

theorem FibreFunctor.map_whiskerRight {X X' : C} (f : X ⟶ X') (Y : C) (x : F.obj X) (y : F.obj Y) :
    F.map (f ▷ Y) (F.mu X Y (x ⊗ₜ y)) = F.mu X' Y (F.map f x ⊗ₜ y) := by
  rw [← tensorHom_id, F.mu_nat, F.map_id]

theorem FibreFunctor.map_whiskerLeft {Y Y' : C} (X : C) (f : Y ⟶ Y') (x : F.obj X) (y : F.obj Y) :
    F.map (X ◁ f) (F.mu X Y (x ⊗ₜ y)) = F.mu X Y' (x ⊗ₜ F.map f y) := by
  rw [← id_tensorHom, F.mu_nat, F.map_id]

theorem FibreFunctor.map_iso_inv {X Y : C} (f : X ≅ Y) {x : F.obj X} {y : F.obj Y}
    (h : F.map f.hom x = y) : F.map f.inv y = x := by
  rw [← h, ← F.map_comp, f.hom_inv_id, F.map_id]

theorem coeff_unit (r : R) (φ : Dual R (F.obj (𝟙_ C))) :
    coeff (𝟙_ C) φ (F.unit r) = (r * φ (F.unit 1)) • (1 : Coend F) := by
  have h : φ = φ (F.unit 1) • F.unit.symm.toLinearMap := LinearMap.ext fun u => by
    obtain ⟨s, rfl⟩ := F.unit.surjective u
    rw [FibreFunctor.unit_eq]; simp [mul_comm]
  rw [FibreFunctor.unit_eq, map_smul]
  conv_lhs => rw [h]
  rw [map_smul, LinearMap.smul_apply, smul_smul, one_eq]

section Pairing

variable (X Y : C) [ExactPairing X Y]

/-- The pairing `F Y ⊗ F X → R` given by the evaluation `Y ⊗ X ⟶ 𝟙`. -/
noncomputable def pair : F.obj Y →ₗ[R] F.obj X →ₗ[R] R :=
  (mu₂ Y X).compr₂ (F.unit.symm.toLinearMap ∘ₗ F.map (ε_ X Y))

theorem map_ev (ξ : F.obj Y) (x : F.obj X) :
    F.map (ε_ X Y) (F.mu Y X (ξ ⊗ₜ x)) = pair X Y ξ x • F.unit 1 := by
  rw [← FibreFunctor.unit_eq]
  exact (F.unit.apply_symm_apply _).symm

/-- The element of `F X ⊗ F Y` given by the coevaluation `𝟙 ⟶ X ⊗ Y`. -/
noncomputable def cop : F.obj X ⊗[R] F.obj Y := (F.mu X Y).symm (F.map (η_ X Y) (F.unit 1))

theorem mu_cop : F.mu X Y (cop X Y) = F.map (η_ X Y) (F.unit 1) := LinearEquiv.apply_symm_apply _ _

/-- First triangle identity: `Σ a ⟨b, x⟩ = x` for `cop = Σ a ⊗ b`. -/
theorem zigzag_left (x : F.obj X) :
    TensorProduct.rid R _ (((pair X Y).flip x).lTensor (F.obj X) (cop X Y)) = x := by
  have key : ∀ k : F.obj X ⊗[R] F.obj Y,
      F.map (ρ_ X).hom (F.map (X ◁ ε_ X Y) (F.map (α_ X Y X).hom (F.mu _ _ (F.mu _ _ k ⊗ₜ x))))
        = TensorProduct.rid R _ (((pair X Y).flip x).lTensor (F.obj X) k) := fun k => by
    induction k with
    | zero => simp
    | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb]
    | tmul a b =>
      rw [F.assoc, FibreFunctor.map_whiskerLeft, map_ev, TensorProduct.tmul_smul, map_smul,
        map_smul, F.right_unit]
      simp
  rw [← key, mu_cop, ← FibreFunctor.map_whiskerRight, ← F.map_comp, ← F.map_comp, ← F.map_comp,
    ExactPairing.evaluation_coevaluation_assoc]
  simp [F.left_unit]

/-- Second triangle identity: `Σ ⟨ξ, a⟩ b = ξ` for `cop = Σ a ⊗ b`. -/
theorem zigzag_right (ξ : F.obj Y) :
    TensorProduct.lid R _ ((pair X Y ξ).rTensor (F.obj Y) (cop X Y)) = ξ := by
  have key : ∀ k : F.obj X ⊗[R] F.obj Y,
      F.map (λ_ Y).hom (F.map (ε_ X Y ▷ Y) (F.map (α_ Y X Y).inv (F.mu _ _ (ξ ⊗ₜ F.mu _ _ k))))
        = TensorProduct.lid R _ ((pair X Y ξ).rTensor (F.obj Y) k) := fun k => by
    induction k with
    | zero => simp
    | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
    | tmul a b =>
      rw [FibreFunctor.map_iso_inv (α_ Y X Y) (F.assoc Y X Y ξ a b),
        FibreFunctor.map_whiskerRight, map_ev, ← TensorProduct.smul_tmul', map_smul,
        map_smul, F.left_unit]
      simp
  rw [← key, mu_cop, ← FibreFunctor.map_whiskerLeft, ← F.map_comp, ← F.map_comp, ← F.map_comp,
    ExactPairing.coevaluation_evaluation_assoc]
  simp [F.right_unit]

/-- The vector of `F Y` that represents a functional on `F X`. -/
noncomputable def rep : Dual R (F.obj X) →ₗ[R] F.obj Y :=
  { toFun := fun ψ => TensorProduct.lid R _ (ψ.rTensor (F.obj Y) (cop X Y))
    map_add' := fun a b => by rw [LinearMap.rTensor_add, LinearMap.add_apply, map_add]
    map_smul' := fun r a => by
      rw [LinearMap.rTensor_smul, LinearMap.smul_apply, map_smul]; rfl }

theorem rep_apply (ψ : Dual R (F.obj X)) :
    rep X Y ψ = TensorProduct.lid R _ (ψ.rTensor (F.obj Y) (cop X Y)) := rfl

@[simp] theorem pair_rep (ψ : Dual R (F.obj X)) (x : F.obj X) : pair X Y (rep X Y ψ) x = ψ x := by
  have key : ∀ k : F.obj X ⊗[R] F.obj Y,
      pair X Y (TensorProduct.lid R _ (ψ.rTensor (F.obj Y) k)) x
        = ψ (TensorProduct.rid R _ (((pair X Y).flip x).lTensor (F.obj X) k)) := fun k => by
    induction k with
    | zero => simp
    | add a b ha hb => simp only [map_add, LinearMap.add_apply, ha, hb]
    | tmul a b => simp [mul_comm]
  rw [rep_apply, key, zigzag_left]

@[simp] theorem rep_pair (ξ : F.obj Y) : rep X Y (pair X Y ξ) = ξ := zigzag_right X Y ξ

/-- `F Y` is the dual of `F X`. -/
noncomputable def dualEquiv : F.obj Y ≃ₗ[R] Dual R (F.obj X) :=
  LinearEquiv.ofLinear (pair X Y) (rep X Y)
    (LinearMap.ext fun ψ => LinearMap.ext fun x => pair_rep X Y ψ x)
    (LinearMap.ext fun ξ => rep_pair X Y ξ)

theorem pair_injective {ξ ζ : F.obj Y} (h : ∀ x, pair X Y ξ x = pair X Y ζ x) : ξ = ζ :=
  (dualEquiv X Y).injective (LinearMap.ext h)

/-- `Σ_i e_i ⊗ rep(e^i)` is the coevaluation element. -/
theorem sum_e_tmul_rep : ∑ i, F.e X i ⊗ₜ[R] rep X Y (F.e' X i) = cop X Y := by
  have key : ∀ k : F.obj X ⊗[R] F.obj Y,
      ∑ i, F.e X i ⊗ₜ[R] TensorProduct.lid R _ ((F.e' X i).rTensor (F.obj Y) k) = k := fun k => by
    induction k with
    | zero => simp
    | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, Finset.sum_add_distrib, ha, hb]
    | tmul a b =>
      conv_rhs => rw [← F.sum_e X a]
      simp [TensorProduct.sum_tmul, TensorProduct.smul_tmul]
  exact key _

end Pairing

variable [RightRigidCategory C]

/-- The transpose of `F f` is `F (fᘁ)`. -/
theorem pair_mate {X Y : C} (f : X ⟶ Y) (ξ : F.obj Yᘁ) (x : F.obj X) :
    pair X Xᘁ (F.map (fᘁ) ξ) x = pair Y Yᘁ ξ (F.map f x) := by
  change F.unit.symm (F.map _ (F.mu _ _ (F.map (fᘁ) ξ ⊗ₜ x)))
    = F.unit.symm (F.map _ (F.mu _ _ (ξ ⊗ₜ F.map f x)))
  rw [← FibreFunctor.map_whiskerRight, ← FibreFunctor.map_whiskerLeft, ← F.map_comp, ← F.map_comp,
    rightAdjointMate_comp_evaluation]

theorem map_mate_rep {X Y : C} (f : X ⟶ Y) (ψ : Dual R (F.obj Y)) :
    F.map (fᘁ) (rep Y Yᘁ ψ) = rep X Xᘁ (ψ ∘ₗ F.map f) :=
  pair_injective X Xᘁ fun x => by rw [pair_mate, pair_rep, pair_rep]; rfl

/-- **The antipode** `S t_X(ψ, x) = t_{X^*}(⟨·, x⟩, ψ)`. -/
noncomputable def antipodeLin : Coend F →ₗ[R] Coend F :=
  lift (fun X => ((coeff Xᘁ).flip ∘ₗ rep X Xᘁ).compl₂ (pair X Xᘁ).flip) fun X Y f ψ x => by
    change coeff Xᘁ ((pair X Xᘁ).flip x) (rep X Xᘁ (ψ ∘ₗ F.map f))
      = coeff Yᘁ ((pair Y Yᘁ).flip (F.map f x)) (rep Y Yᘁ ψ)
    rw [← map_mate_rep, ← coeff_dinat]
    congr 2
    exact LinearMap.ext fun ξ => pair_mate f ξ x

theorem antipodeLin_coeff (X : C) (ψ : Dual R (F.obj X)) (x : F.obj X) :
    antipodeLin (coeff X ψ x) = coeff Xᘁ ((pair X Xᘁ).flip x) (rep X Xᘁ ψ) := lift_coeff _ _ X ψ x

theorem antipode_left (X : C) (ψ : Dual R (F.obj X)) (x : F.obj X) :
    ∑ i, antipodeLin (coeff X ψ (F.e X i)) * coeff X (F.e' X i) x = ψ x • (1 : Coend F) := by
  have h : ∑ i, dtens Xᘁ X ((pair X Xᘁ).flip (F.e X i)) (F.e' X i)
      = F.unit.symm.toLinearMap ∘ₗ F.map (ε_ X Xᘁ) := dual_ext_mu fun ξ y => by
    simp only [LinearMap.sum_apply, dtens_mu, LinearMap.flip_apply]
    change _ = pair X Xᘁ ξ y
    conv_rhs => rw [← F.sum_e X y]
    simp [mul_comm]
  simp only [antipodeLin_coeff, coeff_mul_coeff]
  simp only [← LinearMap.sum_apply, ← map_sum]
  rw [h, coeff_dinat, map_ev, pair_rep, ← FibreFunctor.unit_eq, coeff_unit]
  simp

theorem antipode_right (X : C) (ψ : Dual R (F.obj X)) (x : F.obj X) :
    ∑ i, coeff X ψ (F.e X i) * antipodeLin (coeff X (F.e' X i) x) = ψ x • (1 : Coend F) := by
  simp only [antipodeLin_coeff, coeff_mul_coeff]
  simp only [← map_sum]
  rw [sum_e_tmul_rep, mu_cop, ← coeff_dinat, coeff_unit, one_mul]
  congr 1
  have key : ∀ k : F.obj X ⊗[R] F.obj Xᘁ, dtens X Xᘁ ψ ((pair X Xᘁ).flip x) (F.mu _ _ k)
      = ψ (TensorProduct.rid R _ (((pair X Xᘁ).flip x).lTensor (F.obj X) k)) := fun k => by
    induction k with
    | zero => simp
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul a b => simp [mul_comm]
  rw [LinearMap.comp_apply, ← mu_cop, key, zigzag_left]

/-- **The coend of a fibre functor on a rigid category is a Hopf algebra.** -/
noncomputable instance : HopfAlgebra R (Coend F) where
  antipode := antipodeLin
  mul_antipode_rTensor_comul := coend_ext fun X ψ x => by
    simp only [LinearMap.comp_apply, comul_coeff, counit_coeff, map_sum, LinearMap.rTensor_tmul,
      LinearMap.mul'_apply, Algebra.linearMap_apply, Algebra.algebraMap_eq_smul_one]
    exact antipode_left X ψ x
  mul_antipode_lTensor_comul := coend_ext fun X ψ x => by
    simp only [LinearMap.comp_apply, comul_coeff, counit_coeff, map_sum, LinearMap.lTensor_tmul,
      LinearMap.mul'_apply, Algebra.linearMap_apply, Algebra.algebraMap_eq_smul_one]
    exact antipode_right X ψ x

theorem antipode_coeff (X : C) (ψ : Dual R (F.obj X)) (x : F.obj X) :
    HopfAlgebra.antipode R (coeff X ψ x) = coeff Xᘁ ((pair X Xᘁ).flip x) (rep X Xᘁ ψ) :=
  antipodeLin_coeff X ψ x

/-- **Duality.** `φ ∘ S = φ` exactly when `φ` acts on each `F X^*` by the transpose of its action on
`F X`. -/
theorem comp_antipode_iff (φ : Dual R (Coend F)) :
    φ ∘ₗ HopfAlgebra.antipode R (A := Coend F) = φ ↔
      ∀ (X : C) (ξ : F.obj Xᘁ) (x : F.obj X), pair X Xᘁ (act φ Xᘁ ξ) x = pair X Xᘁ ξ (act φ X x) := by
  have h : ∀ X ψ x, φ (HopfAlgebra.antipode R (coeff X ψ x))
      = pair X Xᘁ (act φ Xᘁ (rep X Xᘁ ψ)) x := fun X ψ x => by
    rw [antipode_coeff, ← dual_act]; rfl
  constructor
  · intro H X ξ x
    have := LinearMap.congr_fun H (coeff X (pair X Xᘁ ξ) x)
    rw [LinearMap.comp_apply, h, rep_pair] at this
    rw [this, dual_act]
  · intro H
    exact coend_ext fun X ψ x => by rw [LinearMap.comp_apply, h, H, pair_rep, dual_act]

end MathlibExt.FibreCoend
