import QOU.Transcendental.MassTheory.FigureEightTraceEvaluation.TendstoLi2qC
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import Mathlib.Analysis.Complex.Trigonometric

/-!
# The imaginary part on the unit circle tends to the Clausen function

Archimedean step: T2 tendsto_im_Li2qC
-/

namespace QOU.Transcendental.MassTheory.FigureEightTraceEvaluation

open Filter Topology SymQIntReciprocalBound _root_.ClausenFunctionMathlibFiller

/-- On the unit circle the imaginary part of the limit is the Clausen function. -/
theorem tendsto_im_Li2qC (θ : ℝ) :
    Tendsto (fun q : ℝ => (Li2qC q (Complex.exp (θ * Complex.I))).im) (𝓝 1) (𝓝 (Cl_2 θ)) := by
  have hz : ‖Complex.exp (θ * Complex.I)‖ ≤ 1 := (Complex.norm_exp_ofReal_mul_I θ).le
  have h := (Complex.continuous_im.tendsto _).comp (tendsto_Li2qC hz)
  have hs : Summable (fun n : ℕ => Complex.exp (θ * Complex.I) ^ (n + 1) *
      ((((n : ℝ) + 1)⁻¹ * ((n : ℝ) + 1)⁻¹ : ℝ) : ℂ)) := by
    refine Summable.of_norm_bounded
      (g := fun n : ℕ => 1 / (((n + 1 : ℕ) : ℝ)) ^ 2) ?_ fun n => ?_
    · exact (summable_nat_add_iff 1).2 (Real.summable_one_div_nat_pow.2 (by norm_num : 1 < 2))
    · rw [norm_mul, norm_pow, Complex.norm_exp_ofReal_mul_I, one_pow, one_mul,
        Complex.norm_real, Real.norm_of_nonneg (by positivity)]
      push_cast; rw [one_div, sq, mul_inv]
  convert h using 2
  all_goals try rfl
  rw [Complex.im_tsum hs, Cl_2]
  refine tsum_congr fun n => ?_
  rw [Complex.im_mul_ofReal, ← Complex.exp_nat_mul,
    show ((n + 1 : ℕ) : ℂ) * (θ * Complex.I) = (((n : ℝ) + 1) * θ : ℝ) * Complex.I by
      push_cast; ring, Complex.exp_ofReal_mul_I_im, div_eq_mul_inv, sq, mul_inv]

end QOU.Transcendental.MassTheory.FigureEightTraceEvaluation
