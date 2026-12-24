import Mathlib.Analysis.Calculus.BumpFunction.Convolution
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension
import Mathlib.Analysis.Calculus.ParametricIntegral
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree

/-!
# The degree of maps into the 3-sphere is additive: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul`.

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion Convolution

namespace QOU.TripleLinking

variable {F : Type*} [NormedAddCommGroup F]

variable [NormedSpace ℝ F]

/-- The bump functions of the approximation. -/
noncomputable def bmp (n : ℕ) : ContDiffBump (0 : E3) := ⟨1 / (n + 1) / 2, 1 / (n + 1), by positivity, half_lt_self (by positivity)⟩

/-- The smooth approximations of `f`. -/
noncomputable def moll (f : E3 → F) (n : ℕ) : E3 → F := (bmp n).normed volume ⋆[ContinuousLinearMap.lsmul ℝ ℝ, volume] f

/-- The unit quaternion in the direction of `q`. -/
noncomputable def nrmQ (q : ℍ[ℝ]) : ℍ[ℝ] := ‖q‖⁻¹ • q

end QOU.TripleLinking
