import QOU.Transcendental.MassTheory.FigureEightTraceEvaluation.TendstoLi2qC
import QOU.Transcendental.Core.InvSquareSeriesLocatedCut.ConvergesToTsumOfAbsLeInvSq
import Mathlib.Analysis.Complex.Trigonometric

/-!
# The imaginary part of the `q`-dilogarithm on the unit circle as a located cut

The rate is `2/(N+1)`, from `|sin| ≤ 1` and `1/[n]_q ≤ 1/n`.

Archimedean step: T2 im_Li2qC_convergesTo
-/

namespace QOU.Transcendental.MassTheory.FigureEightTraceEvaluation

open SymQIntReciprocalBound QOU.Core.CutLimit
open QOU.Transcendental.InvSquareSeriesLocatedCut (convergesTo_tsum_of_abs_le_inv_sq)

/-- **Located cut.** For `q > 0` the partial sums of the imaginary part of `Li₂^q(e^{iθ})`
converge to it as a located cut. -/
theorem im_Li2qC_convergesTo {q : ℝ} (hq : 0 < q) (θ : ℝ) :
    ConvergesTo (fun N => ∑ n ∈ Finset.range N,
        Real.sin (((n : ℝ) + 1) * θ) * (((n : ℝ) + 1)⁻¹ * (symQInt q (n + 1))⁻¹))
      (Li2qC q (Complex.exp (θ * Complex.I))).im := by
  have hb : ∀ n : ℕ, 0 ≤ ((n : ℝ) + 1)⁻¹ * (symQInt q (n + 1))⁻¹ ∧
      ((n : ℝ) + 1)⁻¹ * (symQInt q (n + 1))⁻¹ ≤ 1 / ((n : ℝ) + 1) ^ 2 := fun n => by
    obtain ⟨h0, h1, -⟩ := inv_symQInt_bound hq (n := n + 1) (by omega)
    push_cast at h1
    have hn : (0 : ℝ) < ((n : ℝ) + 1)⁻¹ := by positivity
    refine ⟨(mul_pos hn h0).le, ?_⟩
    rw [one_div, sq, mul_inv]
    exact mul_le_mul_of_nonneg_left h1 hn.le
  have hf : ∀ n : ℕ, |Real.sin (((n : ℝ) + 1) * θ) *
      (((n : ℝ) + 1)⁻¹ * (symQInt q (n + 1))⁻¹)| ≤ 1 / ((n : ℝ) + 1) ^ 2 := fun n => by
    rw [abs_mul, abs_of_nonneg (hb n).1]
    exact (mul_le_of_le_one_left (hb n).1 (Real.abs_sin_le_one _)).trans (hb n).2
  have hs : Summable (fun n : ℕ => Complex.exp (θ * Complex.I) ^ (n + 1) *
      ((((n : ℝ) + 1)⁻¹ * (symQInt q (n + 1))⁻¹ : ℝ) : ℂ)) := by
    refine Summable.of_norm_bounded
      (g := fun n : ℕ => 1 / (((n + 1 : ℕ) : ℝ)) ^ 2) ?_ fun n => ?_
    · exact (summable_nat_add_iff 1).2 (Real.summable_one_div_nat_pow.2 (by norm_num : 1 < 2))
    · rw [norm_mul, norm_pow, Complex.norm_exp_ofReal_mul_I, one_pow, one_mul,
        Complex.norm_real, Real.norm_of_nonneg (hb n).1]
      push_cast; exact (hb n).2
  convert convergesTo_tsum_of_abs_le_inv_sq hf using 1
  rw [Li2qC, Complex.im_tsum hs]
  refine tsum_congr fun n => ?_
  rw [Complex.im_mul_ofReal, ← Complex.exp_nat_mul,
    show ((n + 1 : ℕ) : ℂ) * (θ * Complex.I) = (((n : ℝ) + 1) * θ : ℝ) * Complex.I by
      push_cast; ring, Complex.exp_ofReal_mul_I_im]

end QOU.Transcendental.MassTheory.FigureEightTraceEvaluation
