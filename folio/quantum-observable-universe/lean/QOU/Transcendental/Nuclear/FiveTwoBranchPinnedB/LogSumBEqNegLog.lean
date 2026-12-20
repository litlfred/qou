import QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB.EqNegLogOfBranchIntEqZero
import QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB

/-!
# `FiveTwoBranchPinnedB`, step 8 of 8: `logSumB_eq_neg_log`

Split from `QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 logSumB_eq_neg_log
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Real Complex

/-- **`Σⱼ log(1 − yⱼ/x) = −log x`** — the second input to `sum_dVdx_of_pinned`. -/
theorem logSumB_eq_neg_log {x : ℂ} {t : ℝ} {y₂ y₃ : ℂ} {φ : ℝ}
    (hx : x ≠ 0)
    (hc₁ : (1 : ℂ) - (t : ℂ) / x ≠ 0) (hc₂ : (1 : ℂ) - y₂ / x ≠ 0)
    (hc₃ : (1 : ℂ) - y₃ / x ≠ 0)
    (hv₁ : x * ((t : ℂ) + y₂ + y₃) = x ^ 2 + 1)
    (hv₂ : x * ((t : ℂ) * y₂ + (t : ℂ) * y₃ + y₂ * y₃) = x ^ 2 + x + 1)
    (hv₃ : (t : ℂ) * y₂ * y₃ = 1)
    (hxim : 0 < x.im) (hxnorm : x.re ^ 2 + x.im ^ 2 = 1)
    (ht0 : 0 < t) (ht1 : t < 1)
    (h2 : 0 < (y₂ / x).im) (hbig : π / 2 < φ → 0 < (y₃ / x).im)
    (hφ0 : 0 ≤ φ) (hφπ : φ < π) (hxarg : x.arg = φ) :
    Complex.log (1 - (t : ℂ) / x) + Complex.log (1 - y₂ / x) + Complex.log (1 - y₃ / x)
      = -Complex.log x := by
  refine eq_neg_log_of_branchInt_eq_zero
    (exp_logSumB_add_log_eq_one hx hc₁ hc₂ hc₃ hv₁ hv₂ hv₃) ?_
  intro k hk
  rw [im_logSum, hxarg] at hk
  exact branchInt_eq_zero_of_roots_B (t := t) (y₂ := y₂) (y₃ := y₃)
    hxim hxnorm ht0 ht1 h2 hbig hφ0 hφπ hk

end QOU.QBeta.FiveTwoDeformedSaddle
