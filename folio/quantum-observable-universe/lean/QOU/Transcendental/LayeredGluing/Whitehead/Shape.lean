import QOU.Core.LayeredGluing.WhiteheadWord
import QOU.Transcendental.HyperbolicVolume.Angled.Statement

/-!
# LayeredGluing: the shape of the four Whitehead tetrahedra

* `whitehead_shape`: at the common axis (`whitehead_axis`) every tetrahedron has the shape `i`. Four of them round an axis are the regular ideal
  octahedron.

Archimedean step: T3 `whitehead_shape`

-- Ref: [thurston1978] The geometry and topology of three-manifolds, chapter 3.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.HyperbolicVolume.Angled

/-- **At the axis every tetrahedron has the shape `i`.** -/
theorem whitehead_shape (t : Fin (2 * 2)) : shape (octAngle (Real.pi / 4)) (t, 1) = Complex.I := by
  have h : Real.sin (Real.pi / 4) ≠ 0 := by rw [Real.sin_pi_div_four]; positivity
  have h2 : ((Real.pi / 4 + Real.pi / 4 : ℝ) : ℂ) * Complex.I = Real.pi / 2 * Complex.I := by push_cast; ring
  simp only [shape, octAngle, show (1 : Fin 3) + 1 = 2 from rfl, show (1 : Fin 3) + 2 = 0 from rfl, Matrix.cons_val, div_self h]
  rw [h2, Complex.exp_pi_div_two_mul_I]; simp

end QOU.Core.LayeredGluing
