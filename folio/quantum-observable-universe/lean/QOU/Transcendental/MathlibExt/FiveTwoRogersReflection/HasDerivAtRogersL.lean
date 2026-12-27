import QOU.Transcendental.MathlibExt.FiveTwoRogersReflection.RogersLOneSub
import QOU.Transcendental.MathlibExt.DilogReflection.LiTwoSumSubTwoLiTwoHalf
import QOU.Transcendental.MathlibExt.DilogReflection.HasDerivAtLiTwo

/-!
# `FiveTwoRogersReflection`, step 3 of 4: `hasDerivAt_rogersL`

Split from `QOU.Transcendental.MathlibExt.FiveTwoRogersReflection` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_rogersL
-/


namespace FiveTwoRogersReflection

open _root_.QPochhammer _root_.DilogReflection
open _root_.DilogReflection


/-- **The Rogers derivative**, `L'(x) = -(log(1-x)/x + log x/(1-x))/2` on `(0,1)`.

The half in the Rogers normalisation is what makes this symmetric under
`x ↦ 1 - x`, which is the analytic content of `rogersL_reflection` above and the
starting point for any proof of the five-term relation — the one input the
level-7 numerators still lack (`qou-rhyp`, `FiveTwoFiveTermArguments.lean`).

Both ingredients are already sorry-free in `QOU/Archimedean/DilogReflection.lean`;
this is a product rule and a `ring`. -/
theorem hasDerivAt_rogersL {x : ℝ} (hx0 : 0 < x) (hx1 : x < 1) :
    HasDerivAt rogersL (-(Real.log (1 - x) / x + Real.log x / (1 - x)) / 2) x := by
  have h := (hasDerivAt_LiTwo hx0 hx1).add
    ((hasDerivAt_log_mul_log_one_sub hx0 hx1).div_const 2)
  have hval : -Real.log (1 - x) / x + (Real.log (1 - x) / x - Real.log x / (1 - x)) / 2
      = -(Real.log (1 - x) / x + Real.log x / (1 - x)) / 2 := by ring
  rw [hval] at h
  exact h


end FiveTwoRogersReflection
