import QOU.Transcendental.QCalculus.PhiBProd.SubstrateBRePos

/-!
# `PhiBProd`, step 14 of 22: `substrateB_sq`

Split from `QOU.Transcendental.QCalculus.PhiBProd` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProd.lean`.

Archimedean step: T3 substrateB_sq
-/

namespace QOU.MathlibExt.PhiBProd
open Complex
open QOU.MathlibExt.FaddeevQuantumDilogarithm
variable {b z : ℂ}

/-- `(substrateB t)² = (t/2π)·i` — the square is purely imaginary with
positive imaginary part (for `t > 0`), i.e. `q = e^{2πib²} = e^{-t} = 1/q₀`
and the product-branch condition `Im b² > 0` holds. -/
theorem substrateB_sq {t : ℝ} (ht : 0 ≤ t) :
    (substrateB t) ^ 2 = ((t / (2 * Real.pi) : ℝ) : ℂ) * I := by
  unfold substrateB
  rw [mul_pow, ← Complex.exp_nat_mul]
  have h1 : ((Real.sqrt (t / (2 * Real.pi)) : ℂ)) ^ 2
      = ((t / (2 * Real.pi) : ℝ) : ℂ) := by
    rw [← Complex.ofReal_pow]
    norm_cast
    exact Real.sq_sqrt (div_nonneg ht (by positivity))
  have h2 : ((2 : ℕ) : ℂ) * (((Real.pi / 4 : ℝ) : ℂ) * I)
      = ((Real.pi / 2 : ℝ) : ℂ) * I := by
    push_cast
    ring
  rw [h1, h2, Complex.exp_mul_I]
  have hc : Complex.cos ((Real.pi / 2 : ℝ) : ℂ) = 0 := by
    rw [← Complex.ofReal_cos, Real.cos_pi_div_two, Complex.ofReal_zero]
  have hs : Complex.sin ((Real.pi / 2 : ℝ) : ℂ) = 1 := by
    rw [← Complex.ofReal_sin, Real.sin_pi_div_two, Complex.ofReal_one]
  rw [hc, hs]
  ring

end QOU.MathlibExt.PhiBProd
