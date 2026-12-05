/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.PSeries
import Mathlib.Topology.Algebra.InfiniteSum.Order
import QOU.StandardModel.AlphaEmConditionalReduction
import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent

/-!
# Form B and Form C of `α_EM` cannot both hold

Audit of the two fine-structure conjectures `conj:em-coupling-form-b-additive` (Form B) and
`conj:alpha-em-two-loop-bloch-schwinger` (Form C), 2026-12-04 (thread "Test the EM and mass
conjectures"; `docs/audits/2026-12-04-em-mass-conjecture-tests.md`).

* `deltaB3_pos`: for `q > 1` the weight-three defect `deltaB3 q = ζ(3) − Li₃(q⁻²)`
  (`AlphaEmFormCConditionalContent`, which also pins the paper's Form C as `FormCPinned`) is
  strictly positive.
* `formC_class_zero_of_formB`: the unpinned carrier `AlphaEmTwoLoopBlochSchwingerClass q δ α` at
  `δ = 0` is Form B, so only the pinned form separates the two conjectures.
* `formB_formC_exclusive`: no `(q, α)` satisfies Form B and the pinned Form C together. The two
  are rival statements about the same number, not a refinement of one by the other.

No empirical value enters any statement or proof.
-/

set_option autoImplicit false

namespace QOU.Transcendental.StandardModel.AlphaEmFormBFormCExclusive

open QOU.QInteger (qIntBal)
open QOU.Archimedean (firstBetti)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent
  (deltaB3 deltaB3_summable deltaB3_term_nonneg FormCPinned)
open QOU.StandardModel.AlphaEmConditionalReduction

/-- For `q > 1` the weight-3 defect `deltaB3 q = ζ(3) − Li₃(q⁻²)` is strictly positive: its first
term is `1 − q⁻² > 0` and every term is `≥ 0`. -/
theorem deltaB3_pos {q : ℝ} (hq : 1 < q) : 0 < deltaB3 q := by
  have h0 : 0 < (1 - (q ^ 2)⁻¹ ^ (0 + 1)) / ((0 + 1 : ℕ) : ℝ) ^ 3 := by
    have hq2 : 1 < q ^ 2 := one_lt_pow₀ hq (by norm_num)
    have : (q ^ 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq2
    norm_num
    linarith
  exact (deltaB3_summable hq.le).tsum_pos (deltaB3_term_nonneg hq.le) 0 h0

/-- The unpinned carrier does not separate the conjectures: Form B is its `δ = 0` case. -/
theorem formC_class_zero_of_formB (q μ₁ a₀ α : ℝ) [inst : FormBMinimalKernelClass q μ₁ a₀ α] :
    AlphaEmTwoLoopBlochSchwingerClass q 0 α := by
  refine ⟨inst.one_lt_q, le_rfl, inst.alpha_pos, ?_⟩
  have h := (formBMinimalKernel_imp_twoLoopZeroFixedPoint q μ₁ a₀ α).1
  simpa using h

/-- Two fixed-point equations with the same tree, zero mode and loop factor but different
two-loop coefficients have no common positive root. -/
theorem twoLoop_coeff_unique {T G q c c₁ c₂ α : ℝ} (hα : 0 < α)
    (h₁ : IsTwoLoopBringFixedPoint T G q c c₁ α) (h₂ : IsTwoLoopBringFixedPoint T G q c c₂ α) :
    c₁ = c₂ := by
  unfold IsTwoLoopBringFixedPoint at h₁ h₂
  have h : (c₁ - c₂) * α ^ 2 = 0 := by linear_combination h₂ - h₁
  have hα2 : α ^ 2 ≠ 0 := pow_ne_zero 2 hα.ne'
  have := (mul_eq_zero.mp h).resolve_right hα2
  linarith

/-- **Form B and Form C are mutually exclusive.** No `(q, α)` satisfies both the additive
Form-B assembly and the pinned two-loop Bloch–Schwinger fixed point. -/
theorem formB_formC_exclusive (q μ₁ a₀ α : ℝ) [inst : FormBMinimalKernelClass q μ₁ a₀ α]
    (hC : FormCPinned q α) : False := by
  have hB := (formBMinimalKernel_imp_twoLoopZeroFixedPoint q μ₁ a₀ α).1
  have hq : 1 < q := inst.one_lt_q
  have heq := twoLoop_coeff_unique inst.alpha_pos hB hC.two_loop_self_consistent
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hH : 0 < habiroNorm q := by unfold habiroNorm; positivity
  have hD : 0 < deltaB3 q := deltaB3_pos hq
  have hB4 : (0 : ℝ) < firstBetti 4 := by unfold firstBetti; norm_num
  have hc : 0 < habiroNorm q * (deltaB3 q / (Real.pi * firstBetti 4)) := by
    have := Real.pi_pos
    positivity
  linarith

end QOU.Transcendental.StandardModel.AlphaEmFormBFormCExclusive

/-! ## Comparison with the QED β-function (2026-12-04 follow-up)

For one unit-charge Dirac fermion, QED gives `μ d(1/α)/dμ = −2/(3π) − α/(2π²) + O(α²)`. The Form B
zero mode `2/(3π)` is the one-loop coefficient. The Form B one-loop factor `H = (q + q⁻¹)/(8π)` is
not the two-loop coefficient: at `q = 1` it is `1/(4π)`, and `1/(4π) = 1/(2π²)` would force `π = 2`. -/

namespace QOU.Transcendental.StandardModel.AlphaEmFormBFormCExclusive

open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm)

/-- At `q = 1` the Form B one-loop factor is `1/(4π)`. -/
theorem habiroNorm_one : habiroNorm 1 = 1 / (4 * Real.pi) := by
  unfold habiroNorm
  have := Real.pi_pos
  field_simp
  norm_num

/-- The Form B one-loop factor at `q = 1` is not the QED two-loop β coefficient `1/(2π²)`. -/
theorem habiroNorm_one_ne_qed_two_loop : habiroNorm 1 ≠ 1 / (2 * Real.pi ^ 2) := by
  rw [habiroNorm_one]
  intro h
  have hp := Real.pi_pos
  have h3 := Real.pi_gt_three
  have : 2 * Real.pi ^ 2 = 4 * Real.pi := by
    have h4 : (4 * Real.pi) ≠ 0 := by positivity
    have h2 : (2 * Real.pi ^ 2) ≠ 0 := by positivity
    field_simp at h
    linarith
  nlinarith

end QOU.Transcendental.StandardModel.AlphaEmFormBFormCExclusive
