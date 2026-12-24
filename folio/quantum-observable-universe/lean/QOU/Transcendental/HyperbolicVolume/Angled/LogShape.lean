import QOU.Transcendental.HyperbolicVolume.Angled.SinAngle
import QOU.Transcendental.HyperbolicVolume.Angled.Statement

/-!
# The logarithm of a shape

Archimedean step: T3 log_shape
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

variable {n : ℕ} {G : Gluing n} {p : Fin n × Fin 3 → ℝ}

/-- Its real part is a difference of logarithms of sines, and its imaginary part is the angle. -/
theorem log_shape (hp : IsAngled G Real.pi p) (x : Fin n × Fin 3) : Complex.log (shape p x) =
    ((logSin p (x.1, x.2 + 1) - logSin p (x.1, x.2 + 2) : ℝ) : ℂ) + (p x : ℂ) * Complex.I := by
  have h1 := sin_angle_pos hp (x.1, x.2 + 1)
  have h2 := sin_angle_pos hp (x.1, x.2 + 2)
  have h3 : 0 < p x := hp.pos x.1 x.2
  have h4 := hp.lt x
  rw [shape, Complex.log_ofReal_mul (div_pos h1 h2) (Complex.exp_ne_zero _),
    Real.log_div h1.ne' h2.ne',
    Complex.log_exp (by simp; linarith [Real.pi_pos]) (by simp; linarith)]
  rfl

end QOU.HyperbolicVolume.Angled
