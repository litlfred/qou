import QOU.Transcendental.Zeta.HaberlandPairing

/-!
# The integrand of the Petersson product, expanded by the binomial theorem

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 petersson_integrand
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial

variable {w : ℕ} {f g : ℂ → ℂ}

/-- The integrand of the Petersson product, expanded by the binomial theorem. -/
theorem petersson_integrand (hw : Even w) (f g : ℂ → ℂ) (z : ℂ) :
    (2 * I) ^ w * (f z * conj (g z) * ((z.im ^ w : ℝ) : ℂ))
      = ∑ n ∈ Finset.range (w + 1), (w.choose n : ℂ) * (-1) ^ n *
          (conj (g z * z ^ (w - n)) * (f z * z ^ n)) := by
  have h1 : (2 * I * z.im) = -conj z + z := by
    have := sub_conj z; push_cast at this; linear_combination -this
  have h2 : (2 * I * (z.im : ℂ)) ^ w = ∑ n ∈ Finset.range (w + 1),
      z ^ n * (-conj z) ^ (w - n) * (w.choose n : ℂ) := by rw [h1, add_comm, add_pow]
  rw [show (2 * I) ^ w * (f z * conj (g z) * ((z.im ^ w : ℝ) : ℂ))
    = f z * conj (g z) * (2 * I * z.im) ^ w by push_cast; ring, h2, Finset.mul_sum]
  refine Finset.sum_congr rfl fun n hn => ?_
  have hn' : n ≤ w := Nat.lt_succ_iff.mp (Finset.mem_range.mp hn)
  have e2 : ((-1 : ℂ)) ^ (w - n) = (-1) ^ n := by
    have : ((-1 : ℂ)) ^ (w - n) * (-1) ^ n = 1 := by
      rw [← pow_add, Nat.sub_add_cancel hn', hw.neg_one_pow]
    have h1 : ((-1 : ℂ) ^ n) * (-1) ^ n = 1 := by rw [← pow_add, ← two_mul, pow_mul]; simp
    linear_combination (-1 : ℂ) ^ n * this - (-1 : ℂ) ^ (w - n) * h1
  rw [neg_pow, e2]
  simp only [map_mul, map_pow]
  ring

end QOU.Transcendental.Zeta.Haberland
