import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import QOU.Core.ConeQuadraticBounds
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel

/-!
# The kernels on the 3-sphere as functions of the cosine of the distance: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§4–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.Core

namespace QOU.FluidDynamics.S3

/-- `|ρ A - (1-ρ) B|²` for unit vectors with inner product `c`. -/
def den (c ρ : ℝ) : ℝ := ρ ^ 2 + (1 - ρ) ^ 2 - 2 * ρ * (1 - ρ) * c

/-- `∫₀¹ (ρ(1-ρ))ᵏ / denᵏ⁺¹ dρ`. -/
noncomputable def kInt (k : ℕ) (c : ℝ) : ℝ := ∫ ρ in (0 : ℝ)..1, (ρ * (1 - ρ)) ^ k / den c ρ ^ (k + 1)

/-- `J`. -/
noncomputable def kJ (c : ℝ) : ℝ := kInt 0 c

/-- The derivative `p` of `J`. -/
noncomputable def kP (c : ℝ) : ℝ := 2 * kInt 1 c

/-- The derivative of `p`. -/
noncomputable def kP' (c : ℝ) : ℝ := 8 * kInt 2 c

end QOU.FluidDynamics.S3
