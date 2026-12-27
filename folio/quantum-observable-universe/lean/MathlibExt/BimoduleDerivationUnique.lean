/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.RingTheory.Adjoin.Basic
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.RingTheory.TensorProduct.Maps

/-!
# A connection on a product of two algebras is fixed by its restrictions to the factors

Let `C` be an algebra (not necessarily commutative) over a commutative ring `R`, and `M` a
`C`-bimodule. A *bimodule derivation* is an `R`-linear map `δ : C → M` with the two-sided Leibniz rule
`δ (x y) = x • δ y + δ x • y`.

* `IsBimoduleDerivation.map_one`: `δ 1 = 0` (the unit is flat).
* `IsBimoduleDerivation.eq_of_adjoin_eq_top`: two bimodule derivations that agree on a set generating
  `C` as an `R`-algebra are equal.
* `IsBimoduleDerivation.eq_of_tensorProduct`: on `A ⊗[R] B` two bimodule derivations that agree on
  `a ⊗ 1` and `1 ⊗ b` are equal.

The second is the uniqueness half of the two-body question: a connection on a product of two copies of
the aether, with values in any bimodule of one-forms, is determined by what it does on each factor,
because the two factors generate the product (`a ⊗ b = (a ⊗ 1)(1 ⊗ b)`). The argument uses only that
the factors generate, so it applies to any product structure with this property.

Scope. These are statements about two-sided (bimodule) derivations, that is, about first-order
differential calculi on a tensor product. They are not statements about the paper's kinetic operator:
the two-sided Leibniz rule forces a twist on the algebra itself to vanish, the twist lives on a module
with the one-sided rule, and the operator on a particle is the main term of the frame coaction of its
strands, whose interaction part on two groups of strands is nonzero.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace MathlibExt

open MulOpposite
open scoped TensorProduct

variable {R C M : Type*} [CommRing R] [Ring C] [Algebra R C] [AddCommGroup M] [Module R M]
  [Module C M] [Module Cᵐᵒᵖ M]

/-- The two-sided Leibniz rule `δ (x y) = x • δ y + δ x • y`, the right action written through
`Cᵐᵒᵖ`. -/
def IsBimoduleDerivation (δ : C →ₗ[R] M) : Prop :=
  ∀ x y : C, δ (x * y) = x • δ y + op y • δ x

namespace IsBimoduleDerivation

theorem map_one {δ : C →ₗ[R] M} (hδ : IsBimoduleDerivation δ) : δ 1 = 0 := by
  have h := hδ 1 1
  rw [one_mul, one_smul, op_one, one_smul] at h
  exact left_eq_add.mp h

theorem eq_of_adjoin_eq_top {δ₁ δ₂ : C →ₗ[R] M} (h₁ : IsBimoduleDerivation δ₁)
    (h₂ : IsBimoduleDerivation δ₂) (s : Set C) (hs : Algebra.adjoin R s = ⊤)
    (h : Set.EqOn δ₁ δ₂ s) : δ₁ = δ₂ := by
  let S : Subalgebra R C :=
    { carrier := {x | δ₁ x = δ₂ x}
      mul_mem' := fun {x y} hx hy => by
        simp only [Set.mem_setOf_eq] at *
        rw [h₁ x y, h₂ x y, hx, hy]
      add_mem' := fun {x y} hx hy => by
        simp only [Set.mem_setOf_eq] at *
        rw [map_add, map_add, hx, hy]
      algebraMap_mem' := fun r => by
        simp only [Set.mem_setOf_eq]
        rw [Algebra.algebraMap_eq_smul_one, map_smul, map_smul, h₁.map_one, h₂.map_one] }
  have hle : Algebra.adjoin R s ≤ S := Algebra.adjoin_le fun x hx => h hx
  rw [hs] at hle
  exact LinearMap.ext fun x => hle (Algebra.mem_top (x := x))

end IsBimoduleDerivation

section TensorProduct

open Algebra.TensorProduct in
/-- On `A ⊗[R] B`, a bimodule derivation is fixed by its values on `a ⊗ 1` and `1 ⊗ b`. -/
theorem IsBimoduleDerivation.eq_of_tensorProduct {A B N : Type*} [Ring A] [Algebra R A] [Ring B]
    [Algebra R B] [AddCommGroup N] [Module R N] [Module (A ⊗[R] B) N]
    [Module (A ⊗[R] B)ᵐᵒᵖ N]
    {δ₁ δ₂ : A ⊗[R] B →ₗ[R] N} (h₁ : IsBimoduleDerivation δ₁) (h₂ : IsBimoduleDerivation δ₂)
    (hA : ∀ a : A, δ₁ (a ⊗ₜ 1) = δ₂ (a ⊗ₜ 1)) (hB : ∀ b : B, δ₁ (1 ⊗ₜ b) = δ₂ (1 ⊗ₜ b)) :
    δ₁ = δ₂ := by
  refine h₁.eq_of_adjoin_eq_top h₂ (Set.range (fun a : A => a ⊗ₜ[R] (1 : B)) ∪
    Set.range (fun b : B => (1 : A) ⊗ₜ[R] b)) ?_ ?_
  · rw [eq_top_iff, ← adjoin_tmul_eq_top, Algebra.adjoin_le_iff]
    rintro _ ⟨a, b, rfl⟩
    have : a ⊗ₜ[R] b = (a ⊗ₜ[R] (1 : B)) * ((1 : A) ⊗ₜ[R] b) := by
      rw [tmul_mul_tmul, mul_one, one_mul]
    rw [this]
    exact Subalgebra.mul_mem _ (Algebra.subset_adjoin (Or.inl ⟨a, rfl⟩))
      (Algebra.subset_adjoin (Or.inr ⟨b, rfl⟩))
  · rintro _ (⟨a, rfl⟩ | ⟨b, rfl⟩)
    · exact hA a
    · exact hB b

end TensorProduct

end MathlibExt
