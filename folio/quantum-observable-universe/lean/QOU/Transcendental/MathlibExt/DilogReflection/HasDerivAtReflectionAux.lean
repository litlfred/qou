import QOU.Transcendental.MathlibExt.DilogReflection.HasDerivAtLogMulLogOneSub
import QOU.Transcendental.MathlibExt.DilogReflection
import QOU.Transcendental.MathlibExt.DilogReflection.HasDerivAtLiTwo

/-! Chain step of `QOU.Transcendental.MathlibExt.DilogReflection`: `hasDerivAt_reflectionAux`. Statement and proof unchanged. -/

namespace DilogReflection
open scoped Topology
open _root_.QPochhammer
open Filter Set

/-- The reflection auxiliary `g(x) = Li₂ x + Li₂(1-x) + log x·log(1-x)` has
    zero derivative on `(0,1)`. -/
theorem hasDerivAt_reflectionAux {x : ℝ} (hx0 : 0 < x) (hx1 : x < 1) :
    HasDerivAt (fun x => LiTwo x + LiTwo (1 - x) + Real.log x * Real.log (1 - x)) 0 x := by
  have hsum := ((hasDerivAt_LiTwo hx0 hx1).add
    (hasDerivAt_LiTwo_one_sub hx0 hx1)).add (hasDerivAt_log_mul_log_one_sub hx0 hx1)
  have hval : -Real.log (1 - x) / x + Real.log x / (1 - x)
      + (Real.log (1 - x) / x - Real.log x / (1 - x)) = 0 := by ring
  rw [hval] at hsum
  exact hsum

end DilogReflection
