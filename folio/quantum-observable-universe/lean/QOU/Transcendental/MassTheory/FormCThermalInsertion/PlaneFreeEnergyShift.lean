import QOU.Transcendental.MassTheory.FormCMellinOrder
import QOU.Transcendental.MassTheory.FormCTwoLoopStructure

/-!
# `FormCThermalInsertion`, step 1 of 2: the plane free-energy shift is `Δ_{B₃}/(2π)`

Bean `qou-l4t2`. Audit `docs/audits/2026-12-11-formc-thermal-insertion.md`. The file's overview
is in `FormCThermalInsertion.lean`.

With the per-loop momentum measure `d²p/(2π)²` (one `(2π)^{−d}` per loop, Itzykson–Zuber), the
Bose terms of the KMS log-partition shift of a plane mode with energy `|p|`, fugacity moved from
`1` to `q⁻²`, sum to exactly `Δ_{B₃}(q)/(2π)`. Dividing by the cycle count `g = 4` gives
`μ₁ · Δ_{B₃}(q)` with no leftover factor. No instance, no axiom, nothing wired, no measured value.

Archimedean step: T2 planeFreeEnergyShift_eq
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCThermalInsertion

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCMellinOrder (planeNorm deltaB3_eq_plane_linear)
open QOU.Archimedean.FormCTwoLoopStructure (mu1 formCc2)

/-- The KMS free-energy shift density of one plane mode per momentum `p ∈ ℝ²`, energy `|p|`
(modular `β = 1`), when the fugacity on the occupation number moves from `1` to `q⁻²`, in the
per-loop momentum measure `d²p/(2π)²`. Termwise form of
`∫ d²p/(2π)² [log(1 − q⁻² e^{−|p|}) − log(1 − e^{−|p|})]` (Bose index `n + 1`). -/
noncomputable def planeFreeEnergyShift (q : ℝ) : ℝ :=
  (1 / (2 * π) ^ 2) * ∑' n : ℕ, (1 / ((n + 1 : ℕ) : ℝ)) * ∫ p : ℝ × ℝ,
      (exp (-(((n + 1 : ℕ) : ℝ) * planeNorm p)) -
        exp (-(((n + 1 : ℕ) : ℝ) * (planeNorm p + 2 * Real.log q))))

/-- **The plane free-energy shift is `Δ_{B₃}(q)/(2π)`.** For `q > 0`. -/
theorem planeFreeEnergyShift_eq {q : ℝ} (hq : 0 < q) :
    planeFreeEnergyShift q = deltaB3 q / (2 * π) := by
  unfold planeFreeEnergyShift
  rw [deltaB3_eq_plane_linear hq]
  have hπ : π ≠ 0 := pi_pos.ne'
  field_simp

/-- The cycle count `g = 4` of the per-loop share (Betti route `μ₁ = 1/(2π g)`, `b₁ = 2g = 8`). -/
def cycleCount : ℕ := 4

/-- **The per-loop measure gives the `1/(2π)` of `μ₁`.** The momentum measure `(2π)^{−2}` times
the angular `2π` of the plane is `g · μ₁`. -/
theorem perLoop_measure_angle : (1 / (2 * π) ^ 2) * (2 * π) = (cycleCount : ℝ) * mu1 := by
  unfold cycleCount mu1
  have hπ : π ≠ 0 := pi_pos.ne'
  field_simp
  norm_num

/-- **The second-loop insertion is `μ₁ · Δ_{B₃}` exactly.** The plane free-energy shift shared
over the `g = 4` cycles. -/
theorem insertion_eq_mu1_deltaB3 {q : ℝ} (hq : 0 < q) :
    planeFreeEnergyShift q / (cycleCount : ℝ) = mu1 * deltaB3 q := by
  rw [planeFreeEnergyShift_eq hq]
  unfold cycleCount mu1
  have hπ : π ≠ 0 := pi_pos.ne'
  field_simp
  norm_num
  ring

/-- **Form C's `c₂` is `[2]_q · μ₁` times the insertion.** For `q > 0`. -/
theorem formCc2_eq_rate_mu1_insertion {q : ℝ} (hq : 0 < q) :
    formCc2 q = (q + q⁻¹) * mu1 * (planeFreeEnergyShift q / (cycleCount : ℝ)) := by
  rw [insertion_eq_mu1_deltaB3 hq]
  unfold formCc2
  ring

end FormCThermalInsertion
end QOU.Archimedean
