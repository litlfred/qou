import QOU.Transcendental.MassTheory.FormCThermalInsertion.MatsubaraWindingD3

/-!
# `FormCThermalInsertion`, step 6 of 8: `matsubara_eq_plane_linear`

Bean `qou-l4t2`. Audit `docs/audits/2026-12-11-formc-thermal-insertion.md`. One archimedean step
per module (issue #12834). The overview is in `FormCThermalInsertion.lean`. No instance, no axiom,
nothing wired, no measured value.

Archimedean step: T3 matsubara_eq_plane_linear
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCThermalInsertion

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCMellinOrder (planeNorm plane_linear thermalWinding_power deltaB3_eq_plane_linear)
open QOU.Archimedean.FormCTwoLoopStructure (mu1 formCc2)

/-- **(a) = (b1): the `D = 3` winding term is the plane term with linear energy.** For `n > 0`,
the winding-`n` term of the Clause-A heat kernel on `S¹ × ℝ²` equals
`(2π)^{−2} · n⁻¹ · ∫_{ℝ²} e^{−n|p|} dp`. -/
theorem matsubara_eq_plane_linear {n : ℝ} (hn : 0 < n) :
    ∫ s in Ioi (0 : ℝ), (4 * π * s) ^ (-((3 : ℝ) / 2)) * exp (-((n * 1) ^ 2 / (4 * s))) / s =
      (1 / (2 * π) ^ 2) * (1 / n) * ∫ p : ℝ × ℝ, exp (-(n * planeNorm p)) := by
  rw [matsubara_winding_D3 hn, plane_linear hn]
  have hπ : π ≠ 0 := pi_pos.ne'
  have hn' : n ≠ 0 := hn.ne'
  field_simp

end FormCThermalInsertion
end QOU.Archimedean
