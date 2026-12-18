import QOU.Transcendental.MassTheory.FormCMellinOrder
import QOU.Transcendental.MassTheory.FormCTwoLoopStructure

/-!
# `FormCThermalInsertion`, step 1 of 8: `planeFreeEnergyShift_eq`

Bean `qou-l4t2`. Audit `docs/audits/2026-12-11-formc-thermal-insertion.md`. One archimedean step
per module (issue #12834). The overview is in `FormCThermalInsertion.lean`. No instance, no axiom,
nothing wired, no measured value.

Archimedean step: T2 planeFreeEnergyShift_eq
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCThermalInsertion

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCMellinOrder (planeNorm plane_linear thermalWinding_power deltaB3_eq_plane_linear)
open QOU.Archimedean.FormCTwoLoopStructure (mu1 formCc2)

/-- The cycle count `g = 4` of the per-loop share (Betti route `μ₁ = 1/(2π g)`, `b₁ = 2g = 8`). -/
def cycleCount : ℕ := 4

/-- **The plane free-energy shift is `Δ_{B₃}(q)/(2π)`.** For `q > 0`, the Bose terms of the KMS
log-partition shift of one plane mode with energy `|p|` (modular `β = 1`, fugacity `1 → q⁻²` on
the occupation number), in the per-loop momentum measure `d²p/(2π)²`, sum to `Δ_{B₃}(q)/(2π)`. -/
theorem planeFreeEnergyShift_eq {q : ℝ} (hq : 0 < q) :
    (1 / (2 * π) ^ 2) * ∑' n : ℕ, (1 / ((n + 1 : ℕ) : ℝ)) * ∫ p : ℝ × ℝ,
        (exp (-(((n + 1 : ℕ) : ℝ) * planeNorm p)) -
          exp (-(((n + 1 : ℕ) : ℝ) * (planeNorm p + 2 * Real.log q)))) = deltaB3 q / (2 * π) := by
  rw [deltaB3_eq_plane_linear hq]
  have hπ : π ≠ 0 := pi_pos.ne'
  field_simp

end FormCThermalInsertion
end QOU.Archimedean
