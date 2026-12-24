import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `contDiff_comp_coord`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `contDiff_comp_coord`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- A function of the time and one coordinate. -/
lemma contDiff_comp_coord (j : Fin 3) {f : ℝ × ℝ → ℍ[ℝ]} (h : ContDiff ℝ 1 f) : ContDiff ℝ 1 fun q : ℝ × E3 => f (q.1, q.2 j) := by
  have p2 : ContDiff ℝ 1 fun q : ℝ × E3 => q.2 j := ((ContinuousLinearMap.proj j : E3 →L[ℝ] ℝ).comp (ContinuousLinearMap.snd ℝ ℝ E3)).contDiff
  have p : ContDiff ℝ 1 fun q : ℝ × E3 => ((q.1, q.2 j) : ℝ × ℝ) := contDiff_fst.prodMk p2
  exact h.comp p

end QOU.TripleLinking
