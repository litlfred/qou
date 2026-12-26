import MathlibExt.TannakaEquivalence
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.CategoryTheory.Abelian.Exact
import Mathlib.CategoryTheory.Linear.LinearFunctor

/-!
# Tannaka–Krein reconstruction as a monoidal equivalence

The finitely generated projective comodules over a bialgebra `A` form a monoidal category, with
coaction `x ⊗ y ↦ x₀ ⊗ y₀ ⊗ x₁ y₁` on the tensor product. For a fibre functor `F` on a monoidal category
`C`, the comparison functor `compare F` is monoidal, through the isomorphisms `F X ⊗ F Y ≃ F (X ⊗ Y)`.

`ofFunctor_isExact`: a linear monoidal functor that preserves finite limits and colimits gives an exact
fibre functor.
-/

set_option autoImplicit false

namespace MathlibExt.FibreCoend

open CategoryTheory MonoidalCategory Limits TensorProduct Module

universe w v u

namespace FGComodule

variable {R : Type w} [CommRing R]

/-- The map `(x ⊗ a) ⊗ (y ⊗ b) ↦ (x ⊗ y) ⊗ a b`. -/
noncomputable def mulMap (M N : Type*) [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
    (B : Type*) [Ring B] [Algebra R B] :
    (M ⊗[R] B) ⊗[R] (N ⊗[R] B) →ₗ[R] (M ⊗[R] N) ⊗[R] B :=
  (LinearMap.mul' R B).lTensor (M ⊗[R] N) ∘ₗ (TensorProduct.tensorTensorTensorComm R M B N B).toLinearMap

@[simp] theorem mulMap_tmul {M N : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
    {B : Type*} [Ring B] [Algebra R B] (x : M) (a : B) (y : N) (b : B) :
    mulMap (R := R) M N B ((x ⊗ₜ a) ⊗ₜ (y ⊗ₜ b)) = (x ⊗ₜ y) ⊗ₜ (a * b) := rfl

variable {A : Type*} [Ring A] [Bialgebra R A]

/-- The coaction on a tensor product. -/
noncomputable def tcoact (M N : FGComodule R A) :
    M.carrier ⊗[R] N.carrier →ₗ[R] (M.carrier ⊗[R] N.carrier) ⊗[R] A :=
  mulMap M.carrier N.carrier A ∘ₗ TensorProduct.map M.coact N.coact

@[simp] theorem tcoact_tmul (M N : FGComodule R A) (x : M.carrier) (y : N.carrier) :
    tcoact M N (x ⊗ₜ y) = mulMap M.carrier N.carrier A (M.coact x ⊗ₜ N.coact y) := rfl

/-- The tensor product of two comodules. -/
noncomputable def tensor (M N : FGComodule R A) : FGComodule R A where
  carrier := M.carrier ⊗[R] N.carrier
  coact := tcoact M N
  coassoc u := by
    have h1 : ∀ (t : M.carrier ⊗[R] A) (s : N.carrier ⊗[R] A),
        TensorProduct.assoc R _ _ _ ((tcoact M N).rTensor A (mulMap _ _ A (t ⊗ₜ s))) =
          mulMap M.carrier N.carrier (A ⊗[R] A)
            (TensorProduct.assoc R _ _ _ (M.coact.rTensor A t) ⊗ₜ
              TensorProduct.assoc R _ _ _ (N.coact.rTensor A s)) := fun t s => by
      induction t with
      | zero => simp
      | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb]
      | tmul x a =>
        induction s with
        | zero => simp
        | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
        | tmul y b =>
          simp only [mulMap_tmul, LinearMap.rTensor_tmul, tcoact_tmul]
          generalize M.coact x = t
          generalize N.coact y = s
          induction t with
          | zero => simp
          | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb]
          | tmul x' a' =>
            induction s with
            | zero => simp
            | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, TensorProduct.add_tmul, ha, hb]
            | tmul y' b' => simp
    have h2 : ∀ (t : M.carrier ⊗[R] A) (s : N.carrier ⊗[R] A),
        (Coalgebra.comul (R := R) (A := A)).lTensor _ (mulMap _ _ A (t ⊗ₜ s)) =
          mulMap M.carrier N.carrier (A ⊗[R] A)
            ((Coalgebra.comul (R := R) (A := A)).lTensor _ t ⊗ₜ
              (Coalgebra.comul (R := R) (A := A)).lTensor _ s) := fun t s => by
      induction t with
      | zero => simp
      | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb]
      | tmul x a =>
        induction s with
        | zero => simp
        | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
        | tmul y b => simp
    induction u with
    | zero => simp
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul x y => rw [tcoact_tmul, h1, h2, M.coassoc, N.coassoc]
  counit u := by
    have h : ∀ (t : M.carrier ⊗[R] A) (s : N.carrier ⊗[R] A),
        TensorProduct.rid R _ ((Coalgebra.counit (R := R) (A := A)).lTensor _
          (mulMap M.carrier N.carrier A (t ⊗ₜ s))) =
        TensorProduct.rid R _ ((Coalgebra.counit (R := R) (A := A)).lTensor _ t) ⊗ₜ
          TensorProduct.rid R _ ((Coalgebra.counit (R := R) (A := A)).lTensor _ s) := fun t s => by
      induction t with
      | zero => simp
      | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb]
      | tmul x a =>
        induction s with
        | zero => simp
        | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
        | tmul y b =>
          simp only [mulMap_tmul, LinearMap.lTensor_tmul, Bialgebra.counit_mul, TensorProduct.rid_tmul,
            TensorProduct.smul_tmul', TensorProduct.tmul_smul, mul_smul]
          exact congrArg (· ⊗ₜ[R] y) (smul_comm _ _ _)
    induction u with
    | zero => simp
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul x y => rw [tcoact_tmul, h, M.counit, N.counit]

variable (R A) in
/-- The trivial comodule `R`. -/
noncomputable def unit : FGComodule R A where
  carrier := R
  coact := (TensorProduct.mk R R A).flip 1
  coassoc r := by simp [Algebra.TensorProduct.one_def]
  counit r := by simp

/-- The tensor product of two comodule maps. -/
noncomputable def tmap {M M' N N' : FGComodule R A} (f : M ⟶ M') (g : N ⟶ N') :
    tensor M N ⟶ tensor M' N' where
  lin := TensorProduct.map f.lin g.lin
  comm := fun (u : M.carrier ⊗[R] N.carrier) => by
    have h : ∀ (t : M.carrier ⊗[R] A) (s : N.carrier ⊗[R] A),
        mulMap M'.carrier N'.carrier A (f.lin.rTensor A t ⊗ₜ g.lin.rTensor A s) =
          (TensorProduct.map f.lin g.lin).rTensor A (mulMap _ _ A (t ⊗ₜ s)) := fun t s => by
      induction t with
      | zero => simp
      | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb]
      | tmul x a =>
        induction s with
        | zero => simp
        | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
        | tmul y b => simp
    change tcoact M' N' _ = LinearMap.rTensor A _ (tcoact M N u)
    induction u with
    | zero => simp
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul x y =>
      exact (congrArg (mulMap M'.carrier N'.carrier A)
        (congrArg₂ (· ⊗ₜ[R] ·) (f.comm x) (g.comm y))).trans (h (M.coact x) (N.coact y))

