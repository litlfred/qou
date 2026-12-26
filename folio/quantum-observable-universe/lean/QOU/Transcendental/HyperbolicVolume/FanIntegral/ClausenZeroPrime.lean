import QOU.Transcendental.HyperbolicVolume.FanIntegral.IntegralLogTwoSin

set_option autoImplicit false

/-!
# The fan integral: `clausen_zero'`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FanIntegral`.

Archimedean step: T3 `clausen_zero'`
-/

open Real intervalIntegral MeasureTheory
open scoped Interval

namespace QOU.HyperbolicVolume
open QOU.Knot

theorem clausen_zero' : clausen 0 = 0 := by simp [clausen]

end QOU.HyperbolicVolume
