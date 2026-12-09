import QOU.Core.DEigenphaseRealOrImaginary
import QOU.Transcendental.Nuclear.DEigenphaseImaginaryCosh

set_option autoImplicit false

/-!
# Bar-Odd Phase on Unit Circle Evaluates to Real Hyperbolic Cosine

Split from `QOU.Transcendental.Nuclear.DEigenphaseRealOrImaginary` (`qou-dk7p` / `qou-tnz0`).

Archimedean step: T2 cos_bar_odd_on_circle_is_cosh
-/

namespace QOU.QBeta.DEigenphase

open Complex

/-- On the unit circle `‖w‖ = 1`, `cos (f w) = cosh ((f w).im)` for any bar-odd phase `f`
with real coefficients. -/
theorem cos_bar_odd_on_circle_is_cosh (f : ℂ → ℂ)
    (hreal : ∀ w, f (starRingEnd ℂ w) = starRingEnd ℂ (f w))
    (hodd : ∀ w, w ≠ 0 → f w⁻¹ = -f w) {w : ℂ} (hw : ‖w‖ = 1) :
    Complex.cos (f w) = ((Real.cosh (f w).im : ℝ) : ℂ) := by
  have hre := bar_odd_real_coeff_im_on_circle f hreal hodd hw
  have hfw : f w = ((f w).im : ℂ) * I := by
    apply Complex.ext <;> simp [hre]
  rw [hfw, imaginary_phase_is_cosh]
  simp

end QOU.QBeta.DEigenphase
