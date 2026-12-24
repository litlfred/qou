import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.SelfDotPos

/-!
# The solid angle form along a map: `hasFDerivAt_nrm`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle`.

Archimedean step: T2 `hasFDerivAt_nrm`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

variable {L : Type*} [NormedAddCommGroup L] [NormedSpace ℝ L]

lemma hasFDerivAt_nrm {z : E3} (hz : z ≠ 0) : HasFDerivAt nrm ((nrm z)⁻¹ • dotL z) z := by
  have e : nrm = fun w => √(w ⬝ᵥ w) := funext fun w => by rw [← nrm_sq, Real.sqrt_sq (nrm_nonneg w)]
  have h0 : z ⬝ᵥ z ≠ 0 := (self_dot_pos hz).ne'
  have h1 : HasFDerivAt (fun w : E3 => w ⬝ᵥ w) (dotL z + dotL.flip z) z := by
    have := (dotL.hasFDerivAt (x := z)).clm_apply (hasFDerivAt_id z)
    refine this.congr_fderiv ?_
    ext w; simp
  have h2 := h1.sqrt h0
  rw [e]
  refine h2.congr_fderiv ?_
  ext w
  have e3 : dotL w z = dotL z w := dotProduct_comm w z
  simp only [ContinuousLinearMap.smul_apply, ContinuousLinearMap.add_apply, ContinuousLinearMap.flip_apply, e3, smul_eq_mul]
  field_simp; ring

end QOU.TripleLinking
