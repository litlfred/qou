import QOU.Transcendental.FluidDynamics.TripleLinking.PeriodicSmooth
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink
import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The imaginary unit `i`. -/
noncomputable def ui : ℍ[ℝ] := ⟨0, 1, 0, 0⟩

/-- The imaginary unit `j`. -/
noncomputable def uj : ℍ[ℝ] := ⟨0, 0, 1, 0⟩

/-- The imaginary unit `k`. -/
noncomputable def uk : ℍ[ℝ] := ⟨0, 0, 0, 1⟩

/-- The rotation about `i` by the angle `2θ`. -/
noncomputable def rotIQ (θ : ℝ) : ℍ[ℝ] := circ (cos θ) (sin θ) ui

/-- The rotation about `k` by the angle `2θ`. -/
noncomputable def rotKQ (θ : ℝ) : ℍ[ℝ] := circ (cos θ) (sin θ) uk

/-- The path from `1` to `exp (-2π t i)`. -/
noncomputable def stdW (u t : ℝ) : ℍ[ℝ] :=
  rotIQ (π * t) * rotKQ (π / 2 * riseA u) * rotIQ (-(π * t)) * (rotIQ (2 * π * t) * rotKQ (-(π / 2 * riseB u)) * rotIQ (-(2 * π * t)))

/-- The point of the sphere with polar angle `A` from `i` and azimuth `φ`. -/
noncomputable def sphPt (A φ : ℝ) : ℍ[ℝ] := ⟨0, cos A, sin A * cos φ, sin A * sin φ⟩

/-- The map of the 3-torus into the 2-sphere given by the path `stdW` in the direction of the coordinate `j`. -/
noncomputable def stdMap (j : Fin 3) (x : E3) : ℍ[ℝ] := stdW (Int.fract (x 2)) (x j) * ui * star (stdW (Int.fract (x 2)) (x j))

/-- The map before its periodic extension. -/
noncomputable def stdPre (j : Fin 3) (q : ℝ × E3) : ℍ[ℝ] := stdW q.1 (q.2 j) * ui * star (stdW q.1 (q.2 j))

end QOU.TripleLinking
