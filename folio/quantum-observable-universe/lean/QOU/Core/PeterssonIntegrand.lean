import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Analysis.Complex.Basic

/-!
# The Petersson integrand as a sum of products `conj (b z^{w-n}) · a zⁿ`

`(2i)^w a conj(b) (Im z)^w = Σ_n (-1)^n binom(w, n) conj(b z^{w-n}) (a zⁿ)` for even `w`: the
binomial theorem for `(z - conj z)^w`.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex ComplexConjugate

/-- The integrand of the Petersson product, expanded by the binomial theorem. -/
theorem petersson_integrand {w : ℕ} (hw : Even w) (a b z : ℂ) :
    (2 * I) ^ w * (a * conj (b) * ((z.im ^ w : ℝ) : ℂ))
      = ∑ n ∈ Finset.range (w + 1), (w.choose n : ℂ) * (-1) ^ n *
          (conj (b * z ^ (w - n)) * (a * z ^ n)) := by
  have h1 : (2 * I * z.im) = -conj z + z := by
    have := sub_conj z; push_cast at this; linear_combination -this
  have h2 : (2 * I * (z.im : ℂ)) ^ w = ∑ n ∈ Finset.range (w + 1),
      z ^ n * (-conj z) ^ (w - n) * (w.choose n : ℂ) := by rw [h1, add_comm, add_pow]
  rw [show (2 * I) ^ w * (a * conj (b) * ((z.im ^ w : ℝ) : ℂ))
    = a * conj (b) * (2 * I * z.im) ^ w by push_cast; ring, h2, Finset.mul_sum]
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
