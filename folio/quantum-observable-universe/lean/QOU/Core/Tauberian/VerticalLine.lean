import Mathlib.Data.Complex.Basic

/-!
# A vertical line in the complex plane

`vline c σ t = 1 + σ + c t i`, given by its real and imaginary part.
-/

set_option autoImplicit false

namespace Tauberian

/-- The vertical line `Re s = 1 + σ`, with parameter `t` and speed `c`. -/
def vline (c σ t : ℝ) : ℂ := ⟨1 + σ, c * t⟩

theorem vline_eq (c σ t : ℝ) : vline c σ t = 1 + (σ + c * t * Complex.I) := by
  apply Complex.ext <;> simp [vline]

end Tauberian
