import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.RiemannSum.RiemannLog
import MathlibExt.PartialProductSum

/-!
# The sum for imaginary parameters: `TopAngle.bounds`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `TopAngle.bounds`
-/

set_option autoImplicit false

open Filter Topology Set

namespace MathlibExt.MurakamiYokota

/-- The place `y` of the saddle point for `u = ib`: `cos y = cos b - 1/2`, near `5π/3`. -/
structure TopAngle (b y : ℝ) : Prop where
  ne : b ≠ 0
  small : |b| ≤ 1 / 10
  near : |y - 5 * Real.pi / 3| ≤ 1 / 10
  cos_eq : Real.cos y = Real.cos b - 1 / 2

variable {b y : ℝ}

theorem TopAngle.bounds (h : TopAngle b y) : 5.1 ≤ y ∧ y ≤ 5.4 ∧ -(1 / 10) ≤ b ∧ b ≤ 1 / 10 ∧
    0 < |b| ∧ 3.14 < Real.pi ∧ Real.pi < 3.15 := by
  have h1 := Real.pi_gt_d2
  have h2 := Real.pi_lt_d2
  obtain ⟨h3, h4⟩ := abs_le.1 h.near
  obtain ⟨h5, h6⟩ := abs_le.1 h.small
  norm_num at h1 h2 ⊢
  exact ⟨by linarith, by linarith, by linarith, h6, abs_pos.1 (abs_pos.2 h.ne), h1, h2⟩

end MathlibExt.MurakamiYokota
