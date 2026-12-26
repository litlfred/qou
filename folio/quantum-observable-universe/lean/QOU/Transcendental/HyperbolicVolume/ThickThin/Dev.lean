import QOU.Core.HyperbolicVolume.SL2Commute
import QOU.Transcendental.HyperbolicVolume.Cusped.CoshDist
import QOU.Transcendental.HyperbolicVolume.Straightening.HypSmulH
import QOU.Transcendental.HyperbolicVolume.Moebius.DistSmulH

/-!
# How far an isometry is from the identity at a point

For `g ∈ SL₂(ℂ)` and `y ∈ H³` let `dev g y = 2 cosh d(y, g y) + 2 - 2 Re tr g`. At the point `(0, 1)` this is the
sum of the squares of the entries of `g - 1` (`dev_basePt`). It is invariant under conjugation, so at every point
it is this sum for a conjugate of `g`.

Archimedean step: T3 dev_smulH
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- The distance of `g` from the identity at the point `y`. -/
def dev (g : SL2) (y : H3) : ℝ := 2 * Real.cosh (dist y (smulH g y)) + 2 - 2 * (trE (ent g)).re

/-- **The deviation is invariant under conjugation.** -/
theorem dev_smulH (h g : SL2) (y : H3) : dev (h * g * h⁻¹) (smulH h y) = dev g y := by
  have : smulH (h * g * h⁻¹) (smulH h y) = smulH h (smulH g y) := by
    rw [← smulH_mul, ← smulH_mul, inv_mul_cancel_right]
  rw [dev, dev, this, dist_smulH, trE_conj]

end QOU.HyperbolicVolume
