import MathlibExt.LinearTensorCategory
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.LinearAlgebra.TensorProduct.Basis

/-!
# The fibre functor of the tensor product of two linear categories

Let `F` and `G` be monoidal linear functors from `C` and `D` to the modules over a commutative ring `R`. The functor
`fibre F G` on `LinTensor R C D` sends a pair of objects to the tensor product of the two modules, and `pure f g` to the tensor
product of the two maps. It is monoidal and linear. It is faithful if `G` is faithful and the values of `F` on a basis of the
morphisms stay independent for coefficients in every module (`Independent`, `fibre_faithful`).
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory TensorProduct

namespace MathlibExt

universe w v₁ v₂ u₁ u₂

namespace LinTensor

variable {R : Type w} [CommRing R] {C : Type u₁} [Category.{v₁} C] [Preadditive C] [Linear R C] {D : Type u₂} [Category.{v₂} D]
  [Preadditive D] [Linear R D] (F : C ⥤ ModuleCat.{w} R) (G : D ⥤ ModuleCat.{w} R)

section Functor

variable [F.Additive] [F.Linear R] [G.Additive] [G.Linear R]

/-- The tensor product of the values of the two functors. -/
noncomputable def fibMap (X Y : LinTensor R C D) :
    (X ⟶ Y) →ₗ[R] (F.obj X.fst ⊗ G.obj X.snd ⟶ F.obj Y.fst ⊗ G.obj Y.snd) :=
  TensorProduct.lift ((tensorBilin R _ _ _ _).compl₁₂ (F.mapLinearMap R) (G.mapLinearMap R))

theorem fibMap_pure {X Y : LinTensor R C D} (f : X.fst ⟶ Y.fst) (g : X.snd ⟶ Y.snd) :
    fibMap F G X Y (pure f g) = F.map f ⊗ₘ G.map g := rfl

/-- The functor to the modules. -/
noncomputable def fibre : LinTensor R C D ⥤ ModuleCat.{w} R where
  obj X := F.obj X.fst ⊗ G.obj X.snd
  map {X Y} f := fibMap F G X Y f
  map_id X := by rw [id_eq, fibMap_pure, F.map_id, G.map_id, id_tensorHom_id]
  map_comp {X Y Z} f g := by
    induction f using hom_induction with
    | h0 => rw [Limits.zero_comp, map_zero, map_zero, Limits.zero_comp]
    | ha _ _ h h' => rw [Preadditive.add_comp, map_add, map_add, h, h', Preadditive.add_comp]
    | h a b =>
      induction g using hom_induction with
      | h0 => rw [Limits.comp_zero, map_zero, map_zero, Limits.comp_zero]
      | ha _ _ h h' => rw [Preadditive.comp_add, map_add, map_add, h, h', Preadditive.comp_add]
      | h c d => rw [pure_comp, fibMap_pure, fibMap_pure, fibMap_pure, F.map_comp, G.map_comp, tensorHom_comp_tensorHom]

theorem fibre_map_pure {X Y : LinTensor R C D} (f : X.fst ⟶ Y.fst) (g : X.snd ⟶ Y.snd) :
    (fibre F G).map (pure f g : X ⟶ Y) = (F.prod G ⋙ tensor _).map ((f, g) : (X.fst, X.snd) ⟶ (Y.fst, Y.snd)) := rfl

instance : (fibre F G).Additive where map_add := map_add (fibMap F G _ _) _ _

instance : (fibre F G).Linear R where map_smul f r := map_smul (fibMap F G _ _) r f

end Functor

section Monoidal

variable [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] [MonoidalCategory D] [MonoidalPreadditive D]
  [MonoidalLinear R D] [F.Additive] [F.Linear R] [G.Additive] [G.Linear R] [F.Monoidal] [G.Monoidal]

/-- The monoidal structure is that of the functor `(X, Y) ↦ F X ⊗ G Y` on the product category. -/
noncomputable def fibreCore : (fibre F G).CoreMonoidal where
  εIso := Functor.Monoidal.εIso (F.prod G ⋙ tensor _)
  μIso X Y := Functor.Monoidal.μIso (F.prod G ⋙ tensor _) (X.fst, X.snd) (Y.fst, Y.snd)
  μIso_hom_natural_left {X Y} f Z := by
    induction f using hom_induction with
    | h0 => rw [Functor.map_zero, MonoidalPreadditive.zero_whiskerRight, MonoidalPreadditive.zero_whiskerRight, Functor.map_zero,
        Limits.zero_comp, Limits.comp_zero]
    | ha _ _ h h' => rw [Functor.map_add, MonoidalPreadditive.add_whiskerRight, MonoidalPreadditive.add_whiskerRight,
        Functor.map_add, Preadditive.add_comp, Preadditive.comp_add, h, h']
    | h a b =>
      rw [pure_whiskerRight]
      exact Functor.LaxMonoidal.μ_natural_left (F.prod G ⋙ tensor _) ((a, b) : (X.fst, X.snd) ⟶ (Y.fst, Y.snd)) (Z.fst, Z.snd)
  μIso_hom_natural_right {X Y} Z f := by
    induction f using hom_induction with
    | h0 => rw [Functor.map_zero, MonoidalPreadditive.whiskerLeft_zero, MonoidalPreadditive.whiskerLeft_zero, Functor.map_zero,
        Limits.zero_comp, Limits.comp_zero]
    | ha _ _ h h' => rw [Functor.map_add, MonoidalPreadditive.whiskerLeft_add, MonoidalPreadditive.whiskerLeft_add,
        Functor.map_add, Preadditive.add_comp, Preadditive.comp_add, h, h']
    | h a b =>
      rw [whiskerLeft_pure]
      exact Functor.LaxMonoidal.μ_natural_right (F.prod G ⋙ tensor _) (Z.fst, Z.snd) ((a, b) : (X.fst, X.snd) ⟶ (Y.fst, Y.snd))
  associativity X Y Z :=
    Functor.LaxMonoidal.associativity (F.prod G ⋙ tensor _) (X.fst, X.snd) (Y.fst, Y.snd) (Z.fst, Z.snd)
  left_unitality X := Functor.LaxMonoidal.left_unitality (F.prod G ⋙ tensor _) (X.fst, X.snd)
  right_unitality X := Functor.LaxMonoidal.right_unitality (F.prod G ⋙ tensor _) (X.fst, X.snd)

