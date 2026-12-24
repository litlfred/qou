import QOU.Transcendental.MassTheory.FormCThermalInsertion.PlaneFreeEnergyShift

/-!
# `FormCThermalInsertion`, step 2 of 8: `perLoop_measure_angle`

Bean `qou-l4t2`. Audit `docs/audits/2026-12-11-formc-thermal-insertion.md`. One archimedean step
per module (issue #12834). The overview is in `FormCThermalInsertion.lean`. No instance, no axiom,
nothing wired, no measured value.

Archimedean step: T3 perLoop_measure_angle
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCThermalInsertion

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCMellinOrder (planeNorm plane_linear thermalWinding_power deltaB3_eq_plane_linear)
open QOU.Archimedean.FormCTwoLoopStructure (mu1 formCc2)

/-- **The per-loop measure gives the `1/(2π)` of `μ₁`.** The momentum measure `(2π)^{−2}` times
the angular `2π` of the plane is `g · μ₁`. -/
theorem perLoop_measure_angle : (1 / (2 * π) ^ 2) * (2 * π) = (cycleCount : ℝ) * mu1 := by
  unfold cycleCount mu1
  have hπ : π ≠ 0 := pi_pos.ne'
  field_simp
  norm_num

end FormCThermalInsertion
end QOU.Archimedean
