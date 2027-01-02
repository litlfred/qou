import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField

/-!
# The derivative of the complex conjugate

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Orientation`.

Archimedean step: T3 deriv_star_comp
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

/-- **The derivative of the complex conjugate** of a function of a real variable. -/
theorem deriv_star_comp (f : ℝ → ℂ) (x : ℝ) : deriv (fun x => star (f x)) x = star (deriv f x) :=
  congrArg (fun T : ℝ →L[ℝ] ℂ => T 1) (Complex.conjCLE.comp_fderiv (f := f) (x := x))

end QOU.HyperbolicVolume.Neumann
