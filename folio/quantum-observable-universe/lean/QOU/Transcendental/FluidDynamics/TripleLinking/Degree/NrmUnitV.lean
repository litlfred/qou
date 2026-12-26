import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.NrmSmulPos

/-!
# The degrees of the characteristic map of a three-component link: `nrm_unitV`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Degree`.

Archimedean step: T2 `nrm_unitV`

-- Ref: [dgkmsv2009] Theorem A, first statement, and §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- The characteristic map takes values in the unit sphere. -/
lemma nrm_unitV {z : E3} (hz : z ≠ 0) : nrm (unitV z) = 1 := by
  rw [unitV, nrm_smul_pos (inv_pos.2 (lt_of_le_of_ne (nrm_nonneg z) (nrm_ne hz).symm)), inv_mul_cancel₀ (nrm_ne hz)]

end QOU.TripleLinking
