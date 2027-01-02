import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField

/-!
# The derivative of a linear combination

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Orientation`.

Archimedean step: T3 deriv_combination
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

/-- **The derivative of a linear combination** of two functions of a real variable. -/
theorem deriv_combination (a b : ℂ) {f g : ℝ → ℂ} {x : ℝ} (hf : DifferentiableAt ℝ f x) (hg : DifferentiableAt ℝ g x) :
    deriv (fun x => a * f x + b * g x) x = a * deriv f x + b * deriv g x :=
  ((hf.hasDerivAt.const_mul a).add (hg.hasDerivAt.const_mul b)).deriv

end QOU.HyperbolicVolume.Neumann
