import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import Mathlib.CategoryTheory.Monoidal.Functor
import Mathlib.CategoryTheory.Preadditive.Basic
import Mathlib.LinearAlgebra.Basis.Basic

/-!
# Fibre functors to `R`-modules: the loop scalar in rank zero and one

For a monoidal functor `F : C ⥤ ModuleCat R` and a pairing `(η, ε)` on `V` with the left snake
identity:

* `snake_transport`: the snake identity is carried to `F(V)`;
* `loop_eq_one_of_rank_one`, `loopScalarOf_eq_one_of_rank_one`: if `F(V)` is free of rank one,
  the loop scalar `F(ε ∘ η) ∈ R` is `1`;
* `false_of_subsingleton_fibre`: if `F` is faithful and `V ⊗ V` maps onto an object isomorphic
  to `𝟙`, then `F(V)` is not zero (over a nontrivial ring).

Used by `QOU.Core.FibreRankLoopScalar`. Any commutative ring; no field.
-/

set_option autoImplicit false

namespace MathlibExt.FibreLoopScalar

open CategoryTheory MonoidalCategory Module

universe u v w

section Generic

variable {R : Type w} [CommRing R]

/-- In a free module of rank one every element of `M ⊗ M` is a multiple of `b₀ ⊗ b₀`. -/
theorem exists_eq_smul_tmul_of_rank_one {M : Type*} [AddCommGroup M] [Module R M]
    (b : Basis (Fin 1) R M) (t : TensorProduct R M M) :
    ∃ c : R, t = c • (TensorProduct.tmul R (b 0) (b 0)) := by
  have hm : ∀ m : M, m = b.repr m 0 • b 0 := fun m => by
    conv_lhs => rw [← b.sum_repr m]
    simp
  induction t using TensorProduct.induction_on with
  | zero => exact ⟨0, by simp⟩
  | tmul m m' =>
    refine ⟨b.repr m 0 * b.repr m' 0, ?_⟩
    rw [hm m, hm m', TensorProduct.smul_tmul_smul]
    simp
  | add s t hs ht =>
    obtain ⟨c, rfl⟩ := hs
    obtain ⟨c', rfl⟩ := ht
    exact ⟨c + c', by rw [add_smul]⟩

/-- **In rank one the snake identity forces the loop to be `1`.** -/
theorem loop_eq_one_of_rank_one {M : ModuleCat.{w} R} (b : Basis (Fin 1) R M)
    (η' : 𝟙_ (ModuleCat.{w} R) ⟶ tensorObj M M) (ε' : tensorObj M M ⟶ 𝟙_ (ModuleCat.{w} R))
    (h : (λ_ M).inv ≫ η' ▷ M ≫ (α_ M M M).hom ≫ M ◁ ε' ≫ (ρ_ M).hom = 𝟙 M) :
    ε'.hom (η'.hom (1 : R)) = 1 := by
  obtain ⟨e, he⟩ := exists_eq_smul_tmul_of_rank_one b (η'.hom (1 : R))
  have hx := congrArg (fun φ : M ⟶ M => φ.hom (b 0)) h
  simp only [ModuleCat.hom_comp, LinearMap.comp_apply,
    ModuleCat.MonoidalCategory.leftUnitor_inv_apply,
    ModuleCat.MonoidalCategory.whiskerRight_apply, he, ← TensorProduct.smul_tmul', map_smul,
    ModuleCat.MonoidalCategory.associator_hom_apply, ModuleCat.hom_id, LinearMap.id_apply] at hx
  have hw : (M ◁ ε').hom (TensorProduct.tmul R (b 0) (TensorProduct.tmul R (b 0) (b 0))) =
      TensorProduct.tmul R (b 0) (ε'.hom (TensorProduct.tmul R (b 0) (b 0)) : R) :=
    ModuleCat.MonoidalCategory.whiskerLeft_apply M ε' (b 0) _
  have hρ : (ρ_ M).hom.hom (TensorProduct.tmul R (b 0)
      (ε'.hom (TensorProduct.tmul R (b 0) (b 0)) : R)) =
      (ε'.hom (TensorProduct.tmul R (b 0) (b 0)) : R) • b 0 :=
    ModuleCat.MonoidalCategory.rightUnitor_hom_apply (b 0) _
  rw [hw, hρ] at hx
  have hr := congrArg (fun m => b.repr m 0) hx
  simp only [map_smul, Basis.repr_self, Finsupp.smul_apply, Finsupp.single_eq_same,
    smul_eq_mul, mul_one] at hr
  rw [he, map_smul, smul_eq_mul]
  exact hr

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] (F : C ⥤ ModuleCat.{w} R) [F.Monoidal]

/-- A monoidal functor carries a snake identity to the transported snake identity. -/
theorem snake_transport {V : C} (η : 𝟙_ C ⟶ V ⊗ V) (ε : V ⊗ V ⟶ 𝟙_ C)
    (h : (λ_ V).inv ≫ η ▷ V ≫ (α_ V V V).hom ≫ V ◁ ε ≫ (ρ_ V).hom = 𝟙 V) :
    (λ_ (F.obj V)).inv ≫
      (Functor.LaxMonoidal.ε F ≫ F.map η ≫ Functor.OplaxMonoidal.δ F V V) ▷ F.obj V ≫
      (α_ _ _ _).hom ≫ F.obj V ◁ (Functor.LaxMonoidal.μ F V V ≫ F.map ε ≫
        Functor.OplaxMonoidal.η F) ≫ (ρ_ (F.obj V)).hom = 𝟙 (F.obj V) := by
  have := congrArg F.map h
  simp only [Functor.map_comp, Functor.Monoidal.map_whiskerLeft,
    Functor.Monoidal.map_whiskerRight, Functor.Monoidal.map_leftUnitor_inv,
    Functor.Monoidal.map_rightUnitor, Functor.Monoidal.map_associator] at this
  rw [CategoryTheory.Functor.map_id] at this
  rw [← this]
  simp only [MonoidalCategory.comp_whiskerRight, MonoidalCategory.whiskerLeft_comp,
    Category.assoc, Functor.Monoidal.μ_δ_assoc]

/-- The loop scalar `τ(ev ∘ coev) ∈ R`, read through `τ(𝟙) ≅ R`. -/
noncomputable def loopScalarOf {V : C} (η : 𝟙_ C ⟶ V ⊗ V) (ε : V ⊗ V ⟶ 𝟙_ C) : R :=
  (Functor.LaxMonoidal.ε F ≫ F.map (η ≫ ε) ≫ Functor.OplaxMonoidal.η F).hom (1 : R)

/-- **A rank-one fibre has loop scalar `1`.** -/
theorem loopScalarOf_eq_one_of_rank_one {V : C} (η : 𝟙_ C ⟶ V ⊗ V) (ε : V ⊗ V ⟶ 𝟙_ C)
    (h : (λ_ V).inv ≫ η ▷ V ≫ (α_ V V V).hom ≫ V ◁ ε ≫ (ρ_ V).hom = 𝟙 V)
    (b : Basis (Fin 1) R (F.obj V)) : loopScalarOf F η ε = 1 := by
  have h1 := loop_eq_one_of_rank_one b _ _ (snake_transport F η ε h)
  have hc : Functor.LaxMonoidal.ε F ≫ F.map (η ≫ ε) ≫ Functor.OplaxMonoidal.η F =
      (Functor.LaxMonoidal.ε F ≫ F.map η ≫ Functor.OplaxMonoidal.δ F V V) ≫
        (Functor.LaxMonoidal.μ F V V ≫ F.map ε ≫ Functor.OplaxMonoidal.η F) := by
    simp only [Functor.map_comp, Category.assoc, Functor.Monoidal.δ_μ_assoc]
  rw [← h1, loopScalarOf, hc]
  rfl

/-- **A zero fibre contradicts the volume form.** If `τ(V) = 0`, faithfulness kills every
morphism out of `V ⊗ V`; the epimorphism `π : V ⊗ V ↠ Λ²V` then kills `Λ²V ≅ 𝟙`, so `τ(𝟙) = 0`,
which is impossible since `τ(𝟙) ≅ R`. -/
theorem false_of_subsingleton_fibre [Nontrivial R] [Preadditive C] [F.Faithful]
    [F.PreservesZeroMorphisms] {V Λ : C} (π : V ⊗ V ⟶ Λ) [Epi π] (e : Λ ≅ 𝟙_ C)
    (hV : Subsingleton (F.obj V)) : False := by
  have hT : ∀ t : TensorProduct R (F.obj V) (F.obj V), t = 0 := fun t => by
    induction t using TensorProduct.induction_on with
    | zero => rfl
    | tmul m n => rw [Subsingleton.elim m 0, TensorProduct.zero_tmul]
    | add s t hs ht => rw [hs, ht, add_zero]
  have hπ : π = 0 := by
    apply F.map_injective
    ext x
    have hx : x = (Functor.LaxMonoidal.μ F V V).hom ((Functor.OplaxMonoidal.δ F V V).hom x) := by
      rw [← ModuleCat.comp_apply, Functor.Monoidal.δ_μ]; rfl
    rw [hx, hT ((Functor.OplaxMonoidal.δ F V V).hom x), map_zero, map_zero, F.map_zero]
    rfl
  have hΛ : 𝟙 Λ = 0 := by
    rw [← cancel_epi π, hπ, Limits.zero_comp, Limits.zero_comp]
  have h1 : 𝟙 (𝟙_ C) = 0 := by
    rw [← e.inv_hom_id, ← Category.id_comp e.hom, hΛ, Limits.zero_comp, Limits.comp_zero]
  have hF : 𝟙 (F.obj (𝟙_ C)) = 0 := by rw [← F.map_id, h1, F.map_zero]
  have h10 : (1 : R) = 0 := by
    have := congrArg (fun φ : F.obj (𝟙_ C) ⟶ F.obj (𝟙_ C) =>
      (Functor.OplaxMonoidal.η F).hom (φ.hom ((Functor.LaxMonoidal.ε F).hom (1 : R)))) hF
    simp only [ModuleCat.hom_id, LinearMap.id_apply, ModuleCat.hom_zero, LinearMap.zero_apply,
      map_zero] at this
    rw [← this, ← ModuleCat.comp_apply, Functor.Monoidal.ε_η]
    rfl
  exact one_ne_zero h10

end Generic

end MathlibExt.FibreLoopScalar
