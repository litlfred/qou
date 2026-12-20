import QOU.Transcendental.MathlibExt.DilogReflection.LiTwoEqIntegralUnit
import QOU.Transcendental.MathlibExt.DilogReflection

/-! Chain step of `QOU.Transcendental.MathlibExt.DilogReflection`: `LiTwo_reflection_diff_symm`. Statement and proof unchanged. -/

namespace DilogReflection
open scoped Topology
open _root_.QPochhammer
open Filter Set

/-- **Two-point reflection difference identity**: for `x, y ∈ (0, 1)`, the difference
between `Li₂(x) + Li₂(1 − x)` and `Li₂(y) + Li₂(1 − y)` eliminates `π²/6` and equals
`log y · log(1 − y) − log x · log(1 − x)`. -/
theorem LiTwo_reflection_diff_symm (x y : ℝ)
    (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1) :
    (LiTwo x + LiTwo (1 - x)) - (LiTwo y + LiTwo (1 - y)) =
      Real.log y * Real.log (1 - y) - Real.log x * Real.log (1 - x) := by
  have hx := LiTwo_reflection' x hx0 hx1
  have hy := LiTwo_reflection' y hy0 hy1
  have hsub : (LiTwo x + LiTwo (1 - x)) - (LiTwo y + LiTwo (1 - y)) =
      (Real.pi ^ 2 / 6 - Real.log x * Real.log (1 - x)) -
        (Real.pi ^ 2 / 6 - Real.log y * Real.log (1 - y)) := by
    rw [hx, hy]
  linarith

end DilogReflection
