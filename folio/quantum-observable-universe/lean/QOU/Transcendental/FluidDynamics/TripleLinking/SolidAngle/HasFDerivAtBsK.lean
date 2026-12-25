import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.HasFDerivAtNrm
import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.NrmNe

/-!
# The solid angle form along a map: `hasFDerivAt_bsK`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle`.

Archimedean step: T2 `hasFDerivAt_bsK`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

variable {L : Type*} [NormedAddCommGroup L] [NormedSpace ℝ L]

lemma hasFDerivAt_bsK {z : E3} (hz : z ≠ 0) : HasFDerivAt bsK (((4 * π)⁻¹ * (nrm z)⁻¹ ^ 3) • ContinuousLinearMap.id ℝ E3 +
    ((-3 * (4 * π)⁻¹ * (nrm z)⁻¹ ^ 5) • dotL z).smulRight z) z := by
  have h0 := nrm_ne hz
  have h1 := (((hasDerivAt_inv h0).pow 3).comp_hasFDerivAt z (hasFDerivAt_nrm hz)).const_mul (4 * π)⁻¹
  refine (h1.smul (hasFDerivAt_id z)).congr_fderiv ?_
  ext w i
  simp
  field_simp
  simp

end QOU.TripleLinking
