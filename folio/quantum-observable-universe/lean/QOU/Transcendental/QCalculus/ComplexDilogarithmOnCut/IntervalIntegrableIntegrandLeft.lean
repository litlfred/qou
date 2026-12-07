import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.IntervalIntegrableIntegrandRight

/-!
# `ComplexDilogarithmOnCut`, step 9 of 26: `intervalIntegrable_integrand_left`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T3 intervalIntegrable_integrand_left
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

set_option maxHeartbeats 1000000 in
/-- **Near `0` the integrand is integrable**, by rescaling to the existing
`slitPlane` lemma. With `c = 1/(2x)` the substitution `t = c·u` turns the
integrand into `log(1 − u/2)/u`, whose slit hypothesis holds outright. -/
theorem intervalIntegrable_integrand_left {x : ℝ} (hx : 0 < x) :
    IntervalIntegrable (fun t : ℝ => Complex.log ((1 : ℂ) - (x : ℂ) * (t : ℂ)) / (t : ℂ))
      MeasureTheory.volume 0 (1 / (2 * x)) := by
  have h2x : (0 : ℝ) < 2 * x := by linarith
  -- the rescaled integrand, with `y = 1/2`, is covered by the existing lemma
  have hF : IntervalIntegrable
      (fun u : ℝ => Complex.log ((1 : ℂ) - (1 / 2 : ℂ) * (u : ℂ)) / (u : ℂ))
      MeasureTheory.volume 0 1 := by
    refine intervalIntegrable_log_one_sub_div (fun u h0 h1 => ?_)
    have : ((1 : ℂ) - (1 / 2 : ℂ) * (u : ℂ)).re = 1 - u / 2 := by
      simp [Complex.sub_re, Complex.mul_re]
      ring
    rw [this]
    linarith
  have hcomp := hF.comp_mul_left (c := 2 * x) (by simp) (by simp)
  rw [zero_div] at hcomp
  -- `F (2x · t) = (1/(2x)) · f t`, so `f = (2x) · (F ∘ (2x · ·))`
  have hfun : (fun t : ℝ =>
      Complex.log ((1 : ℂ) - (x : ℂ) * (t : ℂ)) / (t : ℂ))
      = fun t : ℝ => ((2 * x : ℝ) : ℂ) *
          (Complex.log ((1 : ℂ) - (1 / 2 : ℂ) * (((2 * x) * t : ℝ) : ℂ))
            / ((((2 * x) * t : ℝ)) : ℂ)) := by
    funext t
    have harg : ((1 : ℂ) - (1 / 2 : ℂ) * (((2 * x) * t : ℝ) : ℂ))
        = (1 : ℂ) - (x : ℂ) * (t : ℂ) := by push_cast; ring
    rw [harg]
    by_cases ht : t = 0
    · simp [ht]
    · have htc : ((t : ℝ) : ℂ) ≠ 0 := by simpa using ht
      have hxc : ((x : ℝ) : ℂ) ≠ 0 := by
        simpa using (ne_of_gt hx)
      push_cast
      field_simp
  rw [hfun]
  exact hcomp.const_mul _

end QOU.MathlibExt
