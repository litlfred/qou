import QOU.Transcendental.QCalculus.PhiBProd.SubstrateBSqImPos

/-!
# `PhiBProd`, step 16 of 22: `summable_norm_exp_arith`

Split from `QOU.Transcendental.QCalculus.PhiBProd` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProd.lean`.

Archimedean step: T2 summable_norm_exp_arith
-/

namespace QOU.MathlibExt.PhiBProd
open Complex
open QOU.MathlibExt.FaddeevQuantumDilogarithm
variable {b z : ℂ}

/-! ## Discharging the `Multipliable` hypotheses (`Im b² > 0`)

Both factor families are `1 + (geometric)`: the exponents step by `2πi·b²`
(numerator) and `−2πi/b²` (denominator), whose real parts decrease strictly
when `Im b² > 0`.  `multipliable_one_add_of_summable` (complete normed ring)
then discharges both hypotheses of `faddeevPhi_phiBProd` — making the
instance unconditional on the product-supported branch, in particular at the
substrate b-map. -/

lemma summable_norm_exp_arith (E₀ c : ℂ) (hc : c.re < 0) :
    Summable fun k : ℕ => ‖Complex.exp (E₀ + (k : ℂ) * c)‖ := by
  have hnorm : (fun k : ℕ => ‖Complex.exp (E₀ + (k : ℂ) * c)‖)
      = fun k => Real.exp E₀.re * Real.exp c.re ^ k := by
    funext k
    rw [Complex.norm_exp]
    have hre : (E₀ + (k : ℂ) * c).re = E₀.re + k * c.re := by
      simp [Complex.add_re, Complex.mul_re]
    rw [hre, Real.exp_add, ← Real.exp_nat_mul, mul_comm (k : ℝ) c.re]
  rw [hnorm]
  exact (summable_geometric_of_lt_one (Real.exp_pos _).le
    (Real.exp_lt_one_iff.mpr hc)).mul_left _

end QOU.MathlibExt.PhiBProd
