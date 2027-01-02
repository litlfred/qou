import QOU.Core.ConeQuadratic
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm
import QOU.Transcendental.MathlibExt.GaussLinking.CurveDeformation

/-!
# The kernels of the linking integrals as integrals over a segment: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.Core.ConeQuadratic

namespace QOU.FluidDynamics.S3

/-- The integral of `ρ(1-ρ) / |ρ A - (1-ρ) B|⁴`. -/
noncomputable def coneK (A B : E4) : ℝ :=
  ∫ ρ in (0 : ℝ)..1, ρ * (1 - ρ) / dot4 (ρ • A - (1 - ρ) • B) (ρ • A - (1 - ρ) • B) ^ 2

end QOU.FluidDynamics.S3
