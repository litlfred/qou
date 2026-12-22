import QOU.Transcendental.Nuclear.FiveTwoBranchPinned.ImLogSum
import QOU.Transcendental.Nuclear.FiveTwoRootStructure

/-!
# `FiveTwoBranchPinned`, step 4 of 4: `logSumA_eq_log`

Split from `QOU.Transcendental.Nuclear.FiveTwoBranchPinned` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 logSumA_eq_log
-/


namespace QOU.QBeta.FiveTwoDeformedSaddle

open Real Complex


/-! ### 2. The pinning, end to end -/

/-- **`Σⱼ log(1 − x·yⱼ) = log x`, from Vieta and the sector bound.**

Every hypothesis here is discharged elsewhere in this branch: the Vieta
relations hold on the curve, `t ∈ (0,1)` and the two `Im` conditions come from
`exists_pinning_data`, and `x.arg = φ` holds on the arc. This is the statement
`sum_dVdx_of_pinned` has been waiting on. -/
theorem logSumA_eq_log {x : ℂ} {t : ℝ} {y₂ y₃ : ℂ} {φ : ℝ}
    (hx : x ≠ 0)
    (hb₁ : (1 : ℂ) - x * (t : ℂ) ≠ 0) (hb₂ : (1 : ℂ) - x * y₂ ≠ 0)
    (hb₃ : (1 : ℂ) - x * y₃ ≠ 0)
    (hv₁ : x * ((t : ℂ) + y₂ + y₃) = x ^ 2 + 1)
    (hv₂ : x * ((t : ℂ) * y₂ + (t : ℂ) * y₃ + y₂ * y₃) = x ^ 2 + x + 1)
    (hv₃ : (t : ℂ) * y₂ * y₃ = 1)
    (hxim : 0 < x.im) (hxnorm : x.re ^ 2 + x.im ^ 2 = 1)
    (ht0 : 0 < t) (ht1 : t < 1)
    (h3 : (x * y₃).im ≤ 0) (hbig : π / 2 < φ → (x * y₂).im ≤ 0)
    (hφ0 : 0 ≤ φ) (hφπ : φ < π) (hxarg : x.arg = φ) :
    Complex.log (1 - x * (t : ℂ)) + Complex.log (1 - x * y₂) + Complex.log (1 - x * y₃)
      = Complex.log x := by
  refine eq_log_of_branchInt_eq_zero
    (exp_logSumA_sub_log_eq_one hx hb₁ hb₂ hb₃ hv₁ hv₂ hv₃) ?_
  intro k hk
  rw [im_logSum, hxarg, mul_comm x (t : ℂ)] at hk
  exact branchInt_eq_zero_of_roots (t := t) (y₂ := y₂) (y₃ := y₃)
    hxim hxnorm ht0 ht1 h3 hbig hφ0 hφπ hk


end QOU.QBeta.FiveTwoDeformedSaddle
