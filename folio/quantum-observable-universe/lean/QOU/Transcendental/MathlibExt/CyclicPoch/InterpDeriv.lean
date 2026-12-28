import QOU.Transcendental.MathlibExt.CyclicPoch.BDiff
import QOU.Transcendental.MathlibExt.StateHeight.RadialPrimitive

/-!
# The logarithmic derivative of the interpolation is `B`

Archimedean step: T3 hasDerivAt_interp
-/

set_option autoImplicit false

namespace QOU.MathlibExt.CyclicPoch

open Complex

/-- `interp' = interp · B` on `|Re z| < 1`. -/
theorem hasDerivAt_interp {N : ℕ} (hN : N ≠ 0) {z : ℂ} (hz : -1 < z.re ∧ z.re < 1) :
    HasDerivAt (interp N) (interp N z * B N z) z := by
  have oS : IsOpen {s : ℂ | -1 < s.re ∧ s.re < 1} :=
    (isOpen_lt continuous_const continuous_re).inter (isOpen_lt continuous_re continuous_const)
  have cS : Convex ℝ {s : ℂ | -1 < s.re ∧ s.re < 1} := (convex_halfSpace_re_gt _).inter (convex_halfSpace_re_lt _)
  exact (Complex.StateHeight.hasDerivAt_radial oS (cS.starConvex (by simp)) (differentiableOn_B hN) hz).cexp

end QOU.MathlibExt.CyclicPoch
