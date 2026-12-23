/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import MathlibExt.BalancedPolarPart
import QOU.Transcendental.MathlibExt.LineResidue.NormInvSubInvLe
import QOU.Transcendental.MathlibExt.LineResidue.NormInvSubLe

/-!
# Residues along horizontal lines

Archimedean step: T3 `balancedPolar_bound`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- The balanced polar part is `O(1/(Re s)²)`. -/
theorem balancedPolar_bound (b a : ℂ) (A : ℂ[X]) : ∃ C X : ℝ, ∀ s : ℂ, X ≤ |s.re| → ‖balancedPolar A (s - a)⁻¹ (s - b)⁻¹‖ ≤ C / s.re ^ 2 := by
  obtain ⟨C, X, h⟩ := norm_inv_sub_inv_le (a := a) (b := b)
  refine ⟨‖A.coeff 1‖ * C + ∑ r ∈ Finset.range A.natDegree, ‖A.coeff (r + 2)‖ * 4, max X (2 * |a.re| + 2), fun s hs => ?_⟩
  have h1 := h s ((le_max_left _ _).trans hs)
  have h2 := (le_max_right _ _).trans hs
  rw [add_div, Finset.sum_div, balancedPolar]
  refine (norm_add_le _ _).trans (add_le_add ?_ ((norm_sum_le _ _).trans (Finset.sum_le_sum fun r _ => ?_)))
  · rw [norm_mul, mul_div_assoc]; gcongr
  · rw [norm_mul, mul_div_assoc]; gcongr
    have h3 := norm_inv_sub_le (a := a) (s := s) (by linarith)
    have h0 : 2 ≤ |s.re| := by linarith [abs_nonneg a.re]
    have h4 : 2 / |s.re| ≤ 1 := by rw [div_le_one (by linarith)]; exact h0
    rw [norm_pow, pow_add]
    calc _ ≤ 1 ^ r * (2 / |s.re|) ^ 2 := by gcongr; exact h3.trans h4
      _ = 4 / s.re ^ 2 := by rw [one_pow, one_mul, div_pow, sq_abs]; norm_num

end Complex.LineResidue
