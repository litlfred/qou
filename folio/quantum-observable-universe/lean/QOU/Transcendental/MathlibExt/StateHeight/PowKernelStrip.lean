import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowKernelLe
import QOU.Transcendental.MathlibExt.FaddeevExtensionBound.StripBound

/-!
# The integrand of 5₂ in the strip between b/4 and b/2

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 powKernel_strip
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

open Complex.Faddeev in
/-- In the strip `b/4 ≤ Re w ≤ b/2` the integrand of `5₂` at `ζ = −1/b` is `O(e^{−4π(b/2 − Re w)|Im w|})`. -/
theorem powKernel_strip {b : ℝ} (hb : 0 < b) (hb1 : b ≤ 1 / 2) : ∃ M : ℝ, ∀ x y : ℝ, b / 4 ≤ x → x ≤ b / 2 →
    ‖powKernel 2 1 b (-(b : ℂ)⁻¹) (x + y * I)‖ ≤ M * Real.exp (-(2 * Real.pi * (b - 2 * x) * |y|)) := by
  obtain ⟨C, hC⟩ := strip_bound (b₀ := b) (by simpa using hb) (δ := b / 4) (by positivity) 0
  have h := hC.self_of_nhds
  have bi : 0 < b⁻¹ := inv_pos.2 hb
  have bb : b ≤ b⁻¹ := by rw [← one_div, le_div_iff₀ hb]; nlinarith
  have Q : ((b : ℂ) + (b : ℂ)⁻¹).re = b + b⁻¹ := by rw [← ofReal_inv, add_re, ofReal_re, ofReal_re]
  have Qi : ((b : ℂ) + (b : ℂ)⁻¹).im = 0 := by rw [← ofReal_inv, add_im, ofReal_im, ofReal_im, add_zero]
  have zr : (-(b : ℂ)⁻¹).re = -b⁻¹ := by rw [neg_re, ← ofReal_inv, ofReal_re]
  have zi : (-(b : ℂ)⁻¹).im = 0 := by rw [neg_im, ← ofReal_inv, ofReal_im, neg_zero]
  refine ⟨C ^ (2 + 1) * powConst 2 1 b (-(b : ℂ)⁻¹) 0, fun x y h1 h2 => ?_⟩
  have xr : (x + y * I : ℂ).re = x := by simp
  have xi : (x + y * I : ℂ).im = y := by simp
  have w := h (x + y * I) (by rw [xr]; exact h1) (by rw [xr, ← ofReal_inv, ofReal_re, ofReal_re]; linarith)
  rw [xi] at w
  have k := powKernel_le (A := 2) (D := 1) (b := b) (ζ := -(b : ℂ)⁻¹) (C := C) (x := x) (y := y) (d := b - 2 * x)
    (by rw [Q, zr]; push_cast; linarith) (by rw [Q, zr]; push_cast; linarith) (fun hy => w.1 (by linarith)) (fun hy => w.2 hy)
  have e : powConst 2 1 b (-(b : ℂ)⁻¹) x = powConst 2 1 b (-(b : ℂ)⁻¹) 0 := by
    rw [powConst, powConst, Qi, zi]; simp
  rwa [e] at k

end Complex.StateHeight
