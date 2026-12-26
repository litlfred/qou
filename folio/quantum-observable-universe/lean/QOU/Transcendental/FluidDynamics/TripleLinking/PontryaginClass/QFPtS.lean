import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.Structure

/-!
# Pontryagin's invariant is defined modulo twice the greatest common divisor of the degrees: `qF_ptS`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass`.

Archimedean step: T2 `qF_ptS`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma qF_ptS (q : ℍ[ℝ]) (h : ‖q‖ = 1) : qF (ptS q h).v = q := rfl

end QOU.TripleLinking
