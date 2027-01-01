import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord

/-!
# The kernel of the Biot–Savart integral on the 3-sphere: the pointwise identities: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6 (Key Lemma).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

/-- The kernel without its factor, for `e = 1`. For `e = -1` the rotation about `Z` has the opposite sense. -/
noncomputable def ker (e : ℝ) (z : S3) (v : T3) : T3 := kP (re z) • (re z • cross (im z) v + e • cross (im z) (cross (im z) v))

/-- The derivative of `ker z v` along the flow, for `v` with the derivative `w`. -/
noncomputable def ker' (e : ℝ) (a : Fin 3) (z : S3) (v w : T3) : T3 :=
  (kP' (re z) * -im z a) • (re z • cross (im z) v + e • cross (im z) (cross (im z) v)) +
    kP (re z) • (-im z a • cross (im z) v + re z • (cross (im' a z) v + cross (im z) w) +
      e • (cross (im' a z) (cross (im z) v) + cross (im z) (cross (im' a z) v + cross (im z) w)))

/-- The function `Q` with `Q s³ = c s + π - α`. -/
noncomputable def kQ (c : ℝ) : ℝ := c * kP c + kJ c

end QOU.FluidDynamics.S3

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {z : S3} (hz : z ≠ 1)

include hz

omit hz

/-- The imaginary part of `z v z⁻¹`. -/
noncomputable def rot (z : S3) (v : T3) : T3 :=
  (2 * re z ^ 2 - 1) • v + (2 * re z) • cross (im z) v + (2 * inner ℝ (im z) v) • im z

/-- The derivative of `rot z v` along the flow, for `v` with the derivative `w`. -/
noncomputable def rot' (a : Fin 3) (z : S3) (v w : T3) : T3 :=
  (-(4 * re z * im z a)) • v + (2 * re z ^ 2 - 1) • w + (2 * -im z a) • cross (im z) v +
    (2 * re z) • (cross (im' a z) v + cross (im z) w) +
    (2 * (inner ℝ (im' a z) v + inner ℝ (im z) w)) • im z + (2 * inner ℝ (im z) v) • im' a z

end QOU.FluidDynamics.S3
