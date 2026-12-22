import QOU.Transcendental.Observations.EnergyScaleMap.ValueEqElectronRatio

/-! Chain step of `QOU.Transcendental.Observations.EnergyScaleMap`: `ratio_unit_free`. Statement and proof unchanged. -/

namespace QOU.Observations.EnergyScale
open Filter Topology Polynomial
namespace Chart
variable {ι : Type*}

/-- **CAL-2 and CAL-3 fix no unit.** A ratio of two values does not depend on the unit. -/
theorem ratio_unit_free (w : ι → ℝ) {Λ Λ' : ℝ} (hΛ : Λ ≠ 0) (hΛ' : Λ' ≠ 0) (X Y : ι) :
    (⟨Λ, w⟩ : Chart ι).value X / (⟨Λ, w⟩ : Chart ι).value Y
      = (⟨Λ', w⟩ : Chart ι).value X / (⟨Λ', w⟩ : Chart ι).value Y := by
  unfold value
  by_cases hY : w Y = 0
  · simp [hY]
  · field_simp

end Chart
end QOU.Observations.EnergyScale
