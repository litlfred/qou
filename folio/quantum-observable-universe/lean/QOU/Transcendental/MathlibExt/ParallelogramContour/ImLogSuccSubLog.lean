import QOU.Transcendental.MathlibExt.ParallelogramContour.EdgeIntegralInvSubEqLogSub
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# `ParallelogramContour`, step 4 of 5: `im_log_succ_sub_log`

Split from `QOU.Transcendental.MathlibExt.ParallelogramContour` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 im_log_succ_sub_log
-/

open Complex
open MeasureTheory
noncomputable section

/-- For `u` off the real axis, `Im (log (u+1) − log u) = arg ((u+1)/u)`. -/
theorem im_log_succ_sub_log {u : ℂ} (h : u.im ≠ 0) :
    (log (u + 1) - log u).im = arg ((u + 1) / u) := by
  have hu : u ≠ 0 := fun h0 => h (by simp [h0])
  have hu1 : u + 1 ≠ 0 := fun h0 => h (by have := congrArg Complex.im h0; simpa using this)
  rw [sub_im, log_im, log_im]
  have hrange : -Real.pi < arg (u + 1) - arg u ∧ arg (u + 1) - arg u ≤ Real.pi := by
    have h1im : (u + 1).im = u.im := by simp
    rcases lt_or_gt_of_ne h with hneg | hpos
    · have a1 := arg_neg_iff.mpr hneg
      have a2 := arg_neg_iff.mpr (h1im ▸ hneg)
      have b1 := neg_pi_lt_arg u
      have b2 := neg_pi_lt_arg (u + 1)
      constructor <;> linarith
    · have a1 := arg_nonneg_iff.mpr hpos.le
      have a2 := arg_nonneg_iff.mpr (h1im ▸ hpos.le)
      have b1 := arg_lt_pi_iff.mpr (Or.inr h)
      have b2 := arg_lt_pi_iff.mpr (Or.inr (h1im ▸ h))
      constructor <;> linarith
  rw [← Real.Angle.toReal_coe_eq_self_iff.mpr hrange,
    ← Real.Angle.toReal_coe_eq_self_iff.mpr ⟨neg_pi_lt_arg ((u + 1) / u), arg_le_pi _⟩,
    Real.Angle.coe_sub, arg_div_coe_angle hu1 hu]
end
