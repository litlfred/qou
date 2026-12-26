import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.RIUi
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.StdWOne

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `stdPre_right`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `stdPre_right`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma stdPre_right (j : Fin 3) {u : ℝ} (hu : 5 / 6 ≤ u) (x : E3) : stdPre j (u, x) = ui := by rw [stdPre, stdW_one _ hu, rI_ui]

end QOU.TripleLinking
