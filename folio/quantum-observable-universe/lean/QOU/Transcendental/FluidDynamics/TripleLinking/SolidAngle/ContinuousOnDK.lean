import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.ContDiffOnBsK
import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.Defs

/-!
# The solid angle form along a map: `continuousOn_dK`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle`.

Archimedean step: T2 `continuousOn_dK`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

variable {L : Type*} [NormedAddCommGroup L] [NormedSpace ℝ L]

lemma continuousOn_dK : ContinuousOn dK {z : E3 | z ≠ 0} :=
  contDiffOn_bsK.continuousOn_fderiv_of_isOpen isOpen_ne le_rfl

end QOU.TripleLinking
