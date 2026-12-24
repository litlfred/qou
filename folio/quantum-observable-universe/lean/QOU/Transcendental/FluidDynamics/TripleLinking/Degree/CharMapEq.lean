import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.ConfFEq
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.OneSubDotFPos
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.UnitVSmul

/-!
# The degrees of the characteristic map of a three-component link: `charMap_eq`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Degree`.

Archimedean step: T2 `charMap_eq`

-- Ref: [dgkmsv2009] Theorem A, first statement, and §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma charMap_eq {p y z : S3} (hy : y ≠ p) (hz : z ≠ p) : charMap p y z = unitV (rotL p (bendMap (1, stereo p y, stereo p z))) := by
  rw [charMap, confF_eq hy hz, unitV_smul (mul_pos (one_sub_dotF_pos hy) (one_sub_dotF_pos hz))]

end QOU.TripleLinking
