import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.Defs

/-!
# The degrees of the characteristic map of a three-component link: `one_sub_dotF_pos`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Degree`.

Archimedean step: T2 `one_sub_dotF_pos`

-- Ref: [dgkmsv2009] Theorem A, first statement, and §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma one_sub_dotF_pos {p x : S3} (h : x ≠ p) : 0 < 1 - dotF (WithLp.ofLp p.v) (WithLp.ofLp x.v) :=
  one_sub_pos (dot4_v p) (dot4_v x) (v_ne h)

end QOU.TripleLinking
