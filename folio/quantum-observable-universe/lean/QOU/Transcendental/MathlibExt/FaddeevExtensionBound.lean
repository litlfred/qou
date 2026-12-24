import QOU.Transcendental.MathlibExt.FaddeevStateIntegral
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyFaddeev
import QOU.Transcendental.MathlibExt.FaddeevIntegral.NormIntegrandLe
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowEventually
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpNegIntegralHeight
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueEq
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueAdd
import QOU.Transcendental.MathlibExt.FaddeevExtensionBound.ExtensionBoundHeight

/-!
# Bounds for the Faddeev function on vertical strips, locally uniform in `b`

-- Ref: [garoufalidis-wheeler-modular] §3.3 and §5.5.

On a strip `0 < x₀ ≤ Re w ≤ x₁`, `extension b w` is bounded for `Im w ≥ 0`, and is at most a
constant times the Gaussian `gauss b w` for `Im w ≤ 0`; the constant works for all `b` near `b₀`.

*Why.* Inside `0 < Re w < Re (b + b⁻¹)` the function is `e^{−I(w)}` with `I` Faddeev's integral, and
`|I(w)|` is bounded above any height, so `|e^{−I}|` is bounded above and below there. The inversion
relation turns the lower bound at `b + b⁻¹ − w` into the bound by the Gaussian. The shift equation
in `b` moves both bounds to the right, since its factors `1 − e^{±2πi b w}` are bounded.

Archimedean step: T3 extension_bound
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory

/-- **The bounds on vertical strips**, locally uniform in `b`. -/
theorem extension_bound {b₀ : ℂ} (hb : 0 < b₀.re) {x₀ x₁ : ℝ} (h0 : 0 < x₀) :
    ∃ C > 0, ∀ᶠ b in 𝓝 b₀, ∀ w : ℂ, x₀ ≤ w.re → w.re ≤ x₁ →
      (0 ≤ w.im → ‖extension b w‖ ≤ C) ∧ (w.im ≤ 0 → ‖extension b w‖ ≤ C * ‖gauss b w‖) := by
  simpa only [neg_zero] using extension_bound_height hb h0 0

end Complex.Faddeev
