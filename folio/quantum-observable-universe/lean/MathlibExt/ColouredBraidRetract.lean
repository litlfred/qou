/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.LinearAlgebra.Trace
import Mathlib.Tactic.CategoryTheory.Monoidal.Basic

/-!
# The trace of a coloured braid does not depend on how the colours are embedded

A braid whose strands carry colours `a : ι` acts on the tensor product of the objects `X a` of a braided category
(`CBraid.eval`). The action is natural in the family `X` (`eval_natural`). So if `W a` is a retract of `X a`, with inclusion
`f a` and retraction `g a`, then for every trace the closed braid evaluated on the `X a`, with the idempotent of the retract put
on each strand, equals the closed braid evaluated on the `W a` (`trace_retract`). The right side does not contain the
embedding (`trace_retract_independent`).

One embedding is used for each colour, hence for each component of the closed braid. If two strands of one component carry two
embeddings with orthogonal images, the trace can change: `flip_trace_same` and `flip_trace_orthogonal` give `1` and `0` over
every commutative ring.
-/

set_option autoImplicit false

namespace CategoryTheory.ColouredBraid

open CategoryTheory MonoidalCategory

universe v u

/-- Braid diagrams with coloured strands, from the colours at the bottom to the colours at the top. -/
inductive CBraid (ι : Type*) : List ι → List ι → Type _
  | id (l : List ι) : CBraid ι l l
  | pos (a b : ι) (l : List ι) : CBraid ι (a :: b :: l) (b :: a :: l)
  | neg (a b : ι) (l : List ι) : CBraid ι (a :: b :: l) (b :: a :: l)
  | cons (a : ι) {l m : List ι} (β : CBraid ι l m) : CBraid ι (a :: l) (a :: m)
  | comp {l m n : List ι} (β : CBraid ι l m) (γ : CBraid ι m n) : CBraid ι l n

