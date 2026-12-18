import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.SchSubOne
import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.NormExpSubOneLe

/-!
# `TwistFillingNZ`, step 5 of 17: `norm_sch_sub_one_le`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TwistFillingNZ.lean`.

Archimedean step: T3 norm_sch_sub_one_le
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

/-- `|sech y − 1| ≤ 4|y|²` for `|y| ≤ 1/4`. -/
theorem norm_sch_sub_one_le {y : ℂ} (hy : ‖y‖ ≤ 1 / 4) : ‖sch y - 1‖ ≤ 4 * ‖y‖ ^ 2 := by
  have h1 := one_le_norm_one_add_exp_two hy
  have hne : 1 + exp (2 * y) ≠ 0 := by
    intro h; rw [h] at h1; simp at h1; linarith
  rw [sch_sub_one y hne, norm_div, norm_neg, norm_pow]
  have he := norm_exp_sub_one_le (by linarith : ‖y‖ ≤ 1)
  rw [div_le_iff₀ (by linarith)]
  have : ‖exp y - 1‖ ^ 2 ≤ (2 * ‖y‖) ^ 2 := by
    exact pow_le_pow_left₀ (norm_nonneg _) he 2
  nlinarith [sq_nonneg ‖y‖]

end QOU.Transcendental.TwistFillingNZ
