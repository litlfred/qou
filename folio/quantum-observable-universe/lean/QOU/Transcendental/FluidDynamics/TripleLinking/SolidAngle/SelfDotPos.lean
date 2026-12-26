import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.NrmNe

/-!
# The solid angle form along a map: `self_dot_pos`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle`.

Archimedean step: T2 `self_dot_pos`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

variable {L : Type*} [NormedAddCommGroup L] [NormedSpace ℝ L]

lemma self_dot_pos {z : E3} (hz : z ≠ 0) : 0 < z ⬝ᵥ z := by
  rw [← nrm_sq]; exact pow_pos (lt_of_le_of_ne (nrm_nonneg z) (nrm_ne hz).symm) 2

end QOU.TripleLinking
