import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.HasFDerivAtBsK
import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.NrmNe

/-!
# The solid angle form along a map: `dK_cyc`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle`.

Archimedean step: T2 `dK_cyc`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

variable {L : Type*} [NormedAddCommGroup L] [NormedSpace ℝ L]

/-- The field `bsK` is divergence-free: the solid angle form is closed. -/
lemma dK_cyc {z : E3} (hz : z ≠ 0) (u v w : E3) :
    dK z u ⬝ᵥ (v ⨯₃ w) + dK z v ⬝ᵥ (w ⨯₃ u) + dK z w ⬝ᵥ (u ⨯₃ v) = 0 := by
  have h0 := nrm_ne hz
  have e := nrm_sq z
  have e2 : (nrm z)⁻¹ ^ 5 * (z ⬝ᵥ z) = (nrm z)⁻¹ ^ 3 := by rw [← e]; field_simp
  have e4 : ∀ a b : E3, dotL a b = a ⬝ᵥ b := fun _ _ => rfl
  simp only [dK, (hasFDerivAt_bsK hz).fderiv, ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply,
    ContinuousLinearMap.smulRight_apply, ContinuousLinearMap.id_apply, e4]
  generalize (nrm z)⁻¹ ^ 5 = q at *
  rw [← e2]
  simp [dotProduct, crossProduct, Fin.sum_univ_three]
  ring

end QOU.TripleLinking
