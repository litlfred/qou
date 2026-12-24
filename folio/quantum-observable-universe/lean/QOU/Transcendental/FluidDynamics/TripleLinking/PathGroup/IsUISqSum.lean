import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup.Defs

/-!
# The group of paths of maps of the 2-torus into the 3-sphere: `sq_sum`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup`.

Archimedean step: T2 `sq_sum`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma IsUI.sq_sum {g : ℍ[ℝ]} (h : IsUI g) : g.imI ^ 2 + g.imJ ^ 2 + g.imK ^ 2 = 1 := by
  have e := normSq_coord g
  rw [h.unit, show g.re = 0 from h.im] at e
  linarith

end QOU.TripleLinking
