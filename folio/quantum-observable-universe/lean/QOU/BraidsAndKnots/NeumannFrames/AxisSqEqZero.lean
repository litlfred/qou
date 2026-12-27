import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleChart
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBump.IntegralIndicatorEqPeriod

/-!
# `axisSq_eq_zero`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Filter Topology Function
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

theorem axisSq_eq_zero {y : Fin 3 → ℝ} (h : axisSq y = 0) : y = ![y 0, 0, 0] := by
  have h1 : y 1 = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 (le_antisymm (by rw [axisSq] at h; nlinarith [sq_nonneg (y 2)]) (sq_nonneg _))
  have h2 : y 2 = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 (le_antisymm (by rw [axisSq] at h; nlinarith [sq_nonneg (y 1)]) (sq_nonneg _))
  funext i; fin_cases i <;> simp [h1, h2]

end QOU.HyperbolicVolume.Neumann
