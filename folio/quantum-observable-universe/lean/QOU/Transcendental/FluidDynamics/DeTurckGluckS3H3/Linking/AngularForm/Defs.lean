import QOU.Transcendental.FluidDynamics.Sphere3.Metric

/-!
# The angular form of `ℝ⁴`: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.S3

/-- The determinant of four vectors of `ℝ⁴`. -/
def det4 (a b c d : E4) : ℝ :=
  (a 0 * b 1 - a 1 * b 0) * (c 2 * d 3 - c 3 * d 2) - (a 0 * b 2 - a 2 * b 0) * (c 1 * d 3 - c 3 * d 1)
    + (a 0 * b 3 - a 3 * b 0) * (c 1 * d 2 - c 2 * d 1) + (a 1 * b 2 - a 2 * b 1) * (c 0 * d 3 - c 3 * d 0)
    - (a 1 * b 3 - a 3 * b 1) * (c 0 * d 2 - c 2 * d 0) + (a 2 * b 3 - a 3 * b 2) * (c 0 * d 1 - c 1 * d 0)

/-- The inner product of `ℝ⁴` in coordinates. -/
def dot4 (a b : E4) : ℝ := a 0 * b 0 + a 1 * b 1 + a 2 * b 2 + a 3 * b 3

/-- The angular form. -/
noncomputable def ang (z u v w : E4) : ℝ := det4 z u v w / dot4 z z ^ 2

/-- The derivative of the angular form when its arguments have the derivatives `z' u' v' w'`. -/
noncomputable def dang (z u v w z' u' v' w' : E4) : ℝ :=
  (det4 z' u v w + det4 z u' v w + det4 z u v' w + det4 z u v w') / dot4 z z ^ 2 - 4 * dot4 z z' * det4 z u v w / dot4 z z ^ 3

/-- A minor of two vectors. -/
def minor (a b : E4) (i j : Fin 4) : ℝ := a i * b j - a j * b i

end QOU.FluidDynamics.S3
