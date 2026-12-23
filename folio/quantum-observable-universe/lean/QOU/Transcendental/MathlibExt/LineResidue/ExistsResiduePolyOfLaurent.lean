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
import QOU.Transcendental.MathlibExt.LineResidue.BernoulliFactorCompAnalyticAt
import QOU.Transcendental.MathlibExt.LineResidue.Defs
import QOU.Transcendental.MathlibExt.LineResidue.ExistsResiduePoly
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartAdd
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartCongr
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartConstMul
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartOfAnalyticAt
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartSum
import QOU.Transcendental.MathlibExt.LineResidue.LocalFactorEq

/-!
# Residues along horizontal lines

Archimedean step: T3 `exists_residue_poly_of_laurent`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- **The residue of a function with a pole of order `N` against the local factor**: `e^{…}` aside it is
`A₀/(2k)` plus a polynomial in `k` of degree at most `N - 1`. -/
theorem exists_residue_poly_of_laurent (α β : ℂ) (A : ℂ[X]) {R : ℂ → ℂ} (hR : AnalyticAt ℂ R 0) :
    ∃ q : ℂ[X], q.natDegree ≤ A.natDegree - 1 ∧ (A.natDegree = 0 → q = 0) ∧ ∀ k : ℕ, 0 < k →
      ∃ B : ℂ[X], HasPolarPart (fun u => (A.eval u⁻¹ + u * R u) * localFactor α β k u) 0 B ∧
        B.coeff 1 = A.coeff 0 * (2 * (k : ℂ))⁻¹ + q.eval (k : ℂ) := by
  choose q hq hq2 using exists_residue_poly α β
  refine ⟨∑ i ∈ Finset.range A.natDegree, C (A.coeff (i + 1)) * q (i + 1), ?_, fun h => by simp [h], fun k hk => ?_⟩
  · refine natDegree_sum_le_of_forall_le _ _ fun i hi => (natDegree_C_mul_le _ _).trans ((hq _).trans ?_)
    have := Finset.mem_range.1 hi; omega
  choose B hB hB1 using fun i => hq2 i k hk
  have hk0 : (k : ℂ) ≠ 0 := by exact_mod_cast hk.ne'
  have h1 := HasPolarPart.sum (Finset.range (A.natDegree + 1)) fun i _ => (hB i).const_mul (A.coeff i)
  have h2 : HasPolarPart (fun u => (k : ℂ)⁻¹ * (R u * (bernoulliFactor α (k * u) * exp (β * k * u ^ 2)))) 0 0 :=
    HasPolarPart.of_analyticAt (analyticAt_const.mul (hR.mul ((bernoulliFactor_comp_analyticAt α k).mul (by fun_prop))))
  refine ⟨_, (h1.add h2).congr ?_, ?_⟩
  · filter_upwards [self_mem_nhdsWithin] with u hu
    have hu : u ≠ 0 := hu
    rw [add_mul, eval_eq_sum_range, Finset.sum_mul]
    congr 1
    · exact Finset.sum_congr rfl fun i _ => by ring
    · rw [localFactor_eq, mul_inv]; field_simp
  · simp only [add_zero, finset_sum_coeff, coeff_C_mul, hB1]
    rw [Finset.sum_range_succ', eval_finset_sum, add_comm]
    simp

end Complex.LineResidue
