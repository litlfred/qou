import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.NormStdW
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.SphMapStdMapOne
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.SphMapStdMapZero

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives

`stdUPath j` is a path of maps from `1` to `exp (-2π xⱼ i)`. The map `x ↦ w i w̄` that it gives has the degree `±1` on the torus of the
coordinates `j` and `2` (`sphMap_stdPath_one`, `sphMap_stdPath_zero`). This one example fixes the sign in the composition law.

-- Ref: [dgkmsv2009] §2 and §3.
-/
