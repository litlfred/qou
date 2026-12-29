import Mathlib.NumberTheory.NumberField.House
import Mathlib.NumberTheory.NumberField.Norm

/-!
# A nonzero algebraic integer is not small

Archimedean step: T1 one_le_norm_mul_house
-/

set_option autoImplicit false

namespace MathlibExt.GelfondSchneider

open NumberField Module Finset

/-- The norm of a nonzero algebraic integer is at least `1`. So one conjugate is at least the inverse of the product of bounds for the others. -/
theorem one_le_norm_mul_house {K : Type*} [Field K] [NumberField K] (σ : K →+* ℂ) {x : K} (hx : IsIntegral ℤ x) (h0 : x ≠ 0) {A : ℝ} (hA : house x ≤ A) :
    1 ≤ ‖σ x‖ * A ^ (finrank ℚ K - 1) := by
  let y : 𝓞 K := ⟨x, hx⟩
  have hy : y ≠ 0 := fun h => h0 (congrArg Subtype.val h)
  have h1 : (1 : ℝ) ≤ ‖algebraMap ℚ ℂ (Algebra.norm ℚ x)‖ := by
    have h2 : (Algebra.norm ℤ y : ℚ) = Algebra.norm ℚ x := Algebra.coe_norm_int y
    have h3 : (1 : ℤ) ≤ |Algebra.norm ℤ y| := Int.one_le_abs (Algebra.norm_ne_zero_iff.2 hy)
    rw [← h2, eq_ratCast, Rat.cast_intCast, Complex.norm_intCast]
    exact_mod_cast h3
  rw [Algebra.norm_eq_prod_embeddings ℚ ℂ x, norm_prod] at h1
  let τ : K →ₐ[ℚ] ℂ := σ.toRatAlgHom
  have hh : ∀ φ : K →ₐ[ℚ] ℂ, ‖φ x‖ ≤ A := fun φ => (norm_le_pi_norm (canonicalEmbedding K x) φ.toRingHom).trans hA
  obtain ⟨_d⟩ : Nonempty (DecidableEq (K →ₐ[ℚ] ℂ)) := by
    haveI : ∀ a b : K →ₐ[ℚ] ℂ, Nonempty (Decidable (a = b)) := fun a b => by
      by_cases h : a = b
      exacts [⟨isTrue h⟩, ⟨isFalse h⟩]
    unfold DecidableEq
    infer_instance
  rw [← mul_prod_erase univ _ (mem_univ τ)] at h1
  refine h1.trans (mul_le_mul_of_nonneg_left ?_ (norm_nonneg _))
  refine (prod_le_prod₀ (fun _ _ => norm_nonneg _) fun φ _ => hh φ).trans (le_of_eq ?_)
  rw [prod_const, card_erase_of_mem (mem_univ τ), card_univ, AlgHom.card]

end MathlibExt.GelfondSchneider
