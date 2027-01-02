import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate.Defs

/-!
# The Biot–Savart integral in hyperbolic space as a convolution: `deriv_kernel`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate`.

Archimedean step: T2 `deriv_kernel`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma deriv_kernel {α : ℝ} (h0 : 0 < α) : deriv (DeTurckGluck.kernel .hyperbolic) α = 1 / (4 * π) * kp (cosh α) * sinh α := by
  have hs := (sinh_pos_iff.2 h0).ne'
  have h : HasDerivAt (fun α => -(1 / (4 * π)) / sinh α) _ α := ((hasDerivAt_const α (-(1 / (4 * π)))).div (hasDerivAt_sinh α) hs)
  change deriv (fun α => -(1 / (4 * π)) / sinh α) α = _
  have := pi_ne_zero
  rw [h.deriv, kp, kq_cosh h0]
  field_simp
  simp

end QOU.FluidDynamics.H3
