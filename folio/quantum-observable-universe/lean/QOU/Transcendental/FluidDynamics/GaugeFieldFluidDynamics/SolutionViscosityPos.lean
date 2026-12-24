import QOU.Transcendental.FluidDynamics.GaugeFieldFluidDynamics

/-!
# `GaugeFieldFluidDynamics`, step 2 of 5: `solution_viscosity_pos`

Split from `QOU.Transcendental.FluidDynamics.GaugeFieldFluidDynamics` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 solution_viscosity_pos
-/

namespace QOU.GaugeFieldFluidDynamics

/-- ν_q > 0 for any solution. -/
theorem solution_viscosity_pos (sol : CategoricalQNSSolution) :
    sol.viscosity > 0 := by
  unfold CategoricalQNSSolution.viscosity
  have hq := sol.q_gt_one
  have hqpos : sol.q > 0 := by linarith
  have hinv : sol.q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  linarith

end QOU.GaugeFieldFluidDynamics
