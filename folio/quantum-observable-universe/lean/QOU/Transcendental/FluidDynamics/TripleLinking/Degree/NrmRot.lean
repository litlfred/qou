import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.DotFSelf

/-!
# The degrees of the characteristic map of a three-component link: `nrm_rot`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Degree`.

Archimedean step: T2 `nrm_rot`

-- Ref: [dgkmsv2009] Theorem A, first statement, and §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma nrm_rot (p : S3) (w : E3) : nrm (rotL p w) = nrm w := by
  rw [← sq_eq_sq₀ (nrm_nonneg _) (nrm_nonneg _), nrm_sq, nrm_sq]
  exact (rot_dot _ _ _).trans (by rw [dotF_self, one_pow, one_mul])

end QOU.TripleLinking
