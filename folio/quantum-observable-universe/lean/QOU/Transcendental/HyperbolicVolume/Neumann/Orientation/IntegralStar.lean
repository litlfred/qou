import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField

/-!
# The integral of the complex conjugate

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Orientation`.

Archimedean step: T3 integral_star_comp
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

/-- **The integral of the complex conjugate** of a function on an interval. -/
theorem integral_star_comp (f : ℝ → ℂ) (a b : ℝ) : ∫ x in a..b, star (f x) = star (∫ x in a..b, f x) := by
  simp only [intervalIntegral, star_sub]
  exact congrArg₂ _ integral_conj integral_conj

end QOU.HyperbolicVolume.Neumann
