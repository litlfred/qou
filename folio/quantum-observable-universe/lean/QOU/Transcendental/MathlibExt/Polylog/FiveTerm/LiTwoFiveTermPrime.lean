import QOU.Transcendental.MathlibExt.Polylog.FiveTerm
import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.ExtendedSum

/-!
# `FiveTerm`, step 2 of 3: `LiTwo_fiveTerm'`

Split from `QOU.Transcendental.MathlibExt.Polylog.FiveTerm` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `FiveTerm.lean`, which holds step 1.

Archimedean step: T2 LiTwo_fiveTerm'
-/

namespace Polylog.FiveTerm
open QPochhammer DilogReflection FiveTwoRogersReflection
open FiveTwoAbelFiveTerm
variable {x y : ℝ}

/-- **Abel's five-term relation for `Li₂`**, in the expanded-argument form.
For `0 < x, y < 1`:
`Li₂(x) + Li₂(y) − Li₂(xy) = Li₂((x−xy)/(1−xy)) + Li₂((y−xy)/(1−xy))
  + log((1−x)/(1−xy)) · log((1−y)/(1−xy))`. -/
theorem LiTwo_fiveTerm' (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1) :
    LiTwo x + LiTwo y - LiTwo (x * y)
      = LiTwo ((x - x * y) / (1 - x * y)) + LiTwo ((y - x * y) / (1 - x * y))
        + Real.log ((1 - x) / (1 - x * y)) * Real.log ((1 - y) / (1 - x * y)) := by
  rw [show x - x * y = x * (1 - y) by ring, show y - x * y = y * (1 - x) by ring]
  exact LiTwo_fiveTerm hx0 hx1 hy0 hy1

end Polylog.FiveTerm
