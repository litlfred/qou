import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord.ReIm

/-!
# Real and imaginary part of a unit quaternion along the flows: `re_eq_one`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord`.

Archimedean step: T2 `re_eq_one`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

lemma re_eq_one {z : S3} : re z = 1 ↔ z = 1 := by
  refine ⟨fun h => S3.ext ?_, fun h => by rw [h]; simp [re, one_v]⟩
  have e := re_im z
  rw [h] at e
  have e0 : im z 0 = 0 := by nlinarith [sq_nonneg (im z 0), sq_nonneg (im z 1), sq_nonneg (im z 2)]
  have e1 : im z 1 = 0 := by nlinarith [sq_nonneg (im z 0), sq_nonneg (im z 1), sq_nonneg (im z 2)]
  have e2 : im z 2 = 0 := by nlinarith [sq_nonneg (im z 0), sq_nonneg (im z 1), sq_nonneg (im z 2)]
  simp only [re, im] at h e0 e1 e2
  rw [one_v]
  ext i; fin_cases i
  · exact h
  · exact e0
  · exact e1
  · exact e2

end S3

end QOU.FluidDynamics
