import QOU.Transcendental.MathlibExt.SaddleExpansion.Moment

/-!
# The zeroth Gaussian moment

Bean qou-vlow. The leading constant of the saddle point expansion.

Archimedean step: T2 moment_zero
-/

set_option autoImplicit false

namespace GaussianSaddle

/-- The zeroth moment is `√π`. -/
theorem moment_zero : moment 0 = Real.sqrt Real.pi := by
  simpa [moment] using integral_gaussian 1

end GaussianSaddle
