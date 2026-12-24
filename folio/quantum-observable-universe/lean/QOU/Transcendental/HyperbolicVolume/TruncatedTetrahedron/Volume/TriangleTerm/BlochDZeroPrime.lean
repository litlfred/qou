import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Integral
import QOU.Transcendental.HyperbolicVolume.Ideal.IVolShape
import QOU.Transcendental.MassTheory.BlochRigidity.Instance.BlochDInv

/-!
# The term of a boundary triangle: `blochD_zero'`

A step of `TriangleTerm.lean`.

Archimedean step: T3 blochD_zero'
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

theorem blochD_zero' : blochD 0 = 0 := by
  have := blochD_inv (z := 0)
  rw [inv_zero] at this
  linarith

end QOU.HyperbolicVolume.TruncatedTetrahedron
