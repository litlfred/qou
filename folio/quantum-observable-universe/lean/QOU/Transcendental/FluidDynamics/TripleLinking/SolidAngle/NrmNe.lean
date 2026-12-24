import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.Defs

/-!
# The solid angle form along a map: `nrm_ne`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle`.

Archimedean step: T2 `nrm_ne`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

variable {L : Type*} [NormedAddCommGroup L] [NormedSpace ℝ L]

lemma nrm_ne {z : E3} (hz : z ≠ 0) : nrm z ≠ 0 := fun h => hz ((WithLp.toLp_eq_zero 2).1 (norm_eq_zero.1 h))

end QOU.TripleLinking
