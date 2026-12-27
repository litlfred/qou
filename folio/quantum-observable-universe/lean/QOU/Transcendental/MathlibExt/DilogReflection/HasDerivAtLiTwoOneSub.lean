import QOU.Transcendental.MathlibExt.DilogReflection.TendstoLiTwoNhdsWithinLtOne
import QOU.Transcendental.MathlibExt.DilogReflection
import QOU.Transcendental.MathlibExt.DilogReflection.HasDerivAtLiTwo

/-! Chain step of `QOU.Transcendental.MathlibExt.DilogReflection`: `hasDerivAt_LiTwo_one_sub`. Statement and proof unchanged. -/

namespace DilogReflection
open scoped Topology
open _root_.QPochhammer
open Filter Set

/-- Derivative of `x ↦ Li₂(1-x)`:  `log x / (1-x)` for `0 < x < 1` (chain rule
    on Brick A). -/
theorem hasDerivAt_LiTwo_one_sub {x : ℝ} (hx0 : 0 < x) (hx1 : x < 1) :
    HasDerivAt (fun x => LiTwo (1 - x)) (Real.log x / (1 - x)) x := by
  have h1 : (0 : ℝ) < 1 - x := by linarith
  have h2 : (1 : ℝ) - x < 1 := by linarith
  have hinner : HasDerivAt (fun x : ℝ => 1 - x) (-1) x := by
    simpa using (hasDerivAt_id x).const_sub 1
  have hcomp := (hasDerivAt_LiTwo (x := 1 - x) h1 h2).comp x hinner
  have hval : (-Real.log (1 - (1 - x)) / (1 - x)) * (-1) = Real.log x / (1 - x) := by
    rw [show (1 : ℝ) - (1 - x) = x by ring]; ring
  rw [hval] at hcomp
  exact hcomp

end DilogReflection
