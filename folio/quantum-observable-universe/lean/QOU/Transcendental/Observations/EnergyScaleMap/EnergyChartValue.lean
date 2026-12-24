import QOU.Transcendental.Observations.EnergyScaleMap.CalibrationDoesNotFixUnit

/-! Chain step of `QOU.Transcendental.Observations.EnergyScaleMap`: `energy_chart_value`. Statement and proof unchanged. -/

namespace QOU.Observations.EnergyScale
open Filter Topology Polynomial
namespace Chart
variable {ι : Type*}

/-- **Energy chart versus mass chart.** Weights `𝔪 X · κ` with unit `Λ` give the same values as
    weights `𝔪 X` with unit `Λ · κ`. So whether the weights are categorical energies
    (`κ = c_q²`) or categorical masses is absorbed in the unit. -/
theorem energy_chart_value (Λ κ : ℝ) (m : ι → ℝ) (X : ι) :
    (⟨Λ, fun Y => m Y * κ⟩ : Chart ι).value X = (⟨Λ * κ, m⟩ : Chart ι).value X := by
  unfold value
  ring

end Chart
end QOU.Observations.EnergyScale
