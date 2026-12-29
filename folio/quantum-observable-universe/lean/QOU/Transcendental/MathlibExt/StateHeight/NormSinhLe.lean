import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-!
# A bound for the hyperbolic sine that vanishes at 0

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 norm_sinh_le
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

/-- `|sinh v| ≤ |v| e^{|Re v|}`. -/
theorem norm_sinh_le (v : ℂ) : ‖sinh v‖ ≤ ‖v‖ * Real.exp |v.re| := by
  have d : ∀ t ∈ Icc (0 : ℝ) 1, HasDerivWithinAt (fun t : ℝ => sinh (t * v)) (cosh (t * v) * v) (Icc 0 1) t :=
    fun t _ => by
      have h : HasDerivAt (fun w : ℂ => sinh (w * v)) (cosh (t * v) * (1 * v)) t :=
        HasDerivAt.csinh ((hasDerivAt_id (t : ℂ)).mul_const v)
      rw [one_mul] at h
      exact h.comp_ofReal.hasDerivWithinAt
  have b : ∀ t ∈ Ico (0 : ℝ) 1, ‖cosh (t * v) * v‖ ≤ ‖v‖ * Real.exp |v.re| := fun t ht => by
    rw [norm_mul, mul_comm]
    refine mul_le_mul_of_nonneg_left ?_ (norm_nonneg _)
    rw [cosh, norm_div, norm_ofNat, div_le_iff₀ two_pos]
    refine (norm_add_le _ _).trans ?_
    have h0 : |t * v.re| ≤ |v.re| := by
      rw [abs_mul, abs_of_nonneg ht.1]; exact mul_le_of_le_one_left (abs_nonneg _) ht.2.le
    rw [norm_exp, norm_exp, neg_re, re_ofReal_mul]
    have h1 := Real.exp_le_exp.2 ((le_abs_self (t * v.re)).trans h0)
    have h2 := Real.exp_le_exp.2 ((neg_le_abs (t * v.re)).trans h0)
    linarith
  have := norm_image_sub_le_of_norm_deriv_le_segment_01' d b
  simpa using this

end Complex.StateHeight
