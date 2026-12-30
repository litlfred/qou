import Mathlib.Algebra.DirectSum.Module
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.CategoryTheory.Preadditive.Biproducts
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.LinearAlgebra.TensorProduct.Basic

/-!
# Hochschild homology of a linear category in degree zero

For an `R`-linear category `C` the Hochschild complex has `⨁_X End X` in degree zero and `⨁_{X,Y} Hom(X,Y) ⊗ Hom(Y,X)` in degree one, with
boundary `f ⊗ g ↦ fg - gf`. `CatHH0 R C` is the quotient by the image of this boundary. `lift` is its universal property, and
`cls_id_biprod`, `cls_conj` say that `X ↦ [id_X]` is additive and depends on the isomorphism class only.
-/

namespace MathlibExt.HochschildCategoryZero

open CategoryTheory TensorProduct DirectSum

universe v u r
variable (R : Type r) [CommRing R] (C : Type u) [Category.{v} C] [Preadditive C] [Linear R C] [DecidableEq C]

/-- Degree zero of the complex: the direct sum of the endomorphism modules. -/
abbrev Chain0 := ⨁ X : C, (X ⟶ X)

/-- Degree one of the complex. -/
abbrev Chain1 := ⨁ p : C × C, ((p.1 ⟶ p.2) ⊗[R] (p.2 ⟶ p.1))

/-- `f ⊗ g ↦ fg - gf`, for `f : X ⟶ Y` and `g : Y ⟶ X`. -/
noncomputable def commMap (X Y : C) : ((X ⟶ Y) ⊗[R] (Y ⟶ X)) →ₗ[R] Chain0 C :=
  (lof R C (fun X => (X ⟶ X)) X).comp (TensorProduct.lift (Linear.comp X Y X)) -
    (lof R C (fun X => (X ⟶ X)) Y).comp (TensorProduct.lift (Linear.comp Y X Y).flip)

/-- The boundary from degree one to degree zero. -/
noncomputable def boundary : Chain1 R C →ₗ[R] Chain0 C :=
  toModule R (C × C) (Chain0 C) fun p => commMap R C p.1 p.2

/-- **Hochschild homology of the category in degree zero.** -/
abbrev CatHH0 := Chain0 C ⧸ LinearMap.range (boundary R C)

variable {C}

/-- The class of an endomorphism. -/
noncomputable def cls (X : C) : (X ⟶ X) →ₗ[R] CatHH0 R C := (LinearMap.range (boundary R C)).mkQ.comp (lof R C (fun X => (X ⟶ X)) X)

theorem commMap_tmul {X Y : C} (f : X ⟶ Y) (g : Y ⟶ X) :
    commMap R C X Y (f ⊗ₜ g) = lof R C (fun X => (X ⟶ X)) X (f ≫ g) - lof R C (fun X => (X ⟶ X)) Y (g ≫ f) := rfl

/-- The boundaries are the span of the elements `fg - gf`. -/
theorem range_boundary : LinearMap.range (boundary R C) =
    Submodule.span R {z | ∃ (X Y : C) (f : X ⟶ Y) (g : Y ⟶ X),
      lof R C (fun X => (X ⟶ X)) X (f ≫ g) - lof R C (fun X => (X ⟶ X)) Y (g ≫ f) = z} := by
  apply le_antisymm
  · rintro _ ⟨z, rfl⟩
    induction z using DirectSum.induction_on with
    | zero => rw [map_zero]; exact Submodule.zero_mem _
    | add x y hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
    | of p t =>
      rw [← lof_eq_of R, boundary, toModule_lof]
      induction t using TensorProduct.induction_on with
      | zero => rw [map_zero]; exact Submodule.zero_mem _
      | add x y hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
      | tmul f g => exact Submodule.subset_span ⟨p.1, p.2, f, g, rfl⟩
  · rw [Submodule.span_le]
    rintro _ ⟨X, Y, f, g, rfl⟩
    exact ⟨lof R (C × C) (fun p => ((p.1 ⟶ p.2) ⊗[R] (p.2 ⟶ p.1))) (X, Y) (f ⊗ₜ g), by rw [boundary, toModule_lof]; rfl⟩

/-- `[fg] = [gf]`. -/
theorem cls_comm {X Y : C} (f : X ⟶ Y) (g : Y ⟶ X) : cls R X (f ≫ g) = cls R Y (g ≫ f) := by
  rw [← sub_eq_zero]
  change (LinearMap.range (boundary R C)).mkQ _ - (LinearMap.range (boundary R C)).mkQ _ = 0
  rw [← map_sub, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero, range_boundary]
  exact Submodule.subset_span ⟨X, Y, f, g, rfl⟩

