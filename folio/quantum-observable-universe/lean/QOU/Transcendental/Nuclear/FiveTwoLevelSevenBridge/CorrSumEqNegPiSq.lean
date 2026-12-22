import QOU.Transcendental.Nuclear.FiveTwoLevelSevenBridge
import QOU.Transcendental.Nuclear.FiveTwoLevelSevenBridge.CorrOfNegRoot
import QOU.Transcendental.Nuclear.FiveTwoTransport
import QOU.Core.FiveTwoLevelSevenBridge

/-!
# `FiveTwoLevelSevenBridge`, step 6 of 6: `corr_sum_eq_neg_pi_sq`

Split from `QOU.Transcendental.Nuclear.FiveTwoLevelSevenBridge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 corr_sum_eq_neg_pi_sq
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex

/-! ### 3. The bridge -/

/-- **`Σⱼ corr yⱼ = −π²`.**

One positive root contributes `−π²`, two negative roots contribute nothing. That
is the entire gap between `Σⱼ Re V(−1, yⱼ)` and the proved
`Σⱼ Re[2L(−yⱼ) + L(yⱼ)] = π²/2`, and it makes `S(π) = π²/2 − π² = −π²/2`. -/
theorem corr_sum_eq_neg_pi_sq {y₁ y₂ y₃ : ℝ}
    (h₁ : y₁ ^ 3 + 2 * y₁ ^ 2 - y₁ - 1 = 0)
    (h₂ : y₂ ^ 3 + 2 * y₂ ^ 2 - y₂ - 1 = 0)
    (h₃ : y₃ ^ 3 + 2 * y₃ ^ 2 - y₃ - 1 = 0)
    (hp : 0 < y₁) (hp' : y₁ < 1) (hn₂ : y₂ < 0) (hn₃ : y₃ < 0)
    (hne₂ : 1 + y₂ ≠ 0) (hne₃ : 1 + y₃ ≠ 0) :
    corr y₁ + corr y₂ + corr y₃ = -π ^ 2 := by
  rw [corr_of_pos_root h₁ hp hp', corr_of_neg_root h₂ hn₂ hne₂,
    corr_of_neg_root h₃ hn₃ hne₃]
  ring
end QOU.QBeta.FiveTwoDeformedSaddle
