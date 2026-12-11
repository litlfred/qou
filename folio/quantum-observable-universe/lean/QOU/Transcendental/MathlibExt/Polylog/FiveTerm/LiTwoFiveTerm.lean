import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm

/-!
# `LiTwo_fiveTerm`

One link of `QOU.Transcendental.MathlibExt.Polylog.FiveTerm`:
The dilogarithm five-term (Abel) relation for `Li₂`, on the unit square.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 LiTwo_fiveTerm
-/

namespace Polylog.FiveTerm

open QPochhammer DilogReflection FiveTwoRogersReflection
open FiveTwoAbelFiveTerm

variable {x y : ℝ}

/-- **Abel's five-term relation for `Li₂`** (Zagier's form, factored arguments).
For `0 < x, y < 1`:
`Li₂(x) + Li₂(y) − Li₂(xy) = Li₂(x(1−y)/(1−xy)) + Li₂(y(1−x)/(1−xy))
  + log((1−x)/(1−xy)) · log((1−y)/(1−xy))`. -/
theorem LiTwo_fiveTerm (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1) :
    LiTwo x + LiTwo y - LiTwo (x * y)
      = LiTwo (x * (1 - y) / (1 - x * y)) + LiTwo (y * (1 - x) / (1 - x * y))
        + Real.log ((1 - x) / (1 - x * y)) * Real.log ((1 - y) / (1 - x * y)) := by
  have hd := one_sub_mul_pos hx0 hx1 hy0 hy1
  have h := rogersL_fiveTerm hx0 hx1 hy0 hy1
  unfold rogersL at h
  rw [log_inner_left hx0 hx1 hy0 hy1, log_one_sub_inner_left hx0 hx1 hy0 hy1,
    log_inner_right hx0 hx1 hy0 hy1, log_one_sub_inner_right hx0 hx1 hy0 hy1,
    Real.log_mul (ne_of_gt hx0) (ne_of_gt hy0)] at h
  rw [Real.log_div (by linarith) (ne_of_gt hd), Real.log_div (by linarith) (ne_of_gt hd)]
  linear_combination h

end Polylog.FiveTerm
