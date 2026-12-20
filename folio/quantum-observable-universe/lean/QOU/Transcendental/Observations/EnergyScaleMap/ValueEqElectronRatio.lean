import QOU.Transcendental.Observations.EnergyScaleMap.UnitEqOfMatches

/-! Chain step of `QOU.Transcendental.Observations.EnergyScaleMap`: `value_eq_electron_ratio`. Statement and proof unchanged. -/

namespace QOU.Observations.EnergyScale
open Filter Topology Polynomial
namespace Chart
variable {ι : Type*}

/-- **Every prediction is `m_e` times a categorical ratio to the electron.** -/
theorem value_eq_electron_ratio (c : Chart ι) {e mu pi : ι} {d : CalData}
    (h : c.Matches e mu pi d) (hw : c.weight e ≠ 0) (X : ι) :
    c.value X = d.me * (c.weight X / c.weight e) := by
  rw [← h.1]
  unfold value
  field_simp

end Chart
end QOU.Observations.EnergyScale
