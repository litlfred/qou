import Mathlib.Analysis.Calculus.MeanValue
import QOU.Transcendental.Core.HeckeTowerHeat.Solution

/-!
# The heat equation on the blocks of a Hecke algebra: the solution is unique

Bean `qou-zljf`. On each block `exp (t μ i) • (e i * u t)` has derivative zero, so it is constant.

Archimedean step: T1 heat_unique
-/

set_option autoImplicit false

namespace QOU.Core.HeckeTowerRates

open Finset Real

variable {B ι : Type*} [NormedRing B] [NormedAlgebra ℝ B] [Fintype ι] [DecidableEq ι]

/-- **The solution is unique.** -/
theorem heat_unique (μ : ι → ℝ) (e : ι → B) (ho : ∀ i j, e i * e j = if i = j then e i else 0)
    (h1 : ∑ i, e i = 1) (u : ℝ → B) (hu : ∀ t, HasDerivAt u (-(blockOp μ e * u t)) t) (t : ℝ) :
    u t = heat μ e (u 0) t := by
  have key : ∀ i, exp (t * μ i) • (e i * u t) = e i * u 0 := by
    intro i
    have d : ∀ s, HasDerivAt (fun s : ℝ => exp (s * μ i) • (e i * u s)) 0 s := by
      intro s
      have a := (((hasDerivAt_id s).mul_const (μ i)).exp).smul ((hu s).const_mul (e i))
      refine a.congr_deriv (Eq.symm ?_)
      rw [mul_neg, ← mul_assoc, idem_mul_blockOp μ e ho, smul_mul_assoc, smul_neg, smul_smul]
      simp
    have c := is_const_of_deriv_eq_zero (fun s => (d s).differentiableAt) (fun s => (d s).deriv) t 0
    simpa using c
  calc u t = ∑ i, e i * u t := by rw [← sum_mul, h1, one_mul]
    _ = heat μ e (u 0) t := by
        refine sum_congr rfl fun i _ => ?_
        rw [← key i, smul_smul, ← exp_add, neg_add_cancel, exp_zero, one_smul]

#print axioms heat_unique
end QOU.Core.HeckeTowerRates
