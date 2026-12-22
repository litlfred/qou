import QOU.Transcendental.Observations.EnergyScaleMap.NotTendstoOfPole

/-! Chain step of `QOU.Transcendental.Observations.EnergyScaleMap`: `carrier_not_tendsto`. Statement and proof unchanged. -/

namespace QOU.Observations.EnergyScale
open Filter Topology Polynomial

/-- **`Vol/ℏ_q²` has no finite limit at `1⁺`** (for `Vol ≠ 0`). -/
theorem carrier_not_tendsto (V L : ℝ) (hV : V ≠ 0) :
    ¬ Tendsto (fun q => V / hbarQ q ^ 2) (𝓝[>] 1) (𝓝 L) := by
  refine not_tendsto_of_pole _ (fun q => V * q ^ 2) 2 (by norm_num) V L hV ?_
    (fun q hq => carrier_mul_sq V q hq)
  have : ContinuousAt (fun q : ℝ => V * q ^ 2) 1 := continuousAt_const.mul (continuousAt_id.pow 2)
  simpa using this.tendsto.mono_left (nhdsWithin_le_nhds (s := Set.Ioi (1 : ℝ)))

end QOU.Observations.EnergyScale
