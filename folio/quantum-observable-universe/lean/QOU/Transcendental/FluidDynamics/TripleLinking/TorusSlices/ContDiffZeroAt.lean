import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.ZeroAtEq

/-!
# Degrees of continuous maps of the 3-torus into the 2-sphere on the coordinate tori: `contDiff_zeroAt`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices`.

Archimedean step: T2 `contDiff_zeroAt`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma contDiff_zeroAt {n : WithTop ℕ∞} (i : Fin 3) : ContDiff ℝ n (zeroAt i) := by
  rw [funext (zeroAt_eq i)]
  have hp : ContDiff ℝ n fun x : E3 => x i := by
    first | exact contDiff_apply ℝ ℝ i | fun_prop
  exact contDiff_id.sub (hp.fun_smul contDiff_const)

end QOU.TripleLinking
