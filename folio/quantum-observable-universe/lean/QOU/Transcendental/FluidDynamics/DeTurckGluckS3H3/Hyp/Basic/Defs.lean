import Mathlib.Analysis.Normed.Module.Connected
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell

/-!
# The Biot–Savart integral in hyperbolic space: the properties for all fields: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

/-- The coordinates in the half-space of a point of the hyperboloid. -/
noncomputable def hyInv (Y : T3) : T3 :=
  (√(1 + ‖Y‖ ^ 2) - Y 2)⁻¹ • !₂[Y 0, Y 1, 1]

end QOU.FluidDynamics.H3
