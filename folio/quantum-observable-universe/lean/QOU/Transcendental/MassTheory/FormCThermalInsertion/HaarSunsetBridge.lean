import QOU.Transcendental.MassTheory.FormCThermalInsertion.ModularField
import QOU.StandardModel.AlphaEmHaarModularSunsetBlochDefect

/-!
# `FormCThermalInsertion`, step 8 of 8: `insertion_matches_haarSunset_connected`

Bean `qou-l4t2`. Audit `docs/audits/2026-12-11-formc-thermal-insertion.md`. One archimedean step
per module (issue #12834). The overview is in `FormCThermalInsertion.lean`. No instance, no axiom,
nothing wired, no measured value.

Archimedean step: T2 insertion_matches_haarSunset_connected
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCThermalInsertion

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCMellinOrder (planeNorm plane_linear thermalWinding_power deltaB3_eq_plane_linear)
open QOU.Archimedean.FormCTwoLoopStructure (mu1 formCc2)

open QOU.MassTheory.EmTwoLoopMeasureConnected (connected) in
open QOU.StandardModel.AlphaEmHaarModularSunsetBlochDefect (haarKmsSunsetLoopMeasure) in
/-- **Bridge to FSC-4.** For `q > 0`, `μ₁` times the plane-field insertion is the connected part
`μ₁² Δ_{B₃}(q)` of the Haar modular KMS sunset loop measure. -/
theorem insertion_matches_haarSunset_connected {q : ℝ} (hq : 0 < q) :
    mu1 * (((1 / (2 * π) ^ 2) * ∑' n : ℕ, (1 / ((n + 1 : ℕ) : ℝ)) * ∫ p : ℝ × ℝ,
        (exp (-(((n + 1 : ℕ) : ℝ) * planeNorm p)) -
          exp (-(((n + 1 : ℕ) : ℝ) * (planeNorm p + 2 * Real.log q))))) / (cycleCount : ℝ)) =
      connected (haarKmsSunsetLoopMeasure mu1 (deltaB3 q)) := by
  rw [insertion_eq_mu1_deltaB3 hq]
  unfold connected haarKmsSunsetLoopMeasure
  ring

end FormCThermalInsertion
end QOU.Archimedean
