import QOU.Transcendental.FluidDynamics.GaugeFieldFluidDynamics.SeparationPos

/-!
# `GaugeFieldFluidDynamics`, step 5 of 5: `separation_zero_at_blowup`

Split from `QOU.Transcendental.FluidDynamics.GaugeFieldFluidDynamics` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 separation_zero_at_blowup
-/

namespace QOU.GaugeFieldFluidDynamics

/-- d(t)² = 0 at t = T* (collision). -/
theorem separation_zero_at_blowup (dyn : AntiParallelDynamics) :
    dyn.separation_sq dyn.blowupTime = 0 := by
  unfold AntiParallelDynamics.separation_sq AntiParallelDynamics.blowupTime
  have hcirc : dyn.circulation ≠ 0 := ne_of_gt dyn.circ_pos
  have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
  field_simp [hcirc, hpi]
  ring

end QOU.GaugeFieldFluidDynamics
