import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.ContDiffStdMap
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.SliceIntStdMap
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.SliceIntStdMapZero
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.StdMapPer
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.StdMapUi
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.StdMapVol

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `sphMap_stdMap_one`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `sphMap_stdMap_one`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The path in the direction `1` gives a map of degree `-1` on the torus of the coordinates `1`, `2`. -/
theorem sphMap_stdMap_one : SphMap (stdMap 1) ![-1, 0, 0] := by
  refine ⟨contDiff_stdMap 1, stdMap_per 1, fun x => (stdMap_ui 1 x).unit, fun x => (stdMap_ui 1 x).im, fun i s => ?_⟩
  fin_cases i
  · refine (sliceInt_stdMap (i := 0) (c := 1) s (fun q => rfl) fun h0 h1 => ?_).trans (by simp)
    rw [one_mul]; exact (stdMap_vol (j := 1) (by decide) h0 h1).1
  · exact (sliceInt_stdMap_zero (i := 1) (Or.inr (by decide)) s).trans (by simp)
  · exact (sliceInt_stdMap_zero (i := 2) (Or.inl (by decide)) s).trans (by simp)

end QOU.TripleLinking
