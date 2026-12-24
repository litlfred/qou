import QOU.Transcendental.Observations.EnergyScaleMap.E0NotTraceRatio

/-! Chain step of `QOU.Transcendental.Observations.EnergyScaleMap`: `electron_weight_vanishes`. Statement and proof unchanged. -/

namespace QOU.Observations.EnergyScale
open Filter Topology Polynomial

/-- **Order of vanishing.** If the carrier holds between two weights continuous at `1`, the
    electron-side weight vanishes at `1`. -/
theorem electron_weight_vanishes (wmu we : ℝ → ℝ) (hmu : ContinuousAt wmu 1)
    (he : ContinuousAt we 1) (V : ℝ) (hV : V ≠ 0)
    (h : ∀ q : ℝ, 1 < q → wmu q = V / hbarQ q ^ 2 * we q) : we 1 = 0 := by
  by_contra hne
  obtain ⟨L, hL⟩ : ∃ L, Tendsto (fun q => V / hbarQ q ^ 2) (𝓝[>] 1) (𝓝 L) :=
    ⟨_, ratio_tendsto wmu we _ hmu he hne h⟩
  exact carrier_not_tendsto V L hV hL

end QOU.Observations.EnergyScale
