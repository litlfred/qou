import QOU.Transcendental.FluidDynamics.Sphere3.Transport.NormCompSq
import QOU.Transcendental.FluidDynamics.Sphere3.Transport.GradDist
import QOU.Transcendental.FluidDynamics.Sphere3.Transport.SinDistPos

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: `norm_gradDist`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

Archimedean step: T3 `norm_gradDist`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

theorem norm_gradDist {x y : S3} (h : x ≠ y) : ‖gradDist x y‖ = 1 := by
  rw [gradDist]
  split_ifs with h'
  · simp
  · have hs := sin_dist_pos h fun h1 => h' ((inner_eq_neg_one_iff _ _).2 h1)
    have h1 : ‖comp y.v (-x.v)‖ = sin (dist x y) := by
      refine (pow_left_inj₀ (norm_nonneg _) hs.le two_ne_zero).1 ?_
      rw [norm_comp_sq y.norm_v, norm_neg, x.norm_v, inner_neg_right, real_inner_comm, ← cos_dist,
        sin_sq]; ring
    rw [norm_smul, h1, Real.norm_of_nonneg (inv_nonneg.2 hs.le), inv_mul_cancel₀ hs.ne']

end QOU.FluidDynamics.S3
