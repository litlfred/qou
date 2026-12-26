import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.BendNe
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.ConfFEq
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.NrmRot
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.OneSubDotFPos
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.StereoInj

/-!
# The degrees of the characteristic map of a three-component link: `confF_ne`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Degree`.

Archimedean step: T2 `confF_ne`

-- Ref: [dgkmsv2009] Theorem A, first statement, and §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- The characteristic map is defined on triples of distinct points. -/
lemma confF_ne {x y z : S3} (hxy : y ≠ x) (hxz : z ≠ x) (hyz : y ≠ z) : confF x y z ≠ 0 := by
  rw [confF_eq hxy hxz]
  refine smul_ne_zero (mul_pos (one_sub_dotF_pos hxy) (one_sub_dotF_pos hxz)).ne' fun e => ?_
  have h := bend_ne 1 fun e => hyz (stereo_inj hxy hxz e)
  refine nrm_ne h ?_
  rw [← nrm_rot x, e, nrm]; simp

end QOU.TripleLinking
