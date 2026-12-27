import QOU.Transcendental.MathlibExt.MedianSum.KerSum
import QOU.Transcendental.MathlibExt.MedianSum.Dual

/-!
# The Laplace integral of a kernel sum: `integrable_exp_mul_pow`

A step of `Laplace`.

Archimedean step: T2 integrable_exp_mul_pow
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- The integrand `e^{-u/w} B(u) du / dt` at `u = t e^{iθ}`. -/
noncomputable def lapIntg (B : ℂ → ℂ) (θ : ℝ) (w : ℂ) (t : ℝ) : ℂ :=
  exp (-(exp (θ * I) / w * t)) * B (t * exp (θ * I)) * exp (θ * I)

/-- The Laplace integral `w⁻¹ ∫ e^{-u/w} B(u) du` along the ray `arg u = θ`. -/
noncomputable def lap (B : ℂ → ℂ) (θ : ℝ) (w : ℂ) : ℂ :=
  w⁻¹ * ∫ t in Ioi (0 : ℝ), lapIntg B θ w t

theorem integrable_exp_mul_pow {a : ℂ} (ha : 0 < a.re) (n : ℕ) :
    IntegrableOn (fun s : ℝ => exp (-(a * s)) * (s : ℂ) ^ n) (Ioi 0) := by
  refine (integrable_pow_mul_exp ha n).mono'
    (by fun_prop : Continuous fun s : ℝ => exp (-(a * s)) * (s : ℂ) ^ n).aestronglyMeasurable
    ((ae_restrict_mem measurableSet_Ioi).mono fun s hs => le_of_eq ?_)
  rw [norm_mul, norm_pow, norm_exp, neg_re, re_mul_ofReal, Complex.norm_real,
    Real.norm_of_nonneg (le_of_lt hs)]

end MathlibExt.MedianSum
