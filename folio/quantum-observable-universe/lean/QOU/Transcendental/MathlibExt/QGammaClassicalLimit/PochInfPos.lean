import QOU.Transcendental.MathlibExt.QGammaClassicalLimit.RpowNormLt

/-!
# `QGammaClassicalLimit`, step 3 of 19: `pochInf_pos`

One archimedean step per module; the overview is in `QGammaClassicalLimit.lean`.

Archimedean step: T1 pochInf_pos
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower

variable {q : ℝ}

theorem pochInf_pos (h0 : 0 < q) (h1 : q < 1) {z : ℝ} (hz0 : 0 ≤ z) (hz : z < 1) :
    0 < pochInf q z := by
  have hq := norm_lt h0 h1
  refine lt_of_le_of_ne (ge_of_tendsto' (tendsto_cPoch hq z) fun N => ?_)
    (pochInf_ne_zero hq (by rwa [Real.norm_of_nonneg hz0])).symm
  refine prod_nonneg fun i _ => sub_nonneg.mpr ?_
  exact mul_le_one₀ hz.le (by positivity) (pow_le_one₀ h0.le h1.le)

end MathlibExt.QGammaClassicalLimit
