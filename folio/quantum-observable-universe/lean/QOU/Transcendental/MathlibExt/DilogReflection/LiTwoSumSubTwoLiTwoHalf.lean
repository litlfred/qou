import QOU.Transcendental.MathlibExt.DilogReflection.LiTwoReflectionDiffSymm
import QOU.Transcendental.MathlibExt.DilogReflection

/-! Chain step of `QOU.Transcendental.MathlibExt.DilogReflection`: `LiTwo_sum_sub_two_LiTwo_half`. Statement and proof unchanged. -/

namespace DilogReflection
open scoped Topology
open _root_.QPochhammer
open Filter Set

/-- **Midpoint comparison for the reflection sum**: for any `x ∈ (0, 1)`,
`(Li₂(x) + Li₂(1 − x)) − 2 Li₂(1/2) = (log 2)² − log x · log(1 − x)`. -/
theorem LiTwo_sum_sub_two_LiTwo_half (x : ℝ) (hx0 : 0 < x) (hx1 : x < 1) :
    (LiTwo x + LiTwo (1 - x)) - 2 * LiTwo (1 / 2) =
      Real.log 2 ^ 2 - Real.log x * Real.log (1 - x) := by
  have hrefl := LiTwo_reflection' x hx0 hx1
  have hhalf := LiTwo_half
  have hrew : (LiTwo x + LiTwo (1 - x)) - 2 * LiTwo (1 / 2) =
      (Real.pi ^ 2 / 6 - Real.log x * Real.log (1 - x)) -
        2 * (Real.pi ^ 2 / 12 - Real.log 2 ^ 2 / 2) := by
    rw [hrefl, hhalf]
  linarith

end DilogReflection
