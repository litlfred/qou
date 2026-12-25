import QOU.Transcendental.Observations.EnergyScaleMap.EnergyChartValue

/-! Chain step of `QOU.Transcendental.Observations.EnergyScaleMap`: `unit_eq_of_matches`. Statement and proof unchanged. -/

namespace QOU.Observations.EnergyScale
open Filter Topology Polynomial
namespace Chart
variable {ι : Type*}

/-- **CAL-1 fixes the unit once the electron's weight is fixed.** -/
theorem unit_eq_of_matches (c : Chart ι) {e mu pi : ι} {d : CalData}
    (h : c.Matches e mu pi d) (hw : c.weight e ≠ 0) : c.unit = d.me / c.weight e := by
  rw [← h.1]
  unfold value
  field_simp

end Chart
end QOU.Observations.EnergyScale
