/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.StandardModel.AlphaEmConditionalReduction
import QOU.Transcendental.MassTheory.AlphaEmTwoLoopBlochSchwinger

/-!
# Form B is the `δ = 0` case of the unpinned Form C carrier

Split out of `AlphaEmFormBFormCExclusive` by the per-theorem strangler (issue #12311). The
unpinned carrier `AlphaEmTwoLoopBlochSchwingerClass q δ α` at `δ = 0` is Form B, so only the
pinned form separates the two conjectures. No empirical value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.StandardModel.AlphaEmFormBFormCExclusive

open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.StandardModel.AlphaEmConditionalReduction

/-- The unpinned carrier does not separate the conjectures: Form B is its `δ = 0` case. -/
theorem formC_class_zero_of_formB (q μ₁ a₀ α : ℝ) [inst : FormBMinimalKernelClass q μ₁ a₀ α] :
    AlphaEmTwoLoopBlochSchwingerClass q 0 α := by
  refine ⟨inst.one_lt_q, le_rfl, inst.alpha_pos, ?_⟩
  have h := (formBMinimalKernel_imp_twoLoopZeroFixedPoint q μ₁ a₀ α).1
  simpa using h

end QOU.Transcendental.StandardModel.AlphaEmFormBFormCExclusive
