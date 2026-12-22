import QOU.Transcendental.MathlibExt.QGammaClassicalLimit.TendstoStageOneBounds

/-!
# `QGammaClassicalLimit`, step 17 of 19: `eventually_unit`

One archimedean step per module; the overview is in `QGammaClassicalLimit.lean`.

Archimedean step: T1 eventually_unit
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower

variable {q : ℝ}

theorem eventually_unit : ∀ᶠ q : ℝ in 𝓝[<] 1, 0 < q ∧ q < 1 :=
  (eventually_nhdsWithin_of_eventually_nhds (lt_mem_nhds one_pos)).and self_mem_nhdsWithin

end MathlibExt.QGammaClassicalLimit
