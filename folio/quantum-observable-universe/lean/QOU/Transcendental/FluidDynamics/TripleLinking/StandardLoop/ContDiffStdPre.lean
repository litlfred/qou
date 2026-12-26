import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.ContDiffCompCoord
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.ContDiffConjConst
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.ContDiffStdW
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `contDiff_stdPre`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `contDiff_stdPre`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma contDiff_stdPre (j : Fin 3) : ContDiff ℝ 1 (stdPre j) :=
  contDiff_comp_coord j (f := fun q => stdW q.1 q.2 * ui * star (stdW q.1 q.2)) (contDiff_conj_const contDiff_stdW ui)

end QOU.TripleLinking
