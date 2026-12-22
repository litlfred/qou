import QOU.Transcendental.MathlibExt.DilogReflection.LiTwoEqPowerSeries
import QOU.Transcendental.MathlibExt.DilogReflection

/-! Chain step of `QOU.Transcendental.MathlibExt.DilogReflection`: `tendsto_LiTwo_nhdsWithin_lt_one`. Statement and proof unchanged. -/

namespace DilogReflection
open scoped Topology
open _root_.QPochhammer
open Filter Set

/-- **Abel's limit for the dilogarithm.**  `Li₂(x) → π²/6` as `x → 1⁻`.
    Mathlib's `Real.tendsto_tsum_powerSeries_nhdsWithin_lt` applied to the
    Basel series `∑ 1/n² = π²/6`. -/
theorem tendsto_LiTwo_nhdsWithin_lt_one :
    Tendsto LiTwo (𝓝[<] (1 : ℝ)) (𝓝 (Real.pi ^ 2 / 6)) := by
  have habel := Real.tendsto_tsum_powerSeries_nhdsWithin_lt
    (f := fun n : ℕ => 1 / (n : ℝ) ^ 2) (l := Real.pi ^ 2 / 6)
    hasSum_zeta_two.tendsto_sum_nat
  have hmem : Set.Ioo (-1 : ℝ) 1 ∈ 𝓝[<] (1 : ℝ) := by
    have := inter_mem_nhdsWithin (Set.Iio (1 : ℝ))
      (Ioi_mem_nhds (show (-1 : ℝ) < 1 by norm_num))
    rwa [Set.Iio_inter_Ioi] at this
  refine habel.congr' ?_
  filter_upwards [hmem] with x hx
  exact LiTwo_eq_powerSeries (abs_lt.mpr ⟨hx.1, hx.2⟩)

end DilogReflection
