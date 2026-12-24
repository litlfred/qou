import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.Defs

/-!
# Pontryagin's invariant is defined modulo twice the greatest common divisor of the degrees: `qI_inj`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass`.

Archimedean step: T2 `qI_inj`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma qI_inj : Function.Injective qI := fun u v h => by
  have h0 := congrArg QuaternionAlgebra.imI h
  have h1 := congrArg QuaternionAlgebra.imJ h
  have h2 := congrArg QuaternionAlgebra.imK h
  ext i; fin_cases i
  · exact h0
  · exact h1
  · exact h2

end QOU.TripleLinking
