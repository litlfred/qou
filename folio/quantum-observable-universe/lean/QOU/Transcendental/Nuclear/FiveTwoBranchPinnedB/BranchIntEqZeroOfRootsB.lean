import QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB.SumWindowB
import QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB

/-!
# `FiveTwoBranchPinnedB`, step 5 of 8: `branchInt_eq_zero_of_roots_B`

Split from `QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 branchInt_eq_zero_of_roots_B
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Real Complex

/-- **The second branch integer vanishes.** -/
theorem branchInt_eq_zero_of_roots_B {x : ℂ} {t : ℝ} {y₂ y₃ : ℂ} {φ : ℝ} {k : ℤ}
    (hxim : 0 < x.im) (hxnorm : x.re ^ 2 + x.im ^ 2 = 1)
    (ht0 : 0 < t) (ht1 : t < 1)
    (h2 : 0 < (y₂ / x).im)
    (hbig : π / 2 < φ → 0 < (y₃ / x).im)
    (hφ0 : 0 ≤ φ) (hφπ : φ < π)
    (h : (1 - (t : ℂ) / x).arg + (1 - y₂ / x).arg + (1 - y₃ / x).arg = -φ + 2 * π * k) :
    k = 0 := by
  obtain ⟨h1lo, h1hi⟩ := arg_pos_real_root_div hxim hxnorm ht0 ht1
  have hneg : ∀ z : ℂ, 0 < z.im → (1 - z).arg ≤ 0 := fun z hz =>
    (Complex.arg_neg_iff.mpr (by simpa using hz)).le
  obtain ⟨hlo, hhi⟩ := sum_window_B hφ0 hφπ h1lo h1hi
    (Complex.neg_pi_lt_arg _) (hneg _ h2)
    (Complex.neg_pi_lt_arg _) (Complex.arg_le_pi _)
    (fun hb => hneg _ (hbig hb))
  exact branchInt_eq_zero_of_window (φ := -φ) hlo hhi h

end QOU.QBeta.FiveTwoDeformedSaddle
