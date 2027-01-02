import QOU.Transcendental.QCalculus.ModularLawObstruction.TendstoNorm
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Analysis.Complex.Basic

/-!
# The points `-1/(τ + n)` tend to zero

Archimedean step: T3 tendsto_S_add_nat
-/

namespace QOU.Transcendental.QCalculus.ModularLaw

open Complex Filter Topology

/-- The points `-1/(τ + n)` tend to `0`. -/
theorem tendsto_S_add_nat (τ : ℂ) : Tendsto (fun n : ℕ => -1 / (τ + n)) atTop (𝓝 0) := by
  rw [tendsto_zero_iff_norm_tendsto_zero]
  refine (tendsto_norm_add_nat τ).inv_tendsto_atTop.congr fun n => ?_
  rw [Pi.inv_apply, norm_div, norm_neg, norm_one, one_div]

end QOU.Transcendental.QCalculus.ModularLaw