/-- An isomorphism of comodules from a linear equivalence. -/
noncomputable def isoOfEquiv {M N : FGComodule R A} (e : M.carrier ≃ₗ[R] N.carrier)
    (h : ∀ m, N.coact (e m) = e.toLinearMap.rTensor A (M.coact m)) : M ≅ N :=
  isoOfBijective ⟨e.toLinearMap, h⟩ e.bijective

@[simp] theorem isoOfEquiv_hom {M N : FGComodule R A} (e : M.carrier ≃ₗ[R] N.carrier)
    (h : ∀ m, N.coact (e m) = e.toLinearMap.rTensor A (M.coact m)) :
    Hom.lin (isoOfEquiv e h).hom = e.toLinearMap := rfl

theorem assoc_comm (M N P : FGComodule R A) (u : (M.carrier ⊗[R] N.carrier) ⊗[R] P.carrier) :
    tcoact M (tensor N P) (TensorProduct.assoc R _ _ _ u) =
      (TensorProduct.assoc R M.carrier N.carrier P.carrier).toLinearMap.rTensor A
        (tcoact (tensor M N) P u) := by
  have h : ∀ (t : M.carrier ⊗[R] A) (s : N.carrier ⊗[R] A) (r : P.carrier ⊗[R] A),
      mulMap M.carrier (N.carrier ⊗[R] P.carrier) A (t ⊗ₜ mulMap _ _ A (s ⊗ₜ r)) =
        (TensorProduct.assoc R M.carrier N.carrier P.carrier).toLinearMap.rTensor A
          (mulMap (M.carrier ⊗[R] N.carrier) P.carrier A (mulMap _ _ A (t ⊗ₜ s) ⊗ₜ r)) := fun t s r => by
    induction t with
    | zero => simp
    | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb]
    | tmul x a =>
      induction s with
      | zero => simp
      | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, TensorProduct.add_tmul, ha, hb]
      | tmul y b =>
        induction r with
        | zero => simp
        | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
        | tmul z c => simp [mul_assoc]
  induction u with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul u z =>
    induction u with
    | zero => simp
    | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb]
    | tmul x y => exact h (M.coact x) (N.coact y) (P.coact z)

