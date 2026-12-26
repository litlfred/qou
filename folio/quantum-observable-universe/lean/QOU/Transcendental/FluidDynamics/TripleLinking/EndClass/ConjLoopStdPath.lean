import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.CloseUpStdPath
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.Structure

/-!
# The end of a lift determines the degrees of the loop: `conjLoop_stdPath`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.EndClass`.

Archimedean step: T2 `conjLoop_stdPath`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma conjLoop_stdPath (j : Fin 3) : conjLoop (stdUPath j).1 (fun _ => ui) = stdMap j :=
  funext fun x => by rw [conjLoop, closeUp_stdPath, stdMap]

end QOU.TripleLinking
