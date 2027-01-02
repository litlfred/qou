import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.CDiffBS
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.GradPotZero
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.Maxwell

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere: assembly: `eq_zero`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main`.

Archimedean step: T3 `eq_zero`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

variable {V : S3 → T3}

/-- **A field without divergence and curl is zero.** -/
theorem eq_zero (h : CDiff 1 V) (hd : ∀ x, div V x = 0) (hc : ∀ x, curl V x = 0) (y : S3) : V y = 0 := by
  have e : ∀ y, curl (BS V) y = V y := fun y => by rw [maxwell h, grad_pot_zero hd, sub_zero]
  have k := integral_curl h.BS h
  simp only [e, hc, inner_zero_left, integral_zero, real_inner_self_eq_norm_sq] at k
  have hcont : Continuous fun z => ‖V z‖ ^ 2 := h.continuous.norm.pow 2
  have k2 := (integral_eq_zero_iff_of_nonneg (fun z => sq_nonneg ‖V z‖) (integrable_of_continuous hcont)).1 k
  have k3 := congrFun ((hcont.ae_eq_iff_eq vol continuous_const).1 k2) y
  exact norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 k3)

end S3

end QOU.FluidDynamics
