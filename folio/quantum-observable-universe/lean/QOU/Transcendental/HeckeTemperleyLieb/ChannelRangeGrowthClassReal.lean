import HeckeTemperleyLieb.ChannelRangeGrowthClass
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# Archimedean `ℝ` Specializations for `ChannelRangeGrowthClass`

Instantiates the ordered-field growth-class and rate-pinning theorems of
`HeckeTemperleyLieb.ChannelRangeGrowthClass` at `Real.exp` and `Real.log`.

Archimedean step: T2 tree_threshold_iff_real (`Real.exp`/`Real.log` instantiate the ordered-field threshold).

Archimedean step: T3 `tree_threshold_iff_real`. The remaining 2 statement(s) of this file are one per module in the `ChannelRangeGrowthClassReal/` chain; import `QOU.Transcendental.HeckeTemperleyLieb.ChannelRangeGrowthClassReal.RateSumPinnedReal` for all of them.

-/

namespace QOU.Transcendental.HeckeTemperleyLieb.ChannelRangeGrowthClassReal

open QOU.Hecke.ChannelRangeGrowthClass

/-- Real Yukawa tree criterion: `(d - 1) * exp(-μ) < 1 ↔ log(d - 1) < μ` for `1 < d`. -/
theorem tree_threshold_iff_real {d μ : ℝ} (hd : 1 < d) :
    (d - 1) * Real.exp (-μ) < 1 ↔ Real.log (d - 1) < μ :=
  tree_threshold_iff Real.log (Real.exp (-μ)) hd (Real.exp_pos (-μ))
    (fun _ _ hx hy => Real.log_mul (ne_of_gt hx) (ne_of_gt hy))
    (fun _ hx => Real.log_neg_iff hx)
    (Real.log_exp (-μ))


end QOU.Transcendental.HeckeTemperleyLieb.ChannelRangeGrowthClassReal
