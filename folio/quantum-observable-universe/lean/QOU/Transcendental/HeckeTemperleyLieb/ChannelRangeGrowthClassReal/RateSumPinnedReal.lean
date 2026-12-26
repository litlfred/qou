import QOU.Transcendental.HeckeTemperleyLieb.ChannelRangeGrowthClassReal.MasslessPairSumReal
import HeckeTemperleyLieb.ChannelRangeGrowthClass
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# `ChannelRangeGrowthClassReal`, step 3 of 3: `rate_sum_pinned_real`

Split from `QOU.Transcendental.HeckeTemperleyLieb.ChannelRangeGrowthClassReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 rate_sum_pinned_real
-/


namespace QOU.Transcendental.HeckeTemperleyLieb.ChannelRangeGrowthClassReal

open QOU.Hecke.ChannelRangeGrowthClass


/-- Real logarithmic rate-sum pinning: `bpp * bnn = 1 / t²` implies `-log bpp + -log bnn = 2 log t`. -/
theorem rate_sum_pinned_real {bpp bnn t : ℝ} (hpp : 0 < bpp) (hnn : 0 < bnn)
    (ht : 0 < t) (h : bpp * bnn = 1 / t ^ 2) :
    -Real.log bpp + -Real.log bnn = 2 * Real.log t :=
  rate_sum_pinned Real.log Real.log_one
    (fun _ _ hx hy => Real.log_mul (ne_of_gt hx) (ne_of_gt hy))
    hpp hnn ht ht.ne'.isUnit (by rw [h, one_div, Ring.inverse_eq_inv'])


end QOU.Transcendental.HeckeTemperleyLieb.ChannelRangeGrowthClassReal
