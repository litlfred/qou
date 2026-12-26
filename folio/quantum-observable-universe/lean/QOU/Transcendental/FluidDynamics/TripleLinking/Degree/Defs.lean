import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkingIntegrals
import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy

/-!
# The degrees of the characteristic map of a three-component link: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Degree`.

-- Ref: [dgkmsv2009] Theorem A, first statement, and §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- The map `F : Conf₃ S³ → ℝ³ ∖ {0}`. -/
def confF (x y z : S3) : E3 := charF (WithLp.ofLp x.v) (WithLp.ofLp y.v) (WithLp.ofLp z.v)

/-- The unit vector in the direction of `w`. -/
noncomputable def unitV (w : E3) : E3 := (nrm w)⁻¹ • w

/-- **The characteristic map** `Conf₃ S³ → S²`, `F / ‖F‖`. -/
noncomputable def charMap (x y z : S3) : E3 := unitV (confF x y z)

/-- `rot p` as a linear map. -/
noncomputable def rotL (p : S3) : E3 →L[ℝ] E3 := LinearMap.toContinuousLinearMap
  { toFun := rot (WithLp.ofLp p.v), map_add' := rot_add _, map_smul' := fun c v => rot_smul _ c v }

/-- The homotopy `A - B - τ A × B`. -/
def bendMap (q : ℝ × E3 × E3) : E3 := q.2.1 - q.2.2 - q.1 • (q.2.1 ⨯₃ q.2.2)

end QOU.TripleLinking
