/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import HeckeTemperleyLieb.HeckeBraidedMonoidalCategory
import MathlibExt.ColouredBraidRetract

/-!
# Traces on the Hecke algebras and the embedding of a constituent

A constituent `a` of a hadron occupies `n a` strands, and an embedding of it is an idempotent of `H_{n a}(q)`. Two embeddings of
the same constituent give equivalent idempotents `v * u` and `u * v`. Then every linear trace on the Hecke algebras, so every
Markov trace, takes the same value on the coloured closed braid with either idempotent on its strands
(`hecke_trace_slide`). The ring `R` is any commutative ring and `q` any unit.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.ColouredHeckeTrace

open CategoryTheory MonoidalCategory CategoryTheory.ColouredBraid
open _root_.HeckeTemperleyLieb.HeckeBraidedMonoidalCategory

universe u

variable {R : Type u} [CommRing R] {q : Rˣ} {ι : Type*}

/-- A family of linear traces on the Hecke algebras, read on the endomorphisms of the Hecke category. -/
def catTrace (t : ∀ n, StrandHecke R q n →ₗ[R] R) (X : HeckeCat R q) (f : X ⟶ X) : R := t X.strands (HeckeHom.toEnd f)

theorem catTrace_comm (t : ∀ n, StrandHecke R q n →ₗ[R] R) (ht : ∀ n x y, t n (x * y) = t n (y * x)) {X Y : HeckeCat R q}
    (f : X ⟶ Y) (g : Y ⟶ X) : catTrace t X (f ≫ g) = catTrace t Y (g ≫ f) := by
  by_cases h : X.strands = Y.strands
  · obtain rfl : X = Y := HeckeCat.ext h
    simp only [catTrace, toEnd_comp, ht]
  · have hf : f = 0 := (HeckeHom.subsingleton_of_ne h).elim _ _
    have hz : ∀ Z : HeckeCat R q, catTrace t Z 0 = 0 := fun Z => map_zero (t Z.strands)
    rw [hf, Limits.zero_comp, Limits.comp_zero, hz, hz]

/-- The element of the Hecke algebra given by a coloured braid whose strands of colour `a` are cables of `n a` strands, with
the element `x a` of `H_{n a}(q)` on each of them. -/
def cabled (n : ι → ℕ) (x : ∀ a, StrandHecke R q (n a)) {l : List ι} (β : CBraid ι l l) :
    StrandHecke R q (tens (fun a => (⟨n a⟩ : HeckeCat R q)) l).strands :=
  HeckeHom.toEnd (tensMap (X := fun a => (⟨n a⟩ : HeckeCat R q)) (Y := fun a => ⟨n a⟩)
    (fun a => HeckeHom.ofEnd (x a)) l ≫ β.eval fun a => (⟨n a⟩ : HeckeCat R q))

/-- **Every trace on the Hecke algebras is independent of the embedding of the constituents.** -/
theorem hecke_trace_slide (t : ∀ n, StrandHecke R q n →ₗ[R] R) (ht : ∀ n x y, t n (x * y) = t n (y * x)) (n : ι → ℕ)
    (u v : ∀ a, StrandHecke R q (n a)) {l : List ι} (β : CBraid ι l l) :
    t _ (cabled n (fun a => v a * u a) β) = t _ (cabled n (fun a => u a * v a) β) := by
  have h := trace_slide (C := HeckeCat R q) (catTrace t) (catTrace_comm t ht) (W := fun a => ⟨n a⟩) (X := fun a => ⟨n a⟩)
    (fun a => HeckeHom.ofEnd (u a)) (fun a => HeckeHom.ofEnd (v a)) β
  have e : ∀ x y : ∀ a, StrandHecke R q (n a), (fun a => (HeckeHom.ofEnd (X := ⟨n a⟩) (x a) ≫ HeckeHom.ofEnd (y a) :
      (⟨n a⟩ : HeckeCat R q) ⟶ ⟨n a⟩)) = fun a => HeckeHom.ofEnd (x a * y a) := fun x y => funext fun a =>
    (HeckeHom.ofEnd_toEnd _).symm.trans (congrArg HeckeHom.ofEnd (toEnd_comp R q _ _))
  rw [e, e] at h
  exact h

