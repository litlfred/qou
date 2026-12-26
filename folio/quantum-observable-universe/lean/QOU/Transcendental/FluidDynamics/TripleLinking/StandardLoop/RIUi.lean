import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.RIConj

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `rI_ui`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `rI_ui`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma rI_ui (θ : ℝ) : rotIQ θ * ui * star (rotIQ θ) = ui := by
  have e : ui = sphPt 0 0 := by simp [ui, sphPt]
  rw [e, rI_conj]; simp [sphPt]

end QOU.TripleLinking
