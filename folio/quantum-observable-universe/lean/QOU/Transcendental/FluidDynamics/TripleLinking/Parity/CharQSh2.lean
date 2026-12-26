import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.EvTwTrans

/-!
# The comparison of two links is even: `charQ_sh2`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Parity`.

Archimedean step: T2 `charQ_sh2`

-- Ref: [dgkmsv2009] Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

lemma charQ_sh2 (X Y Z : ℝ → S3) : (fun x => charQ X Y Z (sh (sh x))) = charQ Z X Y := funext fun x =>
  (congrFun (charQ_sh X Y Z) (sh x)).trans (congrFun (charQ_sh Y Z X) x)

end QOU.TripleLinking
