import QOU.Transcendental.MathlibExt.Polylog.FiveTerm.LiTwoFiveTermPrime
import QOU.Transcendental.MathlibExt.Polylog.FiveTerm
import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.ExtendedSum

/-!
# `FiveTerm`, step 3 of 3: `rogersL_fiveTerm_add`

Split from `QOU.Transcendental.MathlibExt.Polylog.FiveTerm` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `FiveTerm.lean`, which holds step 1.

Archimedean step: T3 rogersL_fiveTerm_add
-/

namespace Polylog.FiveTerm
open QPochhammer DilogReflection FiveTwoRogersReflection
open FiveTwoAbelFiveTerm
variable {x y : ℝ}

/-- **Five-term relation, Rogers form, restated for reference.** For `0 < x, y < 1`,
with `L(t) = Li₂(t) + ½ log t · log(1−t)`:
`L(x) + L(y) = L(xy) + L(x(1−y)/(1−xy)) + L(y(1−x)/(1−xy))`. -/
theorem rogersL_fiveTerm_add (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1) :
    rogersL x + rogersL y
      = rogersL (x * y) + rogersL (x * (1 - y) / (1 - x * y))
        + rogersL (y * (1 - x) / (1 - x * y)) := by
  linear_combination rogersL_fiveTerm hx0 hx1 hy0 hy1

end Polylog.FiveTerm
