/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.StripUnique
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpNegIntegralAdd
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpNegIntegralAddInv
import QOU.Transcendental.MathlibExt.FaddeevIntegral.OneSubExpMulNeZero
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ContinuousOnExpNegIntegral
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpNegIntegralNearOne

/-!
# Independence of the height of the line, for `Im b > 0`

Archimedean step: T3 `expNegIntegral_height_of_im_pos`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {b w : ℂ}

/-- Independence of the height of the line, for `Im b > 0`. -/
theorem expNegIntegral_height_of_im_pos {c' : ℝ} (hg : LineBelow c b) (hg' : LineBelow c b⁻¹) (kg : LineBelow c' b) (kg' : LineBelow c' b⁻¹)
    (hi : 0 < b.im) (h0 : 0 < w.re) (h1 : w.re < b.re + b⁻¹.re) : expNegIntegral c b w = expNegIntegral c' b w :=
  strip_unique hg.2.1 hi (continuousOn_expNegIntegral hg hg') (continuousOn_expNegIntegral kg kg') (fun _ => one_sub_expMul_ne_zero hg'.2.1)
    (fun _ => expNegIntegral_add hg hg') (fun _ => expNegIntegral_add kg kg') (fun _ => expNegIntegral_add_inv hg hg') (fun _ => expNegIntegral_add_inv kg kg')
    (expNegIntegral_near_one hg hg') (expNegIntegral_near_one kg kg') h0 h1

end Complex.Faddeev
