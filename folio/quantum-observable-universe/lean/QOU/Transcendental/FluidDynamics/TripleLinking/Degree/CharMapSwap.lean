import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.Defs

/-!
# The degrees of the characteristic map of a three-component link: `charMap_swap`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Degree`.

Archimedean step: T2 `charMap_swap`

-- Ref: [dgkmsv2009] Theorem A, first statement, and §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- The characteristic map changes sign under a transposition of the points. -/
lemma charMap_swap (x y z : S3) : charMap y x z = -charMap x y z := by
  have h : confF y x z = -confF x y z := charF_swap _ _ _
  rw [charMap, charMap, unitV, unitV, h, nrm_neg, smul_neg]

end QOU.TripleLinking
