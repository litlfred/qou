import QOU.Core.FiveTwoSaddleCubic
import QOU.Nuclear.FiveTwoSaddleRoots
import QOU.Transcendental.QCalculus.ComplexRogersDilog.BranchIm
import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule
import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.ReVRealRootEqRogers
import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.ExtendedSum

/-!
# `FiveTwoComplexPentagon`, step 1 of 43: `hasDerivAt_argFour`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 hasDerivAt_argFour
-/

namespace QOU.QBeta.FiveTwoComplexPentagon

open QOU.MathlibExt _root_.FiveTwo

/-! ### The three composite arguments and their derivatives

§7h took the chain-rule factors `1`, `0`, `(y−1)/(1−xy)²`, `−y`,
`(1−y)·y/(1−xy)²` as given. Here they are proved. -/

/-- `a₄(w) = 1 − wy`, derivative `−y`. -/
theorem hasDerivAt_argFour (y x : ℂ) :
    HasDerivAt (fun w : ℂ => 1 - w * y) (-y) x := by
  have := (hasDerivAt_const x (1 : ℂ)).sub ((hasDerivAt_id x).mul_const y)
  convert this using 1 <;> first | rfl | simp

end QOU.QBeta.FiveTwoComplexPentagon
