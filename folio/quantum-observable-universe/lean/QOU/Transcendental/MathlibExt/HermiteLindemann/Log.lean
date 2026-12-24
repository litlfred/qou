/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import QOU.Transcendental.MathlibExt.HermiteLindemann

/-!
# Rational combinations of logarithms of rationals

A non-zero rational combination `∑ bᵢ log αᵢ` of logarithms of positive rationals is transcendental,
also after a rational number is added. This is Baker's theorem for rational coefficients; it follows
from the Hermite–Lindemann theorem, because for a common denominator `D` of the `bᵢ` the exponential of
`D ∑ bᵢ log αᵢ` is the rational number `∏ αᵢ ^ (D bᵢ)`.

Archimedean step: T3 `transcendental_rat_add_sum_log`

-- Ref: [lindemann1882]
-/

set_option autoImplicit false

namespace Real

open Finset

/-- **Baker's theorem for rational coefficients.** -/
theorem transcendental_rat_add_sum_log {ι : Type*} (b₀ : ℚ) (s : Finset ι) (b α : ι → ℚ)
    (hα : ∀ i ∈ s, 0 < α i) (h0 : ∑ i ∈ s, (b i : ℝ) * Real.log (α i) ≠ 0) :
    Transcendental ℚ ((b₀ : ℝ) + ∑ i ∈ s, (b i : ℝ) * Real.log (α i)) := by
  intro halg
  set L := ∑ i ∈ s, (b i : ℝ) * Real.log (α i)
  set D : ℕ := ∏ i ∈ s, (b i).den
  have hD : (D : ℝ) ≠ 0 := by
    exact_mod_cast prod_ne_zero_iff.mpr fun i _ => (b i).den_nz
  have hL : IsAlgebraic ℚ L := by
    have := halg.sub (isAlgebraic_algebraMap (A := ℝ) b₀)
    simpa using this
  have hz : ∀ i ∈ s, ∃ z : ℤ, (z : ℝ) = D * b i := by
    intro i hi
    obtain ⟨c, hc⟩ := dvd_prod_of_mem (fun i => (b i).den) hi
    refine ⟨c * (b i).num, ?_⟩
    have h₁ : ((b i).den : ℝ) * b i = (b i).num := by exact_mod_cast Rat.den_mul_eq_num (b i)
    have h₂ : (D : ℝ) = (b i).den * c := by exact_mod_cast hc
    rw [h₂]
    push_cast
    linear_combination -(c : ℝ) * h₁
  choose! z hz using hz
  have hexp : Real.exp (D * L) = ((∏ i ∈ s, α i ^ z i : ℚ) : ℝ) := by
    rw [mul_sum, Real.exp_sum, Rat.cast_prod]
    refine prod_congr rfl fun i hi => ?_
    have hpos : (0 : ℝ) < α i := by exact_mod_cast hα i hi
    rw [← mul_assoc, ← hz i hi, mul_comm, Real.exp_mul, Real.exp_log hpos, Real.rpow_intCast]
    push_cast
    rfl
  have hDL : IsAlgebraic ℚ (D * L) := by
    simpa using (isAlgebraic_algebraMap (A := ℝ) (D : ℚ)).mul hL
  have hC : IsAlgebraic ℚ ((D * L : ℝ) : ℂ) := hDL.algebraMap (A := ℂ)
  refine Complex.transcendental_exp hC (by exact_mod_cast mul_ne_zero hD h0) ?_
  rw [← Complex.ofReal_exp, hexp]
  simpa using isAlgebraic_algebraMap (A := ℂ) (∏ i ∈ s, α i ^ z i : ℚ)

end Real
