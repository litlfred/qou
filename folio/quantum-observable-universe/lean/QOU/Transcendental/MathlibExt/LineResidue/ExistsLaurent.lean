/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.LineResidue.ExistsTaylor

/-!
# Residues along horizontal lines

Archimedean step: T3 `exists_laurent`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- `φ(u) u⁻ᴺ` for `φ` analytic: a polynomial in `u⁻¹` of degree at most `N`, plus `u` times an analytic function -/
theorem exists_laurent {φ : ℂ → ℂ} (h : AnalyticAt ℂ φ 0) (N : ℕ) : ∃ (A : ℂ[X]) (R : ℂ → ℂ), A.natDegree ≤ N ∧
    AnalyticAt ℂ R 0 ∧ ∀ u, u ≠ 0 → φ u * u⁻¹ ^ N = A.eval u⁻¹ + u * R u := by
  obtain ⟨c, R, hR, -, e⟩ := exists_taylor (N + 1) φ h
  refine ⟨∑ j ∈ Finset.range (N + 1), C (c j) * X ^ (N - j), R, ?_, hR, fun u hu => ?_⟩
  · exact natDegree_sum_le_of_forall_le _ _ fun j _ => (natDegree_C_mul_X_pow_le _ _).trans (by omega)
  · have h1 : u * u⁻¹ = 1 := mul_inv_cancel₀ hu
    have h2 : u ^ N * u⁻¹ ^ N = 1 := by rw [← mul_pow, h1, one_pow]
    rw [e u, add_mul, Finset.sum_mul, eval_finset_sum]
    congr 1
    · refine Finset.sum_congr rfl fun j hj => ?_
      obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.1 (Finset.mem_range.1 hj))
      have h3 : u ^ j * u⁻¹ ^ j = 1 := by rw [← mul_pow, h1, one_pow]
      simp only [eval_mul, eval_C, eval_pow, eval_X, Nat.add_sub_cancel_left, pow_add]
      linear_combination c j * u⁻¹ ^ d * h3
    · rw [pow_succ]; linear_combination u * R u * h2

end Complex.LineResidue
