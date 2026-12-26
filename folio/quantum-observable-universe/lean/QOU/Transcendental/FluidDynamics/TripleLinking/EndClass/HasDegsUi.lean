import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.SphMapConst

/-!
# The end of a lift determines the degrees of the loop: `hasDegs_ui`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.EndClass`.

Archimedean step: T2 `hasDegs_ui`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma hasDegs_ui : HasDegs (fun _ : E3 => ui) 0 := (sphMap_const isUI_ui).hasDegs

end QOU.TripleLinking
