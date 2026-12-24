import QOU.Transcendental.MassTheory.FormCThermalInsertion.MatsubaraEqPlaneLinear

/-!
# `FormCThermalInsertion`, step 7 of 8: `insertion_of_modularField`

Bean `qou-l4t2`. Audit `docs/audits/2026-12-11-formc-thermal-insertion.md`. One archimedean step
per module (issue #12834). The overview is in `FormCThermalInsertion.lean`. No instance, no axiom,
nothing wired, no measured value.

Archimedean step: T2 insertion_of_modularField
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCThermalInsertion

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCMellinOrder (planeNorm plane_linear thermalWinding_power deltaB3_eq_plane_linear)
open QOU.Archimedean.FormCTwoLoopStructure (mu1 formCc2)

/-- **Named open step (T1 + T2), no instance.** The Form C second-loop insertion at `q` is the
modular (`β = 1`) free-energy shift of a massless plane field with fugacity `q⁻²` on the occupation
number, shared over the `g` cycles. -/
class ThermalInsertionIsModularField (insertion : ℝ → ℝ) : Prop where
  eq_plane : ∀ q : ℝ, 0 < q →
    insertion q = ((1 / (2 * π) ^ 2) * ∑' n : ℕ, (1 / ((n + 1 : ℕ) : ℝ)) * ∫ p : ℝ × ℝ,
        (exp (-(((n + 1 : ℕ) : ℝ) * planeNorm p)) -
          exp (-(((n + 1 : ℕ) : ℝ) * (planeNorm p + 2 * Real.log q))))) / (cycleCount : ℝ)

/-- Under the named step, the insertion is `μ₁ · Δ_{B₃}`. -/
theorem insertion_of_modularField (insertion : ℝ → ℝ)
    [h : ThermalInsertionIsModularField insertion] {q : ℝ} (hq : 0 < q) :
    insertion q = mu1 * deltaB3 q := by
  rw [h.eq_plane q hq, insertion_eq_mu1_deltaB3 hq]

end FormCThermalInsertion
end QOU.Archimedean
