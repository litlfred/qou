import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.Defs

/-!
# Cutoff functions at the identity of hyperbolic space: `flux_eq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff`.

Archimedean step: T2 `flux_eq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma flux_eq {x : H3} (h : x ≠ 1) : flux x = 1 / (4 * π * sinh (dist x 1)) := by
  have hs := (sinh_pos_iff.2 (dist_pos.2 h)).ne'
  have := pi_ne_zero
  rw [flux, ← norm_hy_sq, norm_hy, ch, kq_cosh (dist_pos.2 h)]; field_simp

end QOU.FluidDynamics.H3
