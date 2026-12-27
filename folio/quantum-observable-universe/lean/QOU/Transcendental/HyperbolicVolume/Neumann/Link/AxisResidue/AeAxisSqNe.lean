import QOU.Transcendental.HyperbolicVolume.Neumann.Link.CylinderIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.IntegralDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.DetFinThreeApply
import Mathlib.MeasureTheory.Function.Jacobian

/-!
# `ae_axisSq_ne`

Archimedean step: T1 ae_axisSq_ne
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology Function
open QOU.Archimedean.HyperbolicManifoldVolume

theorem ae_axisSq_ne : ∀ᵐ y : Fin 3 → ℝ, axisSq y ≠ 0 := by
  filter_upwards [Measure.ae_eval_ne (μ := fun _ : Fin 3 => (volume : Measure ℝ)) 1 0] with y hy h
  exact hy (pow_eq_zero_iff (n := 2) (by norm_num) |>.1 (le_antisymm (by rw [axisSq] at h; nlinarith [sq_nonneg (y 2)]) (sq_nonneg _)))

end QOU.HyperbolicVolume.Neumann
