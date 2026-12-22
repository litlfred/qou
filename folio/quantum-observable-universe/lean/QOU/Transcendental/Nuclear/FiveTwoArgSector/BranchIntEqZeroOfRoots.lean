import QOU.Transcendental.Nuclear.FiveTwoArgSector.ArgNonnegOfImNonpos
import QOU.Transcendental.Nuclear.FiveTwoArgSector

/-!
# `FiveTwoArgSector`, step 6 of 6: `branchInt_eq_zero_of_roots`

Split from `QOU.Transcendental.Nuclear.FiveTwoArgSector` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 branchInt_eq_zero_of_roots
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Real Complex

/-- **The pinning, with the sector hypotheses discharged from the root data.**

`t` is the positive real root, `y₂` and `y₃` the other two. Only two facts about
them are used: `y₃` is pushed into the closed lower half plane by `x`, and — when
`φ > π/2` — so is `y₂`. -/
theorem branchInt_eq_zero_of_roots {x : ℂ} {t : ℝ} {y₂ y₃ : ℂ} {φ : ℝ} {k : ℤ}
    (hxim : 0 < x.im) (hxnorm : x.re ^ 2 + x.im ^ 2 = 1)
    (ht0 : 0 < t) (ht1 : t < 1)
    (h3 : (x * y₃).im ≤ 0)
    (hbig : π / 2 < φ → (x * y₂).im ≤ 0)
    (hφ0 : 0 ≤ φ) (hφπ : φ < π)
    (h : (1 - (t : ℂ) * x).arg + (1 - x * y₂).arg + (1 - x * y₃).arg = φ + 2 * π * k) :
    k = 0 := by
  obtain ⟨h1lo, h1hi⟩ := arg_pos_real_root hxim hxnorm ht0 ht1
  exact branchInt_eq_zero_of_sector hφ0 hφπ h1lo h1hi
    (Complex.neg_pi_lt_arg _) (Complex.arg_le_pi _)
    (arg_nonneg_of_im_nonpos h3) (Complex.arg_le_pi _)
    (fun hb => arg_nonneg_of_im_nonpos (hbig hb)) h

end QOU.QBeta.FiveTwoDeformedSaddle
