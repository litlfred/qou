import QOU.Transcendental.HyperbolicVolume.Straightening.ContinuousHyp

set_option autoImplicit false

/-!
# Straightening of singular simplices: `causal_geodV`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `causal_geodV`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

/-- The hyperboloid vector of the point at parameter `s` on the geodesic from `p` to `q`
(up to the ray). -/
noncomputable def geodV (p q : H3) (s : unitInterval) : ℝ × ℂ × ℝ :=
  (1 - (s : ℝ)) • hypVec p + (s : ℝ) • hypVec q

theorem causal_geodV (p q : H3) (s : unitInterval) : Causal (geodV p q s) :=
  ((causal_hyp p).smul (sub_nonneg.2 (unitInterval.le_one s))).add
    ((causal_hyp q).smul (unitInterval.nonneg s))

end QOU.HyperbolicVolume
