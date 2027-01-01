import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord

/-!
# The pointwise identities for the kernel in hyperbolic space: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

/-- `1/sinh³` as a function of `cosh`. -/
noncomputable def kq (c : ℝ) : ℝ := (√(c ^ 2 - 1) ^ 3)⁻¹

/-- Its derivative. -/
noncomputable def kq' (c : ℝ) : ℝ := -(3 * c * kq c) / (c ^ 2 - 1)

/-- `cosh/sinh³` as a function of `cosh`. -/
noncomputable def kp (c : ℝ) : ℝ := c * kq c

/-- Its derivative. -/
noncomputable def kp' (c : ℝ) : ℝ := kq c + c * kq' c

/-- The derivative of `hy` along the frame vector `v`. -/
noncomputable def dhy (x : H3) (v : T3) : T3 :=
  !₂[v 0 - hy x 0 * v 2, v 1 - hy x 1 * v 2, x.t * (hy x 0 * v 0 + hy x 1 * v 1 + v 2) - hy x 2 * v 2]

/-- Its derivative along the flows, for `v` with the derivative `w`. -/
noncomputable def dhy' (a : Fin 3) (x : H3) (v w : T3) : T3 :=
  !₂[w 0 - (hy' a x 0 * v 2 + hy x 0 * w 2), w 1 - (hy' a x 1 * v 2 + hy x 1 * w 2),
    (if a = 2 then x.t else 0) * (hy x 0 * v 0 + hy x 1 * v 1 + v 2) +
      x.t * ((hy' a x 0 * v 0 + hy x 0 * w 0) + (hy' a x 1 * v 1 + hy x 1 * w 1) + w 2) - (hy' a x 2 * v 2 + hy x 2 * w 2)]

/-- The kernel without the factor `1/(4π)`. -/
noncomputable def ker (x : H3) (v : T3) : T3 := kp (ch x) • cross (hy x) (dhy x v)

/-- Its derivative along the flows. -/
noncomputable def ker' (a : Fin 3) (x : H3) (v w : T3) : T3 :=
  (kp' (ch x) * hy x a) • cross (hy x) (dhy x v) + kp (ch x) • (cross (hy' a x) (dhy x v) + cross (hy x) (dhy' a x v w))

/-- The components of the frame vector `v` along the flows. -/
noncomputable def rot (x : H3) (v : T3) : T3 := !₂[x.t * (v 0 - hy x 0 * v 2), x.t * (v 1 - hy x 1 * v 2), v 2]

/-- Its derivative along the flows. -/
noncomputable def rot' (a : Fin 3) (x : H3) (v w : T3) : T3 :=
  !₂[(if a = 2 then x.t else 0) * (v 0 - hy x 0 * v 2) + x.t * (w 0 - (hy' a x 0 * v 2 + hy x 0 * w 2)),
    (if a = 2 then x.t else 0) * (v 1 - hy x 1 * v 2) + x.t * (w 1 - (hy' a x 1 * v 2 + hy x 1 * w 2)), w 2]

/-- The gradient of `ch` in the frame. -/
noncomputable def gch (x : H3) : T3 := !₂[x.t * hy x 0, x.t * hy x 1, x.t - ch x]

/-- Its derivative along the flows. -/
noncomputable def gch' (a : Fin 3) (x : H3) : T3 :=
  !₂[(if a = 2 then x.t else 0) * hy x 0 + x.t * hy' a x 0, (if a = 2 then x.t else 0) * hy x 1 + x.t * hy' a x 1,
    (if a = 2 then x.t else 0) - hy x a]

end QOU.FluidDynamics.H3

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {x : H3} (hx : x ≠ 1)

include hx

omit hx

/-- The rows of `rot`. -/
noncomputable def row (a : Fin 3) (x : H3) : T3 :=
  if a = 0 then !₂[x.t, 0, -(x.t * hy x 0)] else if a = 1 then !₂[0, x.t, -(x.t * hy x 1)] else !₂[0, 0, 1]

/-- Their derivatives along the flows. -/
noncomputable def row' (a b : Fin 3) (x : H3) : T3 :=
  if a = 0 then !₂[if b = 2 then x.t else 0, 0, -((if b = 2 then x.t else 0) * hy x 0 + x.t * hy' b x 0)]
  else if a = 1 then !₂[0, if b = 2 then x.t else 0, -((if b = 2 then x.t else 0) * hy x 1 + x.t * hy' b x 1)] else 0

end QOU.FluidDynamics.H3
