import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowKernelAnalyticAt

/-!
# The integrand is continuous on a line

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 continuous_powKernel
-/

set_option autoImplicit false

namespace Complex.StateHeight

open Complex.Faddeev
open Set Filter Topology

/-- **The integrand is continuous** on every vertical line in the right half plane. -/
theorem continuous_powKernel (A D : ℕ) {b : ℝ} (hb : 0 < b) (ζ : ℂ) {h : ℝ} (h0 : 0 < h) (v : ℝ) :
    Continuous fun y : ℝ => powKernel A D b ζ (h + ((y + v : ℝ) : ℂ) * I) := by
  refine continuous_iff_continuousAt.2 fun y => ?_
  obtain ⟨w, hw⟩ : ∃ w : ℂ, w = h + ((y + v : ℝ) : ℂ) * I := ⟨_, rfl⟩
  have wr : 0 < w.re := by rw [hw]; simpa using h0
  have a := powKernel_analyticAt (A := A) (D := D) (b := b) (ζ := ζ) (w := w) (by simpa using hb) fun m n e => by
    have := congrArg Complex.re e
    rw [show (w * b : ℂ) = (b : ℂ) * w by ring, re_ofReal_mul,
      show (-(m + n * (b * b)) : ℂ) = ((-(m + n * (b * b)) : ℝ) : ℂ) by push_cast; ring, ofReal_re] at this
    have p : 0 < b * w.re := mul_pos hb wr
    have q : (0 : ℝ) ≤ m + n * (b * b) := by positivity
    linarith
  rw [hw] at a
  exact ContinuousAt.comp (g := fun p : ℂ × ℂ × ℂ => powKernel A D p.2.1 p.1 p.2.2)
    (f := fun y : ℝ => (ζ, (b : ℂ), (h + ((y + v : ℝ) : ℂ) * I : ℂ))) a.continuousAt (by fun_prop)

end Complex.StateHeight
