import Mathlib.Tactic

/-!
# `[2]_q = q + q⁻¹` is positive for `q > 0`

Moved out of `QOU.Transcendental.MassTheory.HeatKernelQDeformations` by the per-theorem
strangler (names and namespace unchanged).
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace HeatKernelQDeformations

/-- `[2]_q = q + q⁻¹` over `ℝ`. -/
noncomputable def qTwo (q : ℝ) : ℝ := q + q⁻¹

theorem qTwo_pos {q : ℝ} (hq : 0 < q) : 0 < qTwo q := by
  unfold qTwo; positivity

end HeatKernelQDeformations
end QOU.Archimedean
