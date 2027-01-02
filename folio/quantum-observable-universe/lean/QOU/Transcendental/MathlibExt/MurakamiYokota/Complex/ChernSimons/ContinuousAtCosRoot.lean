/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.OffAxis.CLiTwoExtExp

/-!
# The root `z(u) + i √(1 - z(u)²)` is continuous at `0`

Archimedean step: T1 `continuousAt_cosRoot`
-/

set_option autoImplicit false

open Complex

namespace MathlibExt.MurakamiYokota

theorem continuousAt_cosRoot : ContinuousAt cosRoot 0 := by
  unfold cosRoot
  have h : (1 - (cosh (0:ℂ) - 1 / 2) ^ 2 : ℂ) ∈ slitPlane := by
    rw [cosh_zero]; left; norm_num
  exact (continuous_cosh.continuousAt.sub continuousAt_const).add (continuousAt_const.mul
    ((continuousAt_const.sub ((continuous_cosh.continuousAt.sub continuousAt_const).pow 2)).cpow
      continuousAt_const h))

end MathlibExt.MurakamiYokota
