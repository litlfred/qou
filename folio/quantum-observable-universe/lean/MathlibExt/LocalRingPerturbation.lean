import Mathlib.RingTheory.FiniteType
import Mathlib.RingTheory.LocalRing.MaximalIdeal.Basic
import Mathlib.RingTheory.Nakayama

/-!
# A perturbation of the identity by the maximal ideal is invertible

Let `O` be a local ring with maximal ideal `m` and `M` a finitely generated `O`-module. If `φ` is
an endomorphism of `M` with `φ x ∈ m M` for all `x`, then `1 + φ` is invertible
(`IsLocalRing.isUnit_one_add_of_range_le`).

Surjectivity is Nakayama's lemma, and a surjective endomorphism of a finitely generated module is
injective.
-/

namespace IsLocalRing

variable {O M : Type*} [CommRing O] [IsLocalRing O] [AddCommGroup M] [Module O M]
  [Module.Finite O M]

/-- An endomorphism that is the identity modulo the maximal ideal is bijective. -/
theorem bijective_one_add_of_range_le {φ : Module.End O M}
    (h : ∀ x, φ x ∈ maximalIdeal O • (⊤ : Submodule O M)) :
    Function.Bijective (1 + φ : Module.End O M) := by
  have hs : Function.Surjective (1 + φ : Module.End O M) := by
    rw [← LinearMap.range_eq_top, ← top_le_iff]
    refine Submodule.le_of_le_smul_of_le_jacobson_bot (I := maximalIdeal O) Module.Finite.fg_top
      (jacobson_eq_maximalIdeal ⊥ bot_ne_top).ge fun x _ => ?_
    have hx : x = (1 + φ : Module.End O M) x + -φ x := by simp
    rw [hx]
    exact Submodule.add_mem_sup ⟨x, rfl⟩ (Submodule.neg_mem _ (h x))
  exact ⟨OrzechProperty.injective_of_surjective_endomorphism _ hs, hs⟩

/-- An endomorphism that is the identity modulo the maximal ideal is invertible. -/
theorem isUnit_one_add_of_range_le {φ : Module.End O M}
    (h : ∀ x, φ x ∈ maximalIdeal O • (⊤ : Submodule O M)) :
    IsUnit (1 + φ : Module.End O M) :=
  (Module.End.isUnit_iff _).2 (bijective_one_add_of_range_le h)

end IsLocalRing
