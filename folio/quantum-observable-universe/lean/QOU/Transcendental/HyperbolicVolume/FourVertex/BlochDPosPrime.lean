import QOU.Transcendental.HyperbolicVolume.FourVertex.ImDivEqCross

set_option autoImplicit false

/-!
# Ideal tetrahedra with four finite vertices: `blochD_pos'`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FourVertex`.

Archimedean step: T3 `blochD_pos'`
-/

open MeasureTheory Set Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

theorem blochD_pos' {z : ℂ} (hz : 0 < z.im) : 0 < blochD z := by
  rw [blochD_eq_lob hz]; exact QOU.Archimedean.BlochWignerPositive.blochWigner_lob_pos hz

end QOU.HyperbolicVolume
