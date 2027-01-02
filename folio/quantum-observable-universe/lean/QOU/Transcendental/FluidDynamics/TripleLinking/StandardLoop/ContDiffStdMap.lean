import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.ContDiffStdPre
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.StdPreLeft
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.StdPreRight

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `contDiff_stdMap`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `contDiff_stdMap`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma contDiff_stdMap (j : Fin 3) : ContDiff ℝ 1 (stdMap j) :=
  contDiff_iff_contDiffAt.2 fun x => by
    have hs : ContDiff ℝ 1 fun x : E3 => x 2 := by
      first | exact contDiff_apply ℝ ℝ (2 : Fin 3) | fun_prop
    rcases eventually_fract hs.continuous x (δ := 1 / 6) (by norm_num) (by norm_num) with ⟨-, h⟩ | h
    · refine ContDiffAt.congr_of_eventuallyEq (f := fun y => stdPre j (y 2 - ⌊x 2⌋, y)) ?_ (h.mono fun y hy => by
        show stdPre j (Int.fract (y 2), y) = _
        rw [hy])
      exact ((contDiff_stdPre j).comp ((hs.sub contDiff_const).prodMk contDiff_id)).contDiffAt
    · refine ContDiffAt.congr_of_eventuallyEq (f := fun _ => ui) contDiffAt_const (h.mono fun y hy => ?_)
      rcases hy with hy | hy
      · exact stdPre_left j hy _
      · exact stdPre_right j (le_trans (by norm_num) hy) _

end QOU.TripleLinking
