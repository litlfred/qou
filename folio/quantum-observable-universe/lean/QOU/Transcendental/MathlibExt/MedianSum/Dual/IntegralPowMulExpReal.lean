import QOU.Transcendental.MathlibExt.MedianSum.Dual.IntegrablePowMulExp

/-!
# Ray integrals of a function with a second expansion at `0`: `integral_pow_mul_exp_real`

A step of `Dual`.

Archimedean step: T2 integral_pow_mul_exp_real
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem integral_pow_mul_exp_real {a : ℝ} (ha : 0 < a) (n : ℕ) :
    ∫ s in Ioi (0 : ℝ), Real.exp (-(a * s)) * s ^ n = n.factorial / a ^ (n + 1) := by
  have h := integral_pow_mul_exp (a := (a : ℂ)) (by simpa using ha) n
  have h2 : ((∫ s in Ioi (0 : ℝ), Real.exp (-(a * s)) * s ^ n : ℝ) : ℂ) =
      ((n.factorial / a ^ (n + 1) : ℝ) : ℂ) := by
    rw [← integral_complex_ofReal]
    push_cast
    exact h
  exact_mod_cast h2

end MathlibExt.MedianSum
