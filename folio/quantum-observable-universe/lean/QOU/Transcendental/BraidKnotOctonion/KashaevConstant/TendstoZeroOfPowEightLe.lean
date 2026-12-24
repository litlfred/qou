import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.TendstoPeakRatio

/-!
# `KashaevConstant`, step 15 of 37: `tendsto_zero_of_pow_eight_le`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T2 tendsto_zero_of_pow_eight_le
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-! ## The window `W = ⌊N^{5/8}⌋` -/

/-- The window half-width `W_N = ⌊N^{5/8}⌋`, defined exactly over `ℕ`
(`QOU.Core.kashaevWindow`: the largest `W` with `W⁸ ≤ N⁵`). -/
def winW (N : ℕ) : ℕ := QOU.Core.kashaevWindow N

/-- If `f ≥ 0`, `f⁸ ≤ g` eventually and `g → 0`, then `f → 0`. -/
theorem tendsto_zero_of_pow_eight_le {f g : ℕ → ℝ} (hf : ∀ n, 0 ≤ f n)
    (hfg : ∀ᶠ n in atTop, f n ^ 8 ≤ g n) (hg : Tendsto g atTop (𝓝 0)) :
    Tendsto f atTop (𝓝 0) := by
  have h0 : Tendsto (fun n => g n ^ ((1 : ℝ) / 8)) atTop (𝓝 0) := by
    have := hg.rpow_const (p := (1 : ℝ) / 8) (Or.inr (by norm_num))
    simpa [Real.zero_rpow] using this
  refine squeeze_zero' (Eventually.of_forall hf) ?_ h0
  filter_upwards [hfg] with n h
  calc f n = (f n ^ 8) ^ ((1 : ℝ) / 8) := by
        rw [← Real.rpow_natCast, ← Real.rpow_mul (hf n)]; norm_num
    _ ≤ _ := Real.rpow_le_rpow (by positivity) h (by norm_num)

end QOU.Knot.FigureEightVolume
