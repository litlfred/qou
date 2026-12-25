import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.Defs

/-!
# The degrees of the characteristic map of a three-component link: `nrm_smul_pos`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Degree`.

Archimedean step: T2 `nrm_smul_pos`

-- Ref: [dgkmsv2009] Theorem A, first statement, and §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma nrm_smul_pos {c : ℝ} (hc : 0 < c) (z : E3) : nrm (c • z) = c * nrm z := by
  rw [nrm, WithLp.toLp_smul, norm_smul, Real.norm_of_nonneg hc.le]; rfl

end QOU.TripleLinking