theorem lid_comm (M : FGComodule R A) (u : R ⊗[R] M.carrier) :
    M.coact (TensorProduct.lid R _ u) =
      (TensorProduct.lid R M.carrier).toLinearMap.rTensor A (tcoact (unit R A) M u) := by
  have h : ∀ (r : R) (t : M.carrier ⊗[R] A), r • t =
      (TensorProduct.lid R M.carrier).toLinearMap.rTensor A
        (mulMap R M.carrier A ((r ⊗ₜ (1 : A)) ⊗ₜ t)) := fun r t => by
    induction t with
    | zero => simp
    | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, smul_add, ha, hb]
    | tmul x a => simp [TensorProduct.smul_tmul']
  induction u with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul r x =>
    rw [TensorProduct.lid_tmul, map_smul, h]; rfl

theorem rid_comm (M : FGComodule R A) (u : M.carrier ⊗[R] R) :
    M.coact (TensorProduct.rid R _ u) =
      (TensorProduct.rid R M.carrier).toLinearMap.rTensor A (tcoact M (unit R A) u) := by
  have h : ∀ (r : R) (t : M.carrier ⊗[R] A), r • t =
      (TensorProduct.rid R M.carrier).toLinearMap.rTensor A
        (mulMap M.carrier R A (t ⊗ₜ (r ⊗ₜ (1 : A)))) := fun r t => by
    induction t with
    | zero => simp
    | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, smul_add, ha, hb]
    | tmul x a => simp [TensorProduct.smul_tmul']
  induction u with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul x r =>
    rw [TensorProduct.rid_tmul, map_smul, h]; rfl

noncomputable instance : MonoidalCategoryStruct (FGComodule R A) where
  tensorObj := tensor
  whiskerLeft M _ _ f := tmap (𝟙 M) f
  whiskerRight f N := tmap f (𝟙 N)
  tensorHom f g := tmap f g
  tensorUnit := unit R A
  associator M N P := isoOfEquiv (TensorProduct.assoc R _ _ _) (assoc_comm M N P)
  leftUnitor M := isoOfEquiv (TensorProduct.lid R _) (lid_comm M)
  rightUnitor M := isoOfEquiv (TensorProduct.rid R _) (rid_comm M)

/-- **The finitely generated projective comodules over a bialgebra form a monoidal category.** -/
noncomputable instance : MonoidalCategory (FGComodule R A) := .ofTensorHom
  (id_tensorHom_id := fun _ _ => hom_ext TensorProduct.map_id)
  (tensorHom_comp_tensorHom := fun _ _ _ _ => hom_ext (TensorProduct.map_comp _ _ _ _).symm)
  (associator_naturality := fun _ _ _ => hom_ext (TensorProduct.ext_threefold fun _ _ _ => rfl))
  (leftUnitor_naturality := fun f => hom_ext
    (TensorProduct.ext' fun r x => (map_smul f.lin r x).symm))
  (rightUnitor_naturality := fun f => hom_ext
    (TensorProduct.ext' fun x r => (map_smul f.lin r x).symm))
  (pentagon := fun _ _ _ _ => hom_ext (TensorProduct.ext_fourfold fun _ _ _ _ => rfl))
  (triangle := fun _ _ => hom_ext (TensorProduct.ext_threefold fun x (r : R) y =>
    (TensorProduct.smul_tmul r x y).symm))

variable (R A) in
/-- The forgetful functor to modules. -/
def forget : FGComodule R A ⥤ ModuleCat.{w} R where
  obj M := ModuleCat.of R M.carrier
  map f := ModuleCat.ofHom f.lin

end FGComodule

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]

section

variable (F : FibreFunctor.{w, v, u} R C)

theorem coact_mu (X Y : C) (u : F.obj X ⊗[R] F.obj Y) :
    coact (X ⊗ Y) (F.mu X Y u) = (F.mu X Y).toLinearMap.rTensor (Coend F)
      (FGComodule.tcoact (fibreComodule F X) (fibreComodule F Y) u) := by
  induction u with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul x y =>
    refine F.ext_rTensor fun ψ => (TensorProduct.lid R (Coend F)).injective ?_
    rw [dual_coact]
    have h : FGComodule.tcoact (fibreComodule F X) (fibreComodule F Y) (x ⊗ₜ y) =
        ∑ i, ∑ j, (F.e X i ⊗ₜ[R] F.e Y j) ⊗ₜ[R] (coeff X (F.e' X i) x * coeff Y (F.e' Y j) y) := by
      refine (congrArg (FGComodule.mulMap (F.obj X) (F.obj Y) (Coend F))
        (congrArg₂ (· ⊗ₜ[R] ·) (coact_apply X x) (coact_apply Y y))).trans ?_
      simp only [TensorProduct.sum_tmul, TensorProduct.tmul_sum, map_sum, FGComodule.mulMap_tmul]
      exact Finset.sum_comm
    rw [h]
    simp only [map_sum, LinearMap.rTensor_tmul, TensorProduct.lid_tmul, coeff_mul_coeff,
      LinearEquiv.coe_coe]
    have h2 : ψ = ∑ i, ∑ j, ψ (F.mu X Y (F.e X i ⊗ₜ F.e Y j)) • dtens X Y (F.e' X i) (F.e' Y j) := by
      refine dual_ext_mu fun a b => ?_
      conv_lhs => rw [← F.sum_e X a, ← F.sum_e Y b]
      simp only [TensorProduct.sum_tmul, TensorProduct.tmul_sum, map_sum, LinearMap.sum_apply,
        LinearMap.smul_apply, dtens_mu, ← TensorProduct.smul_tmul', TensorProduct.tmul_smul, map_smul,
        smul_eq_mul]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun j _ => by ring
    conv_lhs => rw [h2]
    simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply]

theorem coact_unit (r : R) :
    coact (F := F) (𝟙_ C) (F.unit r) = F.unit.toLinearMap.rTensor (Coend F) (r ⊗ₜ 1) := by
  refine F.ext_rTensor fun ψ => (TensorProduct.lid R (Coend F)).injective ?_
  have h1 : F.unit r = r • F.unit 1 := by rw [← map_smul, smul_eq_mul, mul_one]
  have h2 : ψ = ψ (F.unit 1) • F.unit.symm.toLinearMap := LinearMap.ext fun x => by
    obtain ⟨s, rfl⟩ := F.unit.surjective x
    have h3 : F.unit s = s • F.unit 1 := by rw [← map_smul, smul_eq_mul, mul_one]
    rw [LinearMap.smul_apply, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply, h3, map_smul,
      smul_eq_mul, smul_eq_mul, mul_comm]
  have h4 : coeff (𝟙_ C) ψ (F.unit 1) = ψ (F.unit 1) • (1 : Coend F) := by
    conv_lhs => rw [h2, map_smul, LinearMap.smul_apply]
    rfl
  rw [dual_coact, LinearMap.rTensor_tmul, LinearMap.rTensor_tmul, TensorProduct.lid_tmul,
    LinearEquiv.coe_coe, h1, map_smul, map_smul, h4, smul_assoc]

theorem unit_left (X : C) (r : R) (x : F.obj X) :
    r • x = F.map (λ_ X).hom (F.mu _ _ (F.unit r ⊗ₜ x)) := by
  have h1 : F.unit r = r • F.unit 1 := by rw [← map_smul, smul_eq_mul, mul_one]
  rw [h1, ← TensorProduct.smul_tmul', map_smul, map_smul, F.left_unit]

theorem unit_right (X : C) (x : F.obj X) (r : R) :
    r • x = F.map (ρ_ X).hom (F.mu _ _ (x ⊗ₜ F.unit r)) := by
  have h1 : F.unit r = r • F.unit 1 := by rw [← map_smul, smul_eq_mul, mul_one]
  rw [h1, TensorProduct.tmul_smul, map_smul, map_smul, F.right_unit]

/-- **The comparison functor is monoidal.** -/
noncomputable def compareCore : (compare F).CoreMonoidal where
  εIso := FGComodule.isoOfEquiv F.unit (coact_unit F)
  μIso X Y := FGComodule.isoOfEquiv (F.mu X Y) (coact_mu F X Y)
  μIso_hom_natural_left {X Y} f Z := FGComodule.hom_ext (TensorProduct.ext' fun x z => by
    have h := F.mu_nat f (𝟙 Z) x z
    rw [F.map_id, tensorHom_id] at h
    exact h.symm)
  μIso_hom_natural_right {X Y} Z f := FGComodule.hom_ext (TensorProduct.ext' fun z x => by
    have h := F.mu_nat (𝟙 Z) f z x
    rw [F.map_id, id_tensorHom] at h
    exact h.symm)
  associativity X Y Z := FGComodule.hom_ext (TensorProduct.ext_threefold fun x y z =>
    F.assoc X Y Z x y z)
  left_unitality X := FGComodule.hom_ext (TensorProduct.ext' (unit_left F X))
  right_unitality X := FGComodule.hom_ext (TensorProduct.ext' (unit_right F X))

noncomputable instance : (compare F).Monoidal := (compareCore F).toMonoidal

end

variable [Abelian C] [Linear R C] (T : C ⥤ ModuleCat.{w} R) [T.Monoidal]
  [∀ X, Module.Finite R (T.obj X)] [∀ X, Module.Projective R (T.obj X)]

theorem ofFunctor_isExact [T.Additive] [T.Linear R] [PreservesFiniteLimits T]
    [PreservesFiniteColimits T] : (ofFunctor T).IsExact where
  map_add f g x := by
    change (T.map (f + g)).hom x = _
    rw [T.map_add]; rfl
  map_smul r f x := by
    change (T.map (r • f)).hom x = _
    rw [T.map_smul]; rfl
  exact S hS := (ShortComplex.ShortExact.moduleCat_exact_iff_function_exact (S.map T)).1 (hS.map T)

end MathlibExt.FibreCoend
