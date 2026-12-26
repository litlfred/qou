import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.Defs

/-!
# Pontryagin's invariant is defined modulo twice the greatest common divisor of the degrees: `qI_rotL`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass`.

Archimedean step: T2 `qI_rotL`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma qI_rotL (p : S3) (v : E3) : qI (-rotL p v) = qF p.v * qI v * star (qF p.v) := quatI_rot _ _

end QOU.TripleLinking
