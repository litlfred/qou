import QOU.Transcendental.HyperbolicVolume.Straightening
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric

/-!
# The vertical geodesic of the upper half-space

The points `(0, exp x)` are a geodesic line: the distance of two of them is `|x - y|`.

Archimedean step: T3 dist_vline
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- The vertical geodesic, by arc length. -/
def vline (x : ℝ) : H3 := ⟨0, Real.exp x, Real.exp_pos x⟩

/-- **The vertical geodesic is parametrized by arc length.** -/
theorem dist_vline (x y : ℝ) : dist (vline x) (vline y) = |x - y| := by
  have h : Real.cosh (dist (vline x) (vline y)) = Real.cosh |x - y| := by
    rw [H3.cosh_dist, Real.cosh_abs, Real.cosh_eq, neg_sub, Real.exp_sub, Real.exp_sub]
    have := Real.exp_pos x
    have := Real.exp_pos y
    show 1 + (‖(0 : ℂ) - 0‖ ^ 2 + (Real.exp x - Real.exp y) ^ 2) / (2 * Real.exp x * Real.exp y) = _
    rw [sub_zero, norm_zero]
    field_simp
    ring
  have h1 := Real.cosh_le_cosh.1 h.le
  have h2 := Real.cosh_le_cosh.1 h.ge
  rw [abs_abs, abs_of_nonneg dist_nonneg] at h1 h2
  exact le_antisymm h1 h2

end QOU.HyperbolicVolume