variable {ι : Type*} {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- The tensor product of the objects that a list of colours names. -/
def tens (X : ι → C) : List ι → C
  | [] => 𝟙_ C
  | a :: l => X a ⊗ tens X l

/-- The tensor product of one morphism for each strand. -/
def tensMap {X Y : ι → C} (f : ∀ a, X a ⟶ Y a) : ∀ l : List ι, tens X l ⟶ tens Y l
  | [] => 𝟙 _
  | a :: l => f a ⊗ₘ tensMap f l

theorem tensMap_comp {X Y Z : ι → C} (f : ∀ a, X a ⟶ Y a) (g : ∀ a, Y a ⟶ Z a) :
    ∀ l : List ι, tensMap f l ≫ tensMap g l = tensMap (fun a => f a ≫ g a) l
  | [] => Category.id_comp _
  | a :: l => by
      change (f a ⊗ₘ tensMap f l) ≫ (g a ⊗ₘ tensMap g l) = _
      rw [tensorHom_comp_tensorHom, tensMap_comp f g l]
      rfl

theorem tensMap_id (X : ι → C) : ∀ l : List ι, tensMap (fun a => 𝟙 (X a)) l = 𝟙 _
  | [] => rfl
  | a :: l => by
      change 𝟙 (X a) ⊗ₘ tensMap (fun a => 𝟙 (X a)) l = _
      rw [tensMap_id X l, id_tensorHom_id]
      rfl

variable [BraidedCategory C]

/-- The action of a coloured braid on the tensor products of the objects. -/
def CBraid.eval (X : ι → C) : ∀ {l m : List ι}, CBraid ι l m → (tens X l ⟶ tens X m)
  | _, _, .id _ => 𝟙 _
  | _, _, .pos a b l => (α_ (X a) (X b) (tens X l)).inv ≫ (β_ (X a) (X b)).hom ▷ tens X l ≫ (α_ (X b) (X a) (tens X l)).hom
  | _, _, .neg a b l => (α_ (X a) (X b) (tens X l)).inv ≫ (β_ (X b) (X a)).inv ▷ tens X l ≫ (α_ (X b) (X a) (tens X l)).hom
  | _, _, .cons a β => X a ◁ β.eval X
  | _, _, .comp β γ => β.eval X ≫ γ.eval X

/-- **The action of a coloured braid is natural in the objects.** -/
theorem eval_natural {X Y : ι → C} (f : ∀ a, X a ⟶ Y a) :
    ∀ {l m : List ι} (β : CBraid ι l m), β.eval X ≫ tensMap f m = tensMap f l ≫ β.eval Y
  | _, _, .id _ => by simp [CBraid.eval]
  | _, _, .pos a b l => by
      change ((α_ _ _ _).inv ≫ (β_ (X a) (X b)).hom ▷ tens X l ≫ (α_ _ _ _).hom) ≫ (f b ⊗ₘ (f a ⊗ₘ tensMap f l)) =
        (f a ⊗ₘ (f b ⊗ₘ tensMap f l)) ≫ (α_ _ _ _).inv ≫ (β_ (Y a) (Y b)).hom ▷ tens Y l ≫ (α_ _ _ _).hom
      rw [Category.assoc, Category.assoc, ← associator_naturality, associator_inv_naturality_assoc,
        ← tensorHom_id, ← tensorHom_id, tensorHom_comp_tensorHom_assoc, tensorHom_comp_tensorHom_assoc,
        BraidedCategory.braiding_naturality, Category.id_comp, Category.comp_id]
  | _, _, .neg a b l => by
      have h : (β_ (X b) (X a)).inv ≫ (f b ⊗ₘ f a) = (f a ⊗ₘ f b) ≫ (β_ (Y b) (Y a)).inv := by
        rw [Iso.inv_comp_eq, ← Category.assoc, ← BraidedCategory.braiding_naturality, Category.assoc, Iso.hom_inv_id,
          Category.comp_id]
      change ((α_ _ _ _).inv ≫ (β_ (X b) (X a)).inv ▷ tens X l ≫ (α_ _ _ _).hom) ≫ (f b ⊗ₘ (f a ⊗ₘ tensMap f l)) =
        (f a ⊗ₘ (f b ⊗ₘ tensMap f l)) ≫ (α_ _ _ _).inv ≫ (β_ (Y b) (Y a)).inv ▷ tens Y l ≫ (α_ _ _ _).hom
      rw [Category.assoc, Category.assoc, ← associator_naturality, associator_inv_naturality_assoc,
        ← tensorHom_id, ← tensorHom_id, tensorHom_comp_tensorHom_assoc, tensorHom_comp_tensorHom_assoc,
        h, Category.id_comp, Category.comp_id]
  | _, _, .cons a β => by
      change X a ◁ β.eval X ≫ (f a ⊗ₘ tensMap f _) = (f a ⊗ₘ tensMap f _) ≫ Y a ◁ β.eval Y
      rw [← id_tensorHom, ← id_tensorHom, tensorHom_comp_tensorHom, tensorHom_comp_tensorHom, eval_natural f β,
        Category.id_comp, Category.comp_id]
  | _, _, .comp β γ => by
      change (β.eval X ≫ γ.eval X) ≫ _ = _ ≫ β.eval Y ≫ γ.eval Y
      rw [Category.assoc, eval_natural f γ, ← Category.assoc, eval_natural f β, Category.assoc]

section Trace

variable {S : Type*} (tr : ∀ X : C, (X ⟶ X) → S) (htr : ∀ {X Y : C} (f : X ⟶ Y) (g : Y ⟶ X), tr X (f ≫ g) = tr Y (g ≫ f))

include htr

/-- **Sliding the colours round a closed braid.** For morphisms `f a : W a ⟶ X a` and `g a : X a ⟶ W a` the closed braid on the
`X a` with `f a ∘ g a` on each strand has the same trace as the closed braid on the `W a` with `g a ∘ f a` on each strand. -/
theorem trace_slide {W X : ι → C} (f : ∀ a, W a ⟶ X a) (g : ∀ a, X a ⟶ W a) {l : List ι} (β : CBraid ι l l) :
    tr _ (tensMap (fun a => g a ≫ f a) l ≫ β.eval X) = tr _ (tensMap (fun a => f a ≫ g a) l ≫ β.eval W) := by
  rw [← tensMap_comp g f, Category.assoc, ← eval_natural f β, ← Category.assoc, htr, ← Category.assoc, tensMap_comp]

/-- **The trace of a closed braid on retracts.** -/
theorem trace_retract {W X : ι → C} (f : ∀ a, W a ⟶ X a) (g : ∀ a, X a ⟶ W a) (h : ∀ a, f a ≫ g a = 𝟙 _) {l : List ι}
    (β : CBraid ι l l) : tr _ (tensMap (fun a => g a ≫ f a) l ≫ β.eval X) = tr _ (β.eval W) := by
  rw [trace_slide tr htr f g β, funext h, tensMap_id, Category.id_comp]

/-- **Independence of the embedding.** Two embeddings of the colours, even into different objects, give the same trace. -/
theorem trace_retract_independent {W X X' : ι → C} (f : ∀ a, W a ⟶ X a) (g : ∀ a, X a ⟶ W a) (h : ∀ a, f a ≫ g a = 𝟙 _)
    (f' : ∀ a, W a ⟶ X' a) (g' : ∀ a, X' a ⟶ W a) (h' : ∀ a, f' a ≫ g' a = 𝟙 _) {l : List ι} (β : CBraid ι l l) :
    tr _ (tensMap (fun a => g a ≫ f a) l ≫ β.eval X) = tr _ (tensMap (fun a => g' a ≫ f' a) l ≫ β.eval X') := by
  rw [trace_retract tr htr f g h, trace_retract tr htr f' g' h']

/-- **Two embeddings at one crossing.** Two strands that cross once and close to one component carry two embeddings `f₁`, `f₂`
of the same object `W`. The trace is that of the crossing of `W` with itself, multiplied by the mixed composites `g₁ ∘ f₂` and
`g₂ ∘ f₁`. For one embedding both composites are the identity. -/
theorem trace_crossing_mixed {W X : C} (f₁ f₂ : W ⟶ X) (g₁ g₂ : X ⟶ W) :
    tr _ (((g₁ ≫ f₁) ⊗ₘ (g₂ ≫ f₂)) ≫ (β_ X X).hom) = tr _ (((f₂ ≫ g₁) ⊗ₘ (f₁ ≫ g₂)) ≫ (β_ W W).hom) := by
  rw [← tensorHom_comp_tensorHom, Category.assoc, BraidedCategory.braiding_naturality, ← Category.assoc, htr,
    ← Category.assoc, tensorHom_comp_tensorHom]

omit htr in
/-- An embedding that differs from `f` by an endomorphism `z` of `X` commuting with the idempotent of `f` has its image in the
image of `f`: it is `f` up to an endomorphism of `W`. -/
theorem factors_of_commute {D : Type*} [Category D] {W X : D} (f : W ⟶ X) (g : X ⟶ W) (h : f ≫ g = 𝟙 W) (z : X ⟶ X)
    (hz : (g ≫ f) ≫ z = z ≫ g ≫ f) : f ≫ z = (f ≫ z ≫ g) ≫ f := by
  have : f ≫ z = f ≫ (g ≫ f) ≫ z := by simp [reassoc_of% h]
  rw [this, hz]; simp

end Trace

/-! ### Two orthogonal embeddings in linear algebra -/

section Flip

open scoped TensorProduct

variable (R : Type*) [CommRing R]

/-- The flip on the image of two embeddings of `R` in `R × R`. -/
theorem flip_trace_slide (f₁ f₂ : R →ₗ[R] R × R) (g₁ g₂ : R × R →ₗ[R] R) :
    LinearMap.trace R _ ((TensorProduct.comm R (R × R) (R × R)).toLinearMap ∘ₗ TensorProduct.map (f₁ ∘ₗ g₁) (f₂ ∘ₗ g₂)) =
      LinearMap.trace R _ ((TensorProduct.comm R R R).toLinearMap ∘ₗ TensorProduct.map (g₁ ∘ₗ f₂) (g₂ ∘ₗ f₁)) := by
  have h : (TensorProduct.comm R (R × R) (R × R)).toLinearMap ∘ₗ TensorProduct.map (f₁ ∘ₗ g₁) (f₂ ∘ₗ g₂) =
      TensorProduct.map f₂ f₁ ∘ₗ (TensorProduct.comm R R R).toLinearMap ∘ₗ TensorProduct.map g₁ g₂ :=
    TensorProduct.ext' fun x y => by simp
  rw [h, LinearMap.trace_comp_comm', LinearMap.comp_assoc, ← TensorProduct.map_comp]

/-- The flip of `R ⊗ R` is the identity, so its trace is `1`. -/
theorem trace_flip_one : LinearMap.trace R _ (TensorProduct.comm R R R).toLinearMap = 1 := by
  have h : (TensorProduct.comm R R R).toLinearMap = LinearMap.id :=
    TensorProduct.ext' fun x y => by
      have e : ∀ a b : R, a ⊗ₜ[R] b = (a * b) • ((1 : R) ⊗ₜ[R] (1 : R)) := fun a b => by
        rw [mul_smul, ← TensorProduct.tmul_smul, TensorProduct.smul_tmul', smul_eq_mul, smul_eq_mul, mul_one, mul_one]
      simp only [LinearEquiv.coe_coe, TensorProduct.comm_tmul, LinearMap.id_apply]
      rw [e y x, e x y, mul_comm]
  rw [h, ← LinearMap.lTensor_id, LinearMap.lTensor, LinearMap.trace_tensorProduct']
  have h1 : LinearMap.trace R R LinearMap.id = 1 := by
    nontriviality R
    rw [← Module.End.one_eq_id, LinearMap.trace_one, Module.finrank_self, Nat.cast_one]
  rw [h1, mul_one]

/-- One embedding on both strands of a crossing: the trace is `1`. -/
theorem flip_trace_same : LinearMap.trace R _ ((TensorProduct.comm R (R × R) (R × R)).toLinearMap ∘ₗ
    TensorProduct.map (LinearMap.inl R R R ∘ₗ LinearMap.fst R R R) (LinearMap.inl R R R ∘ₗ LinearMap.fst R R R)) = 1 := by
  rw [flip_trace_slide, LinearMap.fst_comp_inl, TensorProduct.map_id, LinearMap.comp_id, trace_flip_one]

/-- Two embeddings with orthogonal images on the strands of a crossing: the trace is `0`. -/
theorem flip_trace_orthogonal : LinearMap.trace R _ ((TensorProduct.comm R (R × R) (R × R)).toLinearMap ∘ₗ
    TensorProduct.map (LinearMap.inl R R R ∘ₗ LinearMap.fst R R R) (LinearMap.inr R R R ∘ₗ LinearMap.snd R R R)) = 0 := by
  rw [flip_trace_slide, LinearMap.fst_comp_inr, TensorProduct.map_zero_left, LinearMap.comp_zero, map_zero]

end Flip

end CategoryTheory.ColouredBraid
