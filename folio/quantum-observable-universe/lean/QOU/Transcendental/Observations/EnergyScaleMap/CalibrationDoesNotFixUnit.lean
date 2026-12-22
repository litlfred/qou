import QOU.Transcendental.Observations.EnergyScaleMap.MatchesRescale

/-! Chain step of `QOU.Transcendental.Observations.EnergyScaleMap`: `calibration_does_not_fix_unit`. Statement and proof unchanged. -/

namespace QOU.Observations.EnergyScale
open Filter Topology Polynomial
namespace Chart
variable {ι : Type*}

/-- **The calibrations do not fix the unit.** Any chart with a non-zero unit that matches the
    data has a second matching chart with a different unit and the same value on every object. -/
theorem calibration_does_not_fix_unit (c : Chart ι) {e mu pi : ι} {d : CalData}
    (h : c.Matches e mu pi d) (hu : c.unit ≠ 0) :
    ∃ c' : Chart ι, c'.Matches e mu pi d ∧ c'.unit ≠ c.unit ∧ ∀ X, c'.value X = c.value X := by
  refine ⟨c.rescale 2, matches_rescale c two_ne_zero h, ?_, value_rescale c two_ne_zero⟩
  unfold rescale
  intro h2
  apply hu
  linarith

end Chart
end QOU.Observations.EnergyScale
