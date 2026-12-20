import QOU.Transcendental.Observations.EnergyScaleMap

/-! Chain step of `QOU.Transcendental.Observations.EnergyScaleMap`: `matches_rescale`. Statement and proof unchanged. -/

namespace QOU.Observations.EnergyScale
open Filter Topology Polynomial
namespace Chart
variable {ι : Type*}

/-- **Gauge freedom.** Rescaling preserves agreement with the calibration data. -/
theorem matches_rescale (c : Chart ι) {e mu pi : ι} {d : CalData} {t : ℝ} (ht : t ≠ 0)
    (h : c.Matches e mu pi d) : (c.rescale t).Matches e mu pi d := by
  unfold Matches at *
  simp only [value_rescale c ht]
  exact h

end Chart
end QOU.Observations.EnergyScale
