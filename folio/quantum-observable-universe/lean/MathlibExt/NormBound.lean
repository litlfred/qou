import Mathlib.RingTheory.Norm.Transitivity
import Mathlib.NumberTheory.NumberField.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# An element of a number field with a small norm divisible by a large integer is zero

Let `K` be a number field of degree `d`, and `x ∈ K` with `|σ x| ≤ B` for every embedding
`σ : K → ℂ`. If the norm `N_{K/ℚ}(x)` is an integer multiple of an integer `N` with
`B^d < |N|`, then `x = 0` (`eq_zero_of_norm_lt`): the norm is the product of the `d`
conjugates, so `|N_{K/ℚ}(x)| ≤ B^d < |N|`, while a nonzero multiple of `N` has absolute value
at least `|N|`.

This is the last step of Jakubec's elementary proof of the Hasse–Davenport product relation
(Math. Slovaca 51 (2001)), applied to the difference of the two sides.
-/

namespace NormBound

open Finset

theorem eq_zero_of_norm_lt {K : Type*} [Field K] [NumberField K] {x : K} {B : ℝ}
    (hB : ∀ σ : K →+* ℂ, ‖σ x‖ ≤ B) {N c : ℤ} (hN : Algebra.norm ℚ x = (N * c : ℤ))
    (hlt : B ^ Module.finrank ℚ K < |(N : ℝ)|) : x = 0 := by
  by_contra hx
  have hn0 : Algebra.norm ℚ x ≠ 0 := (Algebra.norm_ne_zero_iff).2 hx
  have hc : c ≠ 0 := by
    rintro rfl
    exact hn0 (by rw [hN, mul_zero, Int.cast_zero])
  have hprod := Algebra.norm_eq_prod_embeddings ℚ ℂ x
  have hle : ‖(algebraMap ℚ ℂ (Algebra.norm ℚ x))‖ ≤ B ^ Module.finrank ℚ K := by
    rw [hprod, norm_prod, ← AlgHom.card ℚ K ℂ, ← Finset.card_univ, ← Finset.prod_const]
    exact Finset.prod_le_prod₀ (fun σ _ => norm_nonneg _) fun σ _ => hB σ.toRingHom
  rw [hN] at hle
  have h1 : (1 : ℝ) ≤ |(c : ℝ)| := by exact_mod_cast Int.one_le_abs hc
  have : ‖(algebraMap ℚ ℂ ((N * c : ℤ) : ℚ))‖ = |(N : ℝ)| * |(c : ℝ)| := by
    rw [map_intCast, Complex.norm_intCast, Int.cast_mul, abs_mul]
  rw [this] at hle
  nlinarith [abs_nonneg (N : ℝ)]

end NormBound
