import QOU.Transcendental.MathlibExt.QGammaClassicalLimit.TendstoRatio

/-!
# `QGammaClassicalLimit`, step 15 of 18: `tendsto_stageOne`

One archimedean step per module; the overview is in `QGammaClassicalLimit.lean`.

Archimedean step: T1 tendsto_stageOne
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower

variable {q : ℝ}

theorem tendsto_stageOne (x : ℝ) :
    Tendsto (fun n : ℕ => stageOne x n * (n : ℝ) ^ x) atTop (𝓝 (Real.Gamma x)) := by
  refine (Real.GammaSeq_tendsto_Gamma x).congr fun n => ?_
  have : ∏ i ∈ range n, (1 + i : ℝ) = n.factorial := by
    rw [← prod_range_add_one_eq_factorial]; push_cast
    exact prod_congr rfl fun i _ => add_comm _ _
  rw [Real.GammaSeq, stageOne, this]; ring

end MathlibExt.QGammaClassicalLimit