/-- **When the trace of a closed braid is independent of the embedding of its constituents.**

1. In a braided category let `f a : W a ⟶ X a` have the left inverse `g a`, one pair for each colour. For every trace the closed
   coloured braid on the `X a`, with the idempotents `f a ∘ g a` on its strands, has the trace of the closed braid on the `W a`.
2. For linear traces on the Hecke algebras over a commutative ring, equivalent idempotents on the strands give equal traces.
3. With two embeddings on the two strands of one crossing, the mixed composites `g₁ ∘ f₂` and `g₂ ∘ f₁` remain.
4. In `R² ⊗ R²` with the flip the two coordinate embeddings of `R` give `1` when one is used twice and `0` when both are used.
5. An embedding `z ∘ f` with `z` commuting with the idempotent `f ∘ g` factors through `f`. -/
theorem embedding_independence :
    (∀ {C : Type u} [Category.{u} C] [MonoidalCategory C] [BraidedCategory C] {S : Type u} (tr : ∀ X : C, (X ⟶ X) → S),
      (∀ {X Y : C} (f : X ⟶ Y) (g : Y ⟶ X), tr X (f ≫ g) = tr Y (g ≫ f)) →
      (∀ {κ : Type} {W X : κ → C} (f : ∀ a, W a ⟶ X a) (g : ∀ a, X a ⟶ W a), (∀ a, f a ≫ g a = 𝟙 _) →
        ∀ {l : List κ} (β : CBraid κ l l), tr _ (tensMap (fun a => g a ≫ f a) l ≫ β.eval X) = tr _ (β.eval W)) ∧
      (∀ {W X : C} (f₁ f₂ : W ⟶ X) (g₁ g₂ : X ⟶ W),
        tr _ (((g₁ ≫ f₁) ⊗ₘ (g₂ ≫ f₂)) ≫ (β_ X X).hom) = tr _ (((f₂ ≫ g₁) ⊗ₘ (f₁ ≫ g₂)) ≫ (β_ W W).hom))) ∧
    (∀ (t : ∀ n, StrandHecke R q n →ₗ[R] R), (∀ n x y, t n (x * y) = t n (y * x)) → ∀ {κ : Type} (n : κ → ℕ)
      (u v : ∀ a, StrandHecke R q (n a)) {l : List κ} (β : CBraid κ l l),
      t _ (cabled n (fun a => v a * u a) β) = t _ (cabled n (fun a => u a * v a) β)) ∧
    (LinearMap.trace R _ ((TensorProduct.comm R (R × R) (R × R)).toLinearMap ∘ₗ TensorProduct.map
        (LinearMap.inl R R R ∘ₗ LinearMap.fst R R R) (LinearMap.inl R R R ∘ₗ LinearMap.fst R R R)) = 1 ∧
      LinearMap.trace R _ ((TensorProduct.comm R (R × R) (R × R)).toLinearMap ∘ₗ TensorProduct.map
        (LinearMap.inl R R R ∘ₗ LinearMap.fst R R R) (LinearMap.inr R R R ∘ₗ LinearMap.snd R R R)) = 0) ∧
    (∀ {D : Type u} [Category.{u} D] {W X : D} (f : W ⟶ X) (g : X ⟶ W), f ≫ g = 𝟙 W → ∀ z : X ⟶ X,
      (g ≫ f) ≫ z = z ≫ g ≫ f → f ≫ z = (f ≫ z ≫ g) ≫ f) :=
  ⟨fun tr htr => ⟨fun f g h _ β => trace_retract tr htr f g h β, trace_crossing_mixed tr htr⟩,
    fun t ht _ n u v _ β => hecke_trace_slide t ht n u v β,
    ⟨flip_trace_same R, flip_trace_orthogonal R⟩, fun f g h z hz => factors_of_commute f g h z hz⟩

end QOU.HeckeTemperleyLieb.ColouredHeckeTrace
