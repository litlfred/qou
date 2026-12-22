import QOU.Transcendental.MathlibExt.QGammaClassicalLimit.TendstoQBracket

/-!
# `QGammaClassicalLimit`, step 13 of 18: `tendsto_stage`

One archimedean step per module; the overview is in `QGammaClassicalLimit.lean`.

Archimedean step: T1 tendsto_stage
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower

variable {q : ℝ}

theorem tendsto_stage {x : ℝ} (hx : 0 < x) (n : ℕ) :
    Tendsto (fun q => stage q x n) (𝓝[<] 1) (𝓝 (stageOne x n)) :=
  (tendsto_finset_prod _ fun i _ => tendsto_qBracket _).div
    (tendsto_finset_prod _ fun i _ => tendsto_qBracket _)
    (prod_pos fun i _ => by positivity).ne'

end MathlibExt.QGammaClassicalLimit
