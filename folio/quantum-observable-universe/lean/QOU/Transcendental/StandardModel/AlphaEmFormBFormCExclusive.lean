/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.AlphaEmFormBFormCAlgebra
import QOU.Transcendental.StandardModel.AlphaEmFormCDefectPositivity
import QOU.Transcendental.StandardModel.AlphaEmFormBIsZeroDefectFormC
import QOU.Transcendental.StandardModel.AlphaEmFormBQedTwoLoopComparison
import QOU.StandardModel.AlphaEmConditionalReduction
import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent

/-!
# Form B and Form C of `α_EM` cannot both hold

Audit of the two fine-structure statements `def:em-coupling-form-b-additive` (Form B, a definition since 2027-01-01) and
`conj:alpha-em-two-loop-bloch-schwinger` (Form C), 2026-12-04 (thread "Test the EM and mass
conjectures"; `docs/audits/2026-12-04-em-mass-conjecture-tests.md`).

This module holds the one archimedean statement; the rest moved out (issue #12311):

* `deltaB3_pos` (`AlphaEmFormCDefectPositivity`): for `q > 1` the weight-three defect
  `deltaB3 q = ζ(3) − Li₃(q⁻²)` (`AlphaEmFormCConditionalContent`, which also pins the paper's
  Form C as `FormCPinned`) is strictly positive.
* `formC_class_zero_of_formB` (`AlphaEmFormBIsZeroDefectFormC`): the unpinned carrier
  `AlphaEmTwoLoopBlochSchwingerClass q δ α` at `δ = 0` is Form B, so only the pinned form
  separates the two conjectures.
* `twoLoop_coeff_unique`, the positivity of the coefficient and the `q = 1` identities are
  generic field algebra in `QOU.Core.AlphaEmFormBFormCAlgebra` (`coeff_unique`,
  `zero_ne_mul_pos`, `period_eq_two`); the QED comparison `habiroNorm_one_ne_qed_two_loop`
  is in `AlphaEmFormBQedTwoLoopComparison`.
* `formB_formC_exclusive`: no `(q, α)` satisfies Form B and the pinned Form C together. The two
  are rival statements about the same number, not a refinement of one by the other.

No empirical value enters any statement or proof.
-/

set_option autoImplicit false

namespace QOU.Transcendental.StandardModel.AlphaEmFormBFormCExclusive

open QOU.Archimedean (firstBetti)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent
  (deltaB3 deltaB3_summable deltaB3_term_nonneg FormCPinned)
open QOU.StandardModel.AlphaEmConditionalReduction
open QOU.Core.AlphaEmFormBFormCAlgebra (coeff_unique zero_ne_mul_pos)

/-- **Form B and Form C are mutually exclusive.** No `(q, α)` satisfies both the additive
Form-B assembly and the pinned two-loop Bloch–Schwinger fixed point. -/
theorem formB_formC_exclusive (q μ₁ a₀ α : ℝ) [inst : FormBMinimalKernelClass q μ₁ a₀ α]
    (hC : FormCPinned q α) : False := by
  have hB := (formBMinimalKernel_imp_twoLoopZeroFixedPoint q μ₁ a₀ α).1
  have hq : 1 < q := inst.one_lt_q
  have hB' := hB
  have hC' := hC.two_loop_self_consistent
  unfold IsTwoLoopBringFixedPoint at hB' hC'
  have heq : (0 : ℝ) = habiroNorm q * (deltaB3 q / (Real.pi * firstBetti 4)) :=
    coeff_unique inst.alpha_pos.ne' hB' hC'
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hH : 0 < habiroNorm q := by unfold habiroNorm; positivity
  have hD : 0 < deltaB3 q := deltaB3_pos hq
  have hB4 : (0 : ℝ) < firstBetti 4 := by unfold firstBetti; norm_num
  have hx : 0 < deltaB3 q / (Real.pi * firstBetti 4) := by
    have := Real.pi_pos
    positivity
  exact zero_ne_mul_pos hH hx heq

end QOU.Transcendental.StandardModel.AlphaEmFormBFormCExclusive
