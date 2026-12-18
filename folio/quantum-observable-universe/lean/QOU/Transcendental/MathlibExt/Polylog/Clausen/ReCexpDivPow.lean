import QOU.Transcendental.MathlibExt.Polylog.Clausen.SummableCexpDivPow

/-!
# `Clausen`, step 7 of 15: `re_cexp_div_pow`

Split from `QOU.Transcendental.MathlibExt.Polylog.Clausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Clausen.lean`.

Archimedean step: T1 re_cexp_div_pow
-/

namespace Polylog.Clausen
open Real Set
open scoped Nat

lemma re_cexp_div_pow (n s : ℕ) (θ : ℝ) :
    (Complex.exp (((n : ℝ) * θ : ℝ) * Complex.I) / (n : ℂ) ^ s).re
      = Real.cos (n * θ) / (n : ℝ) ^ s := by
  rw [show (n : ℂ) ^ s = (((n : ℝ) ^ s : ℝ) : ℂ) by push_cast; rfl, Complex.div_ofReal_re,
    Complex.exp_ofReal_mul_I_re]

end Polylog.Clausen
