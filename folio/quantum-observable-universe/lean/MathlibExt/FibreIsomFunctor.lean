import MathlibExt.FibreIsomClosed
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric

/-!
# Deligne's theorem on two fibre functors

Let `C` be a rigid abelian `R`-linear braided category, and `T`, `T'` two exact faithful `R`-linear
braided monoidal functors to `R`-modules with finitely generated projective values. `R`-modules carry the
swap as braiding.

* `exists_faithfullyFlat_isoOver`: over any commutative ring `R`, the functors `T` and `T'` become
  isomorphic as monoidal functors over a faithfully flat commutative `R`-algebra.
* `nonempty_monoidalIso`: over an algebraically closed field they are isomorphic as monoidal functors.
-/

set_option autoImplicit false

namespace MathlibExt.FibreIsom

open CategoryTheory MonoidalCategory Limits TensorProduct Module FibreCoend

universe w v u

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- A braided functor to modules gives a symmetric fibre functor. -/
theorem ofFunctor_isSymm [BraidedCategory C] (T : C ⥤ ModuleCat.{w} R) [T.Braided]
    [∀ X, Module.Finite R (T.obj X)] [∀ X, Module.Projective R (T.obj X)] :
    IsSymm (ofFunctor T) := fun X Y x y =>
  LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (Functor.LaxBraided.braided (F := T) X Y)) (x ⊗ₜ y)

section iso

variable {T T' : C ⥤ ModuleCat.{w} R} [T.Monoidal] [T'.Monoidal]
  [∀ X, Module.Finite R (T.obj X)] [∀ X, Module.Projective R (T.obj X)]
  [∀ X, Module.Finite R (T'.obj X)] [∀ X, Module.Projective R (T'.obj X)]

/-- The component of an isomorphism over `R` itself. -/
noncomputable def IsoOver.comp (c : IsoOver (ofFunctor T) (ofFunctor T') R) (X : C) :
    (ofFunctor T').obj X →ₗ[R] (ofFunctor T).obj X :=
  (TensorProduct.rid R _).toLinearMap ∘ₗ c.θ X

theorem IsoOver.comp_bijective (c : IsoOver (ofFunctor T) (ofFunctor T') R) (X : C) :
    Function.Bijective (c.comp X) := by
  have h : c.comp X = (TensorProduct.rid R _).toLinearMap ∘ₗ sharp (c.θ X) ∘ₗ
      (TensorProduct.rid R _).symm.toLinearMap := LinearMap.ext fun x => by
    simp only [IsoOver.comp, LinearMap.comp_apply, LinearEquiv.coe_coe, TensorProduct.rid_symm_apply,
      sharp_tmul, LinearMap.mulRight_one, LinearMap.lTensor_id, LinearMap.id_apply]
  rw [h]
  exact (TensorProduct.rid R _).bijective.comp ((c.bij X).comp (TensorProduct.rid R _).symm.bijective)

theorem rid_rTensor {M N : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
    (f : M →ₗ[R] N) (t : M ⊗[R] R) :
    TensorProduct.rid R N (f.rTensor R t) = f (TensorProduct.rid R M t) := by
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul x r => simp

theorem rid_mulMap {M N : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
    (t : M ⊗[R] R) (s : N ⊗[R] R) :
    TensorProduct.rid R _ (FGComodule.mulMap M N R (t ⊗ₜ s)) =
      TensorProduct.rid R M t ⊗ₜ TensorProduct.rid R N s := by
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb]
  | tmul x r =>
    induction s with
    | zero => simp
    | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
    | tmul y r' =>
      simp only [FGComodule.mulMap_tmul, TensorProduct.rid_tmul, TensorProduct.smul_tmul_smul]

/-- An isomorphism over `R` itself is a natural isomorphism of functors. -/
noncomputable def IsoOver.natIso (c : IsoOver (ofFunctor T) (ofFunctor T') R) : T' ≅ T :=
  NatIso.ofComponents
    (fun X => (LinearEquiv.ofBijective (c.comp X) (c.comp_bijective X)).toModuleIso)
    fun {X Y} f => ModuleCat.hom_ext <| LinearMap.ext fun x => by
      change TensorProduct.rid R _ (c.θ Y ((ofFunctor T').map f x)) =
        (ofFunctor T).map f (TensorProduct.rid R _ (c.θ X x))
      rw [c.nat, rid_rTensor]

theorem IsoOver.natIso_isMonoidal (c : IsoOver (ofFunctor T) (ofFunctor T') R) :
    NatTrans.IsMonoidal c.natIso.hom where
  unit := ModuleCat.hom_ext <| LinearMap.ext_ring <| by
    change TensorProduct.rid R _ (c.θ (𝟙_ C) ((ofFunctor T').unit 1)) = (ofFunctor T).unit 1
    rw [c.unit, TensorProduct.rid_tmul, one_smul]
  tensor X Y := ModuleCat.hom_ext <| TensorProduct.ext' fun x y => by
    change TensorProduct.rid R _ (c.θ (X ⊗ Y) ((ofFunctor T').mu X Y (x ⊗ₜ y))) =
      (ofFunctor T).mu X Y (TensorProduct.rid R _ (c.θ X x) ⊗ₜ TensorProduct.rid R _ (c.θ Y y))
    rw [c.tens, rid_rTensor, rid_mulMap]; rfl

end iso

variable [Abelian C] [Linear R C] [RightRigidCategory C] [BraidedCategory C]
  (T T' : C ⥤ ModuleCat.{w} R) [T.Braided] [T'.Braided]
  [∀ X, Module.Finite R (T.obj X)] [∀ X, Module.Projective R (T.obj X)]
  [∀ X, Module.Finite R (T'.obj X)] [∀ X, Module.Projective R (T'.obj X)]
  [T.Additive] [T.Linear R] [PreservesFiniteLimits T] [PreservesFiniteColimits T] [T.Faithful]
  [T'.Additive] [T'.Linear R] [PreservesFiniteLimits T'] [PreservesFiniteColimits T']

/-- **Two fibre functors over a commutative ring** become isomorphic over a faithfully flat commutative
algebra. -/
theorem exists_faithfullyFlat_isoOver :
    ∃ (B : Type max u w) (_ : CommRing B) (_ : Algebra R B), Module.FaithfullyFlat R B ∧
      Nonempty (IsoOver (ofFunctor T') (ofFunctor T) B) :=
  isoOver_faithfullyFlat (ofFunctor_isExact T') (ofFunctor_isExact T)
    (fun _ _ h => T.map_injective (ModuleCat.hom_ext (LinearMap.ext h)))
    (ofFunctor_isSymm T') (ofFunctor_isSymm T)

/-- **Deligne's theorem on two fibre functors.** Over an algebraically closed field, any two fibre
functors on the same category are isomorphic as monoidal functors. -/
theorem nonempty_monoidalIso (hR : IsField R) (hr : HasRoots R) :
    ∃ α : T' ≅ T, NatTrans.IsMonoidal α.hom := by
  obtain ⟨c⟩ := nonempty_isoOver hR hr (ofFunctor_isExact T) (ofFunctor_isExact T')
    (fun _ _ h => T.map_injective (ModuleCat.hom_ext (LinearMap.ext h)))
    (ofFunctor_isSymm T) (ofFunctor_isSymm T')
  exact ⟨c.natIso, c.natIso_isMonoidal⟩

end MathlibExt.FibreIsom
