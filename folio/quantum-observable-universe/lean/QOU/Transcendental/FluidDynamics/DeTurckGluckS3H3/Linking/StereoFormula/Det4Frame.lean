import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.Defs

/-!
# The stereographic images of closed curves in the 3-sphere: `det4_frame`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula`.

Archimedean step: T3 `det4_frame`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

/-- Left translation preserves the orientation. -/
lemma det4_frame {p : E4} (hp : dot4 p p = 1) (w u v : T3) :
    det4 (frame (-p) w) p (frame (-p) u) (frame (-p) v) = triple u v w := by
  have e : det4 (frame (-p) w) p (frame (-p) u) (frame (-p) v) = dot4 p p ^ 2 * triple u v w := by
    simp [det4, frame, triple, dot4]; ring
  rw [e, hp, one_pow, one_mul]

end QOU.FluidDynamics.S3
