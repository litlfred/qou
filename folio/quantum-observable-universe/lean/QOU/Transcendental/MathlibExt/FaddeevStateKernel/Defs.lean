import QOU.Transcendental.MathlibExt.FaddeevExtensionBound
import QOU.Transcendental.MathlibExt.FaddeevExtensionBound.ExtensionBoundHeight
import MathlibExt.FaddeevNotPole
import QOU.Transcendental.MathlibExt.AnalyticIntegral
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExtensionAdd

/-!
# `FaddeevStateKernel`: definitions

The overview is in `FaddeevStateKernel.lean`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory Metric

noncomputable section

/-- The integrand of the state integral. -/
def stateKernel (b ζ w : ℂ) : ℂ :=
  extension b w ^ 2 * exp (-(Real.pi * I * (w ^ 2 - (b + b⁻¹) * w))) * exp (2 * Real.pi * I * ζ * w)

/-- The integral over the line `Re w = h`. -/
def lineState (h : ℝ) (b ζ : ℂ) : ℂ := ∫ y : ℝ, stateKernel b ζ (h + y * I)

/-- The line `Re w = h` carries the two bounds, uniformly near `b₀`, and meets no pole. -/
def GoodLine (h : ℝ) (b₀ : ℂ) : Prop :=
  (∃ C > 0, ∀ᶠ b in 𝓝 b₀, ∀ y : ℝ, (0 ≤ y → ‖extension b (h + y * I)‖ ≤ C) ∧
    (y ≤ 0 → ‖extension b (h + y * I)‖ ≤ C * ‖gauss b (h + y * I)‖)) ∧
  ∀ᶠ b in 𝓝 b₀, ∀ y : ℝ, ∀ m n : ℕ, (h + y * I : ℂ) * b ≠ -(m + n * (b * b))

/-- The constant in the decay of the kernel at abscissa `x`. -/
def kernelConst (b ζ : ℂ) (x : ℝ) : ℝ :=
  (1 + ‖exp (2 * (Real.pi * I * ((b ^ 2 + b⁻¹ ^ 2 + 3) / 6)))‖) *
    Real.exp (Real.pi * |x| * |(b + b⁻¹).im| + 2 * Real.pi * |x| * |ζ.im|)

end

end Complex.Faddeev
