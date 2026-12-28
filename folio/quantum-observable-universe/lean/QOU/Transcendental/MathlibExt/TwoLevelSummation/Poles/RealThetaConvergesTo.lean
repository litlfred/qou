import QOU.Transcendental.MathlibExt.TwoLevelSummation.Poles.SummableRealTheta
import QOU.Transcendental.Core.JacobiThetaLocatedCut.JacobiThetaReConvergesTo

/-!
# The theta function of the growth estimates is a located cut

`θ_b(x)` is the Jacobi theta function at `t = -b x`, with nome `1/b`, so its symmetric partial sums
converge with the rate `1/b`.

Archimedean step: T2 realTheta_convergesTo
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open QOU.Core.CutLimit QOU.Transcendental.JacobiThetaLocatedCut
open QOU.Core.QPochhammerThetaTerm (tri)

/-- **`θ_b(x)` is a located cut**, for `b > 1` and `x > 0`. -/
theorem realTheta_convergesTo {b x : ℝ} (hb : 1 < b) (hx : 0 < x) :
    ConvergesTo (fun n => (thetaPartial (-((x * b : ℝ) : ℂ)) ((b⁻¹ : ℝ) : ℂ) n).re)
      (realTheta b x) := by
  have hb0 : 0 < b := by linarith
  have h := jacobiTheta_re_convergesTo (t := -((x * b : ℝ) : ℂ)) (q := ((b⁻¹ : ℝ) : ℂ))
    (neg_ne_zero.2 (Complex.ofReal_ne_zero.2 (by positivity)))
    (Complex.ofReal_ne_zero.2 (by positivity)) (by
      rw [Complex.norm_real, Real.norm_of_nonneg (by positivity)]
      exact inv_lt_one_of_one_lt₀ hb)
  have e : QPochhammerTheta.jacobiTheta (-((x * b : ℝ) : ℂ)) ((b⁻¹ : ℝ) : ℂ) =
      (realTheta b x : ℂ) := by
    rw [QPochhammerTheta.jacobiTheta, realTheta, Complex.ofReal_tsum]
    refine tsum_congr fun n => ?_
    have half_exp : -(n * (n - 1) / 2) = -tri (n - 1) := by rw [tri]; congr 2; ring
    have h1 : ((-1 : ℂ) ^ n) * (-1) ^ n = 1 := by rw [← mul_zpow]; simp
    rw [QPochhammerTheta.jacobiThetaTerm, half_exp, QOU.Core.QPochhammerThetaTerm.tri_sub_one,
      neg_sub, zpow_sub₀ hb0.ne', neg_eq_neg_one_mul (((x * b : ℝ) : ℂ)),
      mul_zpow (-1 : ℂ)]
    push_cast
    rw [mul_zpow, inv_zpow]
    linear_combination ((b : ℂ) ^ tri n)⁻¹ * ((x : ℂ) ^ n * (b : ℂ) ^ n) * h1
  rwa [e, Complex.ofReal_re] at h

end MathlibExt.TwoLevel
