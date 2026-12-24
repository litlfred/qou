import QOU.Transcendental.Observations.LambRealStateSum.HighEnergyIntegral

/-!
# The constant 5/6 of the sum over states

Archimedean step: T2 high_energy_constant
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.LambRealStateSum

open Real MeasureTheory Set Filter Topology

/-- **The high-energy part is `ln(m/2K) + 5/6` as `K → 0`** (`2K/m = X − 1/X`). It holds both the slope of
the electric form factor and the magnetic part. -/
theorem high_energy_constant :
    Tendsto (fun X : ℝ => (∫ x in Ioi X, -((x - x⁻¹) ^ 2 * (1 + x⁻¹ ^ 2)
        * (2 * (slope x (2 * x * (x ^ 4 - 1))⁻¹).ca + (slope x (2 * x * (x ^ 4 - 1))⁻¹).cb)) / 2)
        + log (X - X⁻¹)) (𝓝[>] 1) (𝓝 (5 / 6)) := by
  have hc : ContinuousAt (fun X : ℝ => log X
      + (27 * X ^ 6 + 99 * X ^ 4 + 37 * X ^ 2 - 3) / (24 * X ^ 2 * (X ^ 2 + 1) ^ 3)) 1 := by
    have h1 : (1:ℝ) ≠ 0 := one_ne_zero
    have h2 : 24 * (1:ℝ) ^ 2 * (1 ^ 2 + 1) ^ 3 ≠ 0 := by norm_num
    exact (continuousAt_log h1).add (ContinuousAt.div (by fun_prop) (by fun_prop) h2)
  have h := hc.tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi 1))
  have e : log (1:ℝ) + (27 * 1 ^ 6 + 99 * 1 ^ 4 + 37 * 1 ^ 2 - 3) / (24 * 1 ^ 2 * (1 ^ 2 + 1) ^ 3)
      = 5 / 6 := by rw [log_one]; norm_num
  rw [e] at h
  refine h.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with X hX
  rw [high_energy_integral hX]; ring

end QOU.Observations.LambRealStateSum
