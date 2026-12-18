import QOU.Transcendental.MassTheory.FormCThermalInsertion.InsertionEqMu1DeltaB3

/-!
# `FormCThermalInsertion`, step 4 of 8: `formCc2_eq_rate_mu1_insertion`

Bean `qou-l4t2`. Audit `docs/audits/2026-12-11-formc-thermal-insertion.md`. One archimedean step
per module (issue #12834). The overview is in `FormCThermalInsertion.lean`. No instance, no axiom,
nothing wired, no measured value.

Archimedean step: T2 formCc2_eq_rate_mu1_insertion
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCThermalInsertion

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCMellinOrder (planeNorm plane_linear thermalWinding_power deltaB3_eq_plane_linear)
open QOU.Archimedean.FormCTwoLoopStructure (mu1 formCc2)

/-- **Form C's `c₂` is `[2]_q · μ₁` times the insertion.** For `q > 0`. -/
theorem formCc2_eq_rate_mu1_insertion {q : ℝ} (hq : 0 < q) :
    formCc2 q = (q + q⁻¹) * mu1 * (((1 / (2 * π) ^ 2) * ∑' n : ℕ, (1 / ((n + 1 : ℕ) : ℝ)) * ∫ p : ℝ × ℝ,
        (exp (-(((n + 1 : ℕ) : ℝ) * planeNorm p)) -
          exp (-(((n + 1 : ℕ) : ℝ) * (planeNorm p + 2 * Real.log q))))) / (cycleCount : ℝ)) := by
  rw [insertion_eq_mu1_deltaB3 hq]
  unfold formCc2
  ring

end FormCThermalInsertion
end QOU.Archimedean
