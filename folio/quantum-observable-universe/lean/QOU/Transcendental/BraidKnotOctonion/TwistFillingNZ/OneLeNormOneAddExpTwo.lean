import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.NormExpSubOneLe

/-!
# `TwistFillingNZ`, step 3 of 17: `one_le_norm_one_add_exp_two`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TwistFillingNZ.lean`.

Archimedean step: T3 one_le_norm_one_add_exp_two
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

theorem one_le_norm_one_add_exp_two {y : ℂ} (hy : ‖y‖ ≤ 1 / 4) : 1 ≤ ‖1 + exp (2 * y)‖ := by
  have h2 : ‖2 * y‖ ≤ 1 := by rw [norm_mul]; simp; linarith
  have h := norm_exp_sub_one_le h2
  have hn : ‖2 * y‖ = 2 * ‖y‖ := by rw [norm_mul]; simp
  have e : (1 : ℂ) + exp (2 * y) = 2 + (exp (2 * y) - 1) := by ring
  rw [e]
  have := norm_sub_norm_le (2 : ℂ) (-(exp (2 * y) - 1))
  simp only [sub_neg_eq_add, norm_neg] at this
  have h22 : ‖(2 : ℂ)‖ = 2 := by simp
  rw [h22] at this
  linarith

end QOU.Transcendental.TwistFillingNZ
