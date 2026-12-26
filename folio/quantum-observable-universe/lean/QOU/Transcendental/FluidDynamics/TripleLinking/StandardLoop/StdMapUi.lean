import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.IsUISphPt
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.StdWConjLeft
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.StdWConjRight

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `stdMap_ui`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `stdMap_ui`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma stdMap_ui (j : Fin 3) (x : E3) : IsUI (stdMap j x) := by
  rcases le_total (Int.fract (x 2)) (1 / 2) with h | h
  · rw [stdMap, stdW_conj_left _ (h.trans (by norm_num))]; exact isUI_sphPt _ _
  · rw [stdMap, stdW_conj_right _ ((by norm_num : (1 : ℝ) / 3 ≤ 1 / 2).trans h)]; exact isUI_sphPt _ _

end QOU.TripleLinking