/-- **Universal property**: a family of linear maps with `τ(fg) = τ(gf)` factors through `CatHH0`, in one way. -/
theorem lift {M : Type*} [AddCommGroup M] [Module R M] (τ : ∀ X : C, (X ⟶ X) →ₗ[R] M)
    (h : ∀ (X Y : C) (f : X ⟶ Y) (g : Y ⟶ X), τ X (f ≫ g) = τ Y (g ≫ f)) : ∃! t : CatHH0 R C →ₗ[R] M, ∀ X f, t (cls R X f) = τ X f := by
  have hT : ∀ (X : C) (f : X ⟶ X), toModule R C M τ (lof R C (fun X => (X ⟶ X)) X f) = τ X f := fun X f => by rw [toModule_lof]
  refine ⟨Submodule.liftQ _ (toModule R C M τ) ?_, fun X f => ?_, fun t ht => ?_⟩
  · rw [range_boundary, Submodule.span_le]
    rintro _ ⟨X, Y, f, g, rfl⟩
    rw [SetLike.mem_coe, LinearMap.mem_ker, map_sub, toModule_lof, toModule_lof, h, sub_self]
  · exact (Submodule.liftQ_apply _ _ _).trans (hT X f)
  · refine Submodule.linearMap_qext _ (DirectSum.linearMap_ext R fun X => LinearMap.ext fun f => ?_)
    exact (ht X f).trans (hT X f).symm

/-- `[id_X]` depends on the isomorphism class of `X` only. -/
theorem cls_id_iso {X Y : C} (e : X ≅ Y) : cls R X (𝟙 X) = cls R Y (𝟙 Y) := by
  rw [← e.hom_inv_id, cls_comm, e.inv_hom_id]

/-- `[id_{X ⊕ Y}] = [id_X] + [id_Y]`. -/
theorem cls_id_biprod (X Y : C) [Limits.HasBinaryBiproduct X Y] :
    cls R (X ⊞ Y) (𝟙 (X ⊞ Y)) = cls R X (𝟙 X) + cls R Y (𝟙 Y) := by
  rw [← Limits.biprod.total, map_add, cls_comm, cls_comm R Limits.biprod.snd, Limits.biprod.inl_fst, Limits.biprod.inr_snd]

/-- For a category with one object `X`, `CatHH0` is `End X` modulo its commutators. -/
theorem one_object [Unique C] (X : C) : ∃ e : CatHH0 R C ≃ₗ[R] (X ⟶ X) ⧸ Submodule.span R {z : X ⟶ X | ∃ f g : X ⟶ X, f ≫ g - g ≫ f = z},
    ∀ f : X ⟶ X, e (cls R X f) = Submodule.Quotient.mk f := by
  have hC : ∀ Y : C, Y = X := fun Y => (Unique.eq_default Y).trans (Unique.eq_default X).symm
  let S := Submodule.span R {z : X ⟶ X | ∃ f g : X ⟶ X, f ≫ g - g ≫ f = z}
  let τ : ∀ Y : C, (Y ⟶ Y) →ₗ[R] (X ⟶ X) ⧸ S := fun Y => hC Y ▸ S.mkQ
  have hX : τ X = S.mkQ := rfl
  obtain ⟨t, ht, -⟩ := lift R τ (fun Y Z f g => by
    obtain rfl := hC Y
    obtain rfl := hC Z
    rw [hX, ← sub_eq_zero, ← map_sub, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
    exact Submodule.subset_span ⟨f, g, rfl⟩)
  let s : ((X ⟶ X) ⧸ S) →ₗ[R] CatHH0 R C := S.liftQ (cls R X) (by
    rw [Submodule.span_le]
    rintro _ ⟨f, g, rfl⟩
    rw [SetLike.mem_coe, LinearMap.mem_ker, map_sub, cls_comm, sub_self])
  refine ⟨LinearEquiv.ofLinear t s ?_ ?_, fun f => (ht X f).trans (by rw [hX]; rfl)⟩
  · refine Submodule.linearMap_qext _ (LinearMap.ext fun f => ?_)
    exact (ht X f).trans (by rw [hX]; rfl)
  · refine Submodule.linearMap_qext _ (DirectSum.linearMap_ext R fun Y => ?_)
    obtain rfl := hC Y
    refine LinearMap.ext fun f => ?_
    change s (t (cls R Y f)) = cls R Y f
    rw [ht, hX]
    rfl

end MathlibExt.HochschildCategoryZero
