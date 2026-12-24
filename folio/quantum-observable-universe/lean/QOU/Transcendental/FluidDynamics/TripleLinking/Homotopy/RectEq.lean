import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.Defs

/-!
# The degree integral of a map of a torus is a homotopy invariant: `rect_eq`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy`.

Archimedean step: T2 `rect_eq`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics.S3

namespace QOU.TripleLinking

lemma rect_eq (a b : ℝ) : volume.restrict (Ioc 0 a ×ˢ Ioc 0 b) = rectMeas a b := (Measure.prod_restrict _ _).symm

end QOU.TripleLinking
