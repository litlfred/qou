import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs

/-!
# The coordinates of the hyperboloid along the flows: `hasDerivAt_flow`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord`.

Archimedean step: T2 `hasDerivAt_flow`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics

namespace H3

/-- The derivatives of the three coordinates along the flows. -/
lemma hasDerivAt_flow (a : Fin 3) (x : H3) :
    HasDerivAt (fun s => (flow a s * x).z.re) (if a = 0 then 1 else if a = 2 then x.z.re else 0) 0 ∧
      HasDerivAt (fun s => (flow a s * x).z.im) (if a = 1 then 1 else if a = 2 then x.z.im else 0) 0 ∧
      HasDerivAt (fun s => (flow a s * x).t) (if a = 2 then x.t else 0) 0 := by
  have hid := hasDerivAt_id (0 : ℝ)
  have he := Real.hasDerivAt_exp 0
  rw [Real.exp_zero] at he
  fin_cases a <;> simp [mul_z, mul_t, flow]
  · exact ⟨by simpa using hid.add_const x.z.re, hasDerivAt_const _ _, hasDerivAt_const _ _⟩
  · exact ⟨hasDerivAt_const _ _, by simpa using hid.add_const x.z.im, hasDerivAt_const _ _⟩
  · exact ⟨(by first | exact he.mul_const x.z.re | simpa [Real.exp] using he.mul_const x.z.re | convert he.mul_const x.z.re using 1), (by first | exact he.mul_const x.z.im | simpa [Real.exp] using he.mul_const x.z.im | convert he.mul_const x.z.im using 1), (by first | exact he.mul_const x.t | simpa [Real.exp] using he.mul_const x.t | convert he.mul_const x.t using 1)⟩

end H3

end QOU.FluidDynamics
