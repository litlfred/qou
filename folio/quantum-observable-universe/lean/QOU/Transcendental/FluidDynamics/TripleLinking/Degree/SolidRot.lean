import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.DotFSelf
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.NrmRot

/-!
# The degrees of the characteristic map of a three-component link: `solid_rot`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Degree`.

Archimedean step: T2 `solid_rot`

-- Ref: [dgkmsv2009] Theorem A, first statement, and §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma solid_rot (p : S3) (z u v : E3) : solidForm (rotL p z) (rotL p u) (rotL p v) = -solidForm z u v := by
  have h : rotL p z ⬝ᵥ (rotL p u ⨯₃ rotL p v) = -(z ⬝ᵥ (u ⨯₃ v)) :=
    (rot_det _ _ _ _).trans (by rw [dotF_self]; ring)
  rw [solidForm, solidForm, bsK, bsK, smul_dotProduct, smul_dotProduct, nrm_rot, h, smul_neg]

end QOU.TripleLinking
