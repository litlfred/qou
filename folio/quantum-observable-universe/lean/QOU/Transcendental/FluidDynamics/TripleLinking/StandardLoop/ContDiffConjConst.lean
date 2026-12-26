import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `contDiff_conj_const`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `contDiff_conj_const`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The product `w g w̄` is smooth. -/
lemma contDiff_conj_const {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {w : E → ℍ[ℝ]} (h : ContDiff ℝ 1 w) (g : ℍ[ℝ]) :
    ContDiff ℝ 1 fun x => w x * g * star (w x) := by
  have cs : ContDiff ℝ 1 fun x => star (w x) := conjL.contDiff.comp h
  exact (h.mul contDiff_const).mul cs

end QOU.TripleLinking
