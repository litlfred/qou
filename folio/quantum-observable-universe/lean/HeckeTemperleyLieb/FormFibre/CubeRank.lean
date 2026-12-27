/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.LinearAlgebra.TensorProduct.Finiteness
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.RingTheory.Flat.Basic
import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.LinearAlgebra.Dual.Lemmas

/-!
# The rank of an idempotent that factors through two copies of a module

Let `W` and `P` be modules over a field, `S : K² ⊗ W → P` and `R : P → K² ⊗ W`, with `R ∘ S = g ⊗ 1` for an endomorphism `g` of `K²`. If
`S ∘ R` is idempotent, its rank is the rank of an idempotent of `K²` times the dimension of `W` (`finrank_range_comp`). So it is a
multiple of `dim W`.
-/

set_option autoImplicit false

namespace MathlibExt.FactorIdempotent

open Module TensorProduct

variable {K W P U : Type*} [CommRing K] [AddCommGroup W] [Module K W] [AddCommGroup P] [Module K P] [AddCommGroup U] [Module K U]

/-- The range of `S R` is the range of `(R S)²`. -/
noncomputable def rangeEquiv (S : U →ₗ[K] P) (R : P →ₗ[K] U) (h : (S ∘ₗ R) ∘ₗ (S ∘ₗ R) = S ∘ₗ R) :
    LinearMap.range (S ∘ₗ R) ≃ₗ[K] LinearMap.range ((R ∘ₗ S) ∘ₗ (R ∘ₗ S)) := by
  have hx : ∀ x, S (R (S (R x))) = S (R x) := fun x => LinearMap.congr_fun h x
  refine LinearEquiv.ofLinear
    ((R ∘ₗ (LinearMap.range (S ∘ₗ R)).subtype).codRestrict _ ?_) ((S ∘ₗ (LinearMap.range _).subtype).codRestrict _ ?_) ?_ ?_
  · rintro ⟨_, x, rfl⟩
    exact ⟨R x, congrArg R (hx x)⟩
  · rintro ⟨_, x, rfl⟩
    exact ⟨S (R (S x)), rfl⟩
  · refine LinearMap.ext ?_
    rintro ⟨_, x, rfl⟩
    exact Subtype.ext (congrArg R (hx (S x)))
  · refine LinearMap.ext ?_
    rintro ⟨_, x, rfl⟩
    exact Subtype.ext (hx x)

/-- **The rank is a multiple of `dim W`.** -/
theorem finrank_range_comp (hK : IsField K) [Module.Finite K W] (S : (Fin 2 → K) ⊗[K] W →ₗ[K] P)
    (R : P →ₗ[K] (Fin 2 → K) ⊗[K] W) (g : (Fin 2 → K) →ₗ[K] Fin 2 → K) (hg : R ∘ₗ S = g.rTensor W)
    (h : (S ∘ₗ R) ∘ₗ (S ∘ₗ R) = S ∘ₗ R) : ∃ b ≤ 2, finrank K (LinearMap.range (S ∘ₗ R)) = b * finrank K W := by
  letI := hK.toField
  refine ⟨finrank K (LinearMap.range (g ∘ₗ g)), (Submodule.finrank_le _).trans (by simp), ?_⟩
  rw [(rangeEquiv S R h).finrank_eq, hg, ← LinearMap.rTensor_comp]
  have h1 : (g ∘ₗ g).rTensor W = (LinearMap.range (g ∘ₗ g)).subtype.rTensor W ∘ₗ (g ∘ₗ g).rangeRestrict.rTensor W := by
    rw [← LinearMap.rTensor_comp, LinearMap.subtype_comp_codRestrict]
  have h2 : Function.Surjective ((g ∘ₗ g).rangeRestrict.rTensor W) :=
    LinearMap.rTensor_surjective W (LinearMap.surjective_rangeRestrict _)
  have h3 : Function.Injective ((LinearMap.range (g ∘ₗ g)).subtype.rTensor W) :=
    Module.Flat.rTensor_preserves_injective_linearMap _ (Submodule.injective_subtype _)
  rw [h1, LinearMap.range_comp_of_range_eq_top _ (LinearMap.range_eq_top.2 h2), LinearMap.finrank_range_of_inj h3,
    finrank_tensorProduct]

end MathlibExt.FactorIdempotent
