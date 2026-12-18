import QOU.Transcendental.MassTheory.FormCThermalInsertion.PerLoopMeasureAngle

/-!
# `FormCThermalInsertion`, step 3 of 8: `insertion_eq_mu1_deltaB3`

Bean `qou-l4t2`. Audit `docs/audits/2026-12-11-formc-thermal-insertion.md`. One archimedean step
per module (issue #12834). The overview is in `FormCThermalInsertion.lean`. No instance, no axiom,
nothing wired, no measured value.

Archimedean step: T2 insertion_eq_mu1_deltaB3
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCThermalInsertion

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCMellinOrder (planeNorm plane_linear thermalWinding_power deltaB3_eq_plane_linear)
open QOU.Archimedean.FormCTwoLoopStructure (mu1 formCc2)

/-- **The second-loop insertion is `μ₁ · Δ_{B₃}` exactly.** The plane free-energy shift shared
over the `g = 4` cycles. -/
theorem insertion_eq_mu1_deltaB3 {q : ℝ} (hq : 0 < q) :
    ((1 / (2 * π) ^ 2) * ∑' n : ℕ, (1 / ((n + 1 : ℕ) : ℝ)) * ∫ p : ℝ × ℝ,
        (exp (-(((n + 1 : ℕ) : ℝ) * planeNorm p)) -
          exp (-(((n + 1 : ℕ) : ℝ) * (planeNorm p + 2 * Real.log q))))) / (cycleCount : ℝ) = mu1 * deltaB3 q := by
  rw [planeFreeEnergyShift_eq hq]
  unfold cycleCount mu1
  have hπ : π ≠ 0 := pi_pos.ne'
  field_simp
  ring

end FormCThermalInsertion
end QOU.Archimedean
