/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import QOU.Transcendental.MathlibExt.LevyContinuity.TrigPolyApprox

/-!
# The integral of a trigonometric polynomial

It is the combination of the exponential integrals at its frequencies.

Archimedean step: T3 `integral_eval`
-/

set_option autoImplicit false

open Filter Topology Set MeasureTheory

namespace TrigPoly

variable {ι : Type*} [Fintype ι]

/-- **The integral of a trigonometric polynomial.** -/
theorem integral_eval (ρ : Measure (ι → ℝ)) [IsProbabilityMeasure ρ] (r : ℝ)
    (c : (ι → ℤ) →₀ ℂ) :
    ∫ x, eval r c x ∂ρ =
      ∑ n ∈ c.support, c n * ∫ x, Complex.exp ((∑ i, r * n i * x i : ℝ) * Complex.I) ∂ρ := by
  simp only [eval, Finsupp.sum]
  rw [integral_finset_sum]
  · exact Finset.sum_congr rfl fun n _ => integral_const_mul _ _
  · intro n _
    refine Integrable.const_mul ?_ _
    refine (integrable_const (1 : ℝ)).mono'
      (Continuous.aestronglyMeasurable (by fun_prop)) (Eventually.of_forall fun x => ?_)
    rw [Complex.norm_exp_ofReal_mul_I]

end TrigPoly
