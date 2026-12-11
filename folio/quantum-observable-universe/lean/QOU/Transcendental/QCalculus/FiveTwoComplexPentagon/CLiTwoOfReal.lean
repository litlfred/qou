import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.PentagonSumEqOfRegionOfReal

/-!
# `FiveTwoComplexPentagon`, step 19 of 43: `cLiTwo_ofReal`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T1 cLiTwo_ofReal
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo

/-! ### Pinning the constant

"Constant on the region" is only worth something once the constant is a number.
It is `π²/2`, and the corpus already has every ingredient:

* `cRogersL` at a real point of `(0,1)` **is** the corpus's real `rogersL`
  (`cRogersL_ofReal`) — the complex and real `Li₂` series are literally the same
  series, and both logarithms are real there;
* the real pentagon sum is `π²/2` (`rogersL_pentagon`), from Abel's relation
  `FiveTwoAbelFiveTerm.rogersL_fiveTerm` plus three applications of Rogers
  reflection, since `1 − (1−x)/(1−xy) = x(1−y)/(1−xy)` and its two companions
  turn the pentagon's arguments into Abel's.

So `pentagonSum_eq_pi_sq_div_two_of_region` is a **complex five-term identity**,
conditional on exactly one thing: the region. -/

section Constant

open _root_.QPochhammer FiveTwoRogersReflection FiveTwoAbelFiveTerm

/-- The complex `Li₂` series at a real argument is the real one — same series,
termwise. -/
theorem cLiTwo_ofReal (t : ℝ) : cLiTwo (t : ℂ) = ((LiTwo t : ℝ) : ℂ) := by
  unfold cLiTwo LiTwo
  rw [Complex.ofReal_tsum]
  refine tsum_congr fun k => ?_
  push_cast
  ring

end Constant
end QOU.QBeta.FiveTwoComplexPentagon
