import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowKernelLe
import QOU.Transcendental.MathlibExt.FaddeevExtensionBound

/-!
# The integrand on a line to the right of the poles

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 axis_right_line
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.Faddeev in
/-- On a line `Re w = h > 0` inside the strip of convergence the integrand for `ζ = 0` is at most a multiple of `e^{2πdy}`. -/
theorem axis_right_line {A D : ℕ} {b : ℂ} (hr : 0 < b.re) {h d : ℝ} (h0 : 0 < h) (hA : d ≤ A * ((b + b⁻¹).re / 2 - h))
    (hD : d ≤ D * ((b + b⁻¹).re / 2 - h)) (d0 : 0 < d) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ y : ℝ, ‖powKernel A D b 0 (h + y * I)‖ ≤ C * Real.exp (2 * Real.pi * d * y) := by
  have pi := Real.pi_pos
  obtain ⟨C₂, C20, hE⟩ := extension_bound hr (x₀ := h) (x₁ := h) h0
  replace hE := hE.self_of_nhds
  refine ⟨C₂ ^ (A + D) * powConst A D b 0 h, by unfold powConst; positivity, fun y => ?_⟩
  obtain ⟨a1, a2⟩ := hE (h + y * I) (by simp) (by simp)
  refine (powKernel_le (A := A) (D := D) (d := d) (by rwa [zero_re, add_zero]) (by rwa [zero_re, sub_zero])
    (by simpa using a1) (by simpa using a2)).trans ?_
  refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 ?_) (by unfold powConst; positivity)
  have := neg_abs_le y
  have : 0 < 2 * Real.pi * d := by positivity
  nlinarith

end Complex.StateAxis
