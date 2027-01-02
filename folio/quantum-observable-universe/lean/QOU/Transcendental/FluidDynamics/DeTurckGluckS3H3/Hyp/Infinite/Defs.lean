import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy

/-!
# A Biot–Savart field of infinite energy: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics.H3

/-- The bump. -/
noncomputable def bu (p : H3) : ℝ := smoothTransition (1 / 4096 - (ch p - 1))

/-- The coordinate fields of the projective model, up to the factor `c²`. -/
noncomputable def kv (i : Fin 3) (p : H3) : T3 :=
  (ch p)⁻¹ • !₂[(bas i 0 + hy p i * hy p 0) + p.t * hy p 0 * (bas i 2 + hy p i * hy p 2),
    (bas i 1 + hy p i * hy p 1) + p.t * hy p 1 * (bas i 2 + hy p i * hy p 2),
    -(hy p 0 * (bas i 0 + hy p i * hy p 0)) - hy p 1 * (bas i 1 + hy p i * hy p 1) + (p.t - hy p 2) * (bas i 2 + hy p i * hy p 2)]
  - hy p i • gch p

/-- The field with infinite energy, for `i = 0` or `i = 1`. -/
noncomputable def bf (i : Fin 3) (p : H3) : T3 := bu p • kv i p

end QOU.FluidDynamics.H3