noncomputable instance : (fibre F G).Monoidal := (fibreCore F G).toMonoidal

end Monoidal

section Faithful

/-- The values of `F` on a basis of the morphisms are independent, for coefficients in every module. -/
def Independent : Prop := ∀ X Y : C, ∃ (ι : Type) (_ : Fintype ι) (B : Module.Basis ι R (X ⟶ Y)), ∀ (N : Type w) [AddCommGroup N]
  [Module R N] (n : ι → N), (∀ (x : F.obj X) (l : F.obj Y →ₗ[R] R), ∑ i, l ((F.map (B i)).hom x) • n i = 0) → n = 0

variable [F.Additive] [F.Linear R] [G.Additive] [G.Linear R]

theorem exists_sum_pure {X Y : LinTensor R C D} {ι : Type} [Fintype ι] (B : Module.Basis ι R (X.fst ⟶ Y.fst)) (t : X ⟶ Y) :
    ∃ g : ι → (X.snd ⟶ Y.snd), t = ∑ i, pure (B i) (g i) := by
  induction t using hom_induction with
  | h0 => exact ⟨0, by simp [pure_zero_right]⟩
  | ha f f' h h' =>
    obtain ⟨g, rfl⟩ := h
    obtain ⟨g', rfl⟩ := h'
    exact ⟨g + g', by simp only [Pi.add_apply, pure_add_right, Finset.sum_add_distrib]⟩
  | h a b =>
    refine ⟨fun i => B.repr a i • b, ?_⟩
    conv_lhs => rw [← B.sum_repr a]
    simp only [pure_smul_right, ← pure_smul_left]
    exact TensorProduct.sum_tmul _ _ _

/-- **The functor is faithful.** -/
theorem fibre_faithful (hF : Independent F) [G.Faithful] : (fibre F G).Faithful where
  map_injective {X Y} f f' h := by
    refine sub_eq_zero.1 ?_
    have h0 : (fibre F G).map (f - f') = 0 := by rw [Functor.map_sub, h, sub_self]
    generalize f - f' = t at h0
    obtain ⟨ι, _, B, hB⟩ := hF X.fst Y.fst
    obtain ⟨g, rfl⟩ := exists_sum_pure B t
    have key := hB (G.obj X.snd →ₗ[R] G.obj Y.snd) (fun i => (G.map (g i)).hom) fun x l => by
      refine LinearMap.ext fun y => ?_
      have e : (fibre F G).map (∑ i, pure (B i) (g i)) =
          (∑ i, F.map (B i) ⊗ₘ G.map (g i) :
            F.obj X.fst ⊗ G.obj X.snd ⟶ F.obj Y.fst ⊗ G.obj Y.snd) := by
        rw [Functor.map_sum]
        exact Finset.sum_congr rfl fun i _ => fibre_map_pure F G (B i) (g i)
      have e' : (∑ i, F.map (B i) ⊗ₘ G.map (g i) :
            F.obj X.fst ⊗ G.obj X.snd ⟶ F.obj Y.fst ⊗ G.obj Y.snd).hom =
          ∑ i, (F.map (B i) ⊗ₘ G.map (g i)).hom := ModuleCat.hom_sum _ _
      have h0' : (∑ i, F.map (B i) ⊗ₘ G.map (g i) :
          F.obj X.fst ⊗ G.obj X.snd ⟶ F.obj Y.fst ⊗ G.obj Y.snd) = 0 := e.symm.trans h0
      have h1 := congrArg (fun φ : F.obj X.fst ⊗ G.obj X.snd ⟶ F.obj Y.fst ⊗ G.obj Y.snd =>
        TensorProduct.lid R _ (l.rTensor _ (φ.hom (x ⊗ₜ[R] y)))) h0'
      rw [e'] at h1
      simpa using h1
    refine Finset.sum_eq_zero fun i _ => ?_
    have : g i = 0 := G.map_injective (by rw [G.map_zero]; exact ModuleCat.hom_ext (congrFun key i))
    rw [this, pure_zero_right]

end Faithful

end LinTensor

end MathlibExt
