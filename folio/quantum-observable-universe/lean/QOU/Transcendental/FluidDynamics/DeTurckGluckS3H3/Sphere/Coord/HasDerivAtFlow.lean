import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord.Defs

/-!
# Real and imaginary part of a unit quaternion along the flows: `hasDerivAt_flow`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord`.

Archimedean step: T2 `hasDerivAt_flow`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

/-- The derivative of the coordinates along a flow. -/
lemma hasDerivAt_flow (a : Fin 3) (z : S3) :
    HasDerivAt (fun s => (flow a s * z).v) (qm !₂[0, bas a 0, bas a 1, bas a 2] z.v) 0 := by
  have c := hasDerivAt_cos 0
  have s := hasDerivAt_sin 0
  rw [sin_zero, neg_zero] at c
  rw [cos_zero] at s
  refine hasDerivAt_coords fun i => ?_
  have h : ∀ x y : ℝ, HasDerivAt (fun r => cos r * x + sin r * y) y 0 := fun x y =>
    ((c.mul_const x).add (s.mul_const y)).congr_deriv (by ring)
  have k : ∀ {f : ℝ → ℝ} {d : ℝ} (x y : ℝ), (∀ r, f r = cos r * x + sin r * y) → d = y → HasDerivAt f d 0 := fun x y e e' => by
    rw [funext e, e']; exact h x y
  fin_cases a <;> fin_cases i
  · exact k (z.v 0) (-z.v 1) (fun r => by simp [mul_v, qm, flow]; ring) (by simp [qm, bas])
  · exact k (z.v 1) (z.v 0) (fun r => by simp [mul_v, qm, flow]; try ring) (by simp [qm, bas])
  · exact k (z.v 2) (-z.v 3) (fun r => by simp [mul_v, qm, flow]; try ring) (by simp [qm, bas])
  · exact k (z.v 3) (z.v 2) (fun r => by simp [mul_v, qm, flow]; try ring) (by simp [qm, bas])
  · exact k (z.v 0) (-z.v 2) (fun r => by simp [mul_v, qm, flow]; try ring) (by simp [qm, bas])
  · exact k (z.v 1) (z.v 3) (fun r => by simp [mul_v, qm, flow]; try ring) (by simp [qm, bas])
  · exact k (z.v 2) (z.v 0) (fun r => by simp [mul_v, qm, flow]; try ring) (by simp [qm, bas])
  · exact k (z.v 3) (-z.v 1) (fun r => by simp [mul_v, qm, flow]; try ring) (by simp [qm, bas])
  · exact k (z.v 0) (-z.v 3) (fun r => by simp [mul_v, qm, flow]; try ring) (by simp [qm, bas])
  · exact k (z.v 1) (-z.v 2) (fun r => by simp [mul_v, qm, flow]; try ring) (by simp [qm, bas])
  · exact k (z.v 2) (z.v 1) (fun r => by simp [mul_v, qm, flow]; try ring) (by simp [qm, bas])
  · exact k (z.v 3) (z.v 0) (fun r => by simp [mul_v, qm, flow]; try ring) (by simp [qm, bas])

end S3

end QOU.FluidDynamics
