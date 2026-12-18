import QOU.Transcendental.MathlibExt.Polylog.Clausen.HasSumSinDivPowOdd

/-!
# `Clausen`, step 6 of 15: `summable_cexp_div_pow`

Split from `QOU.Transcendental.MathlibExt.Polylog.Clausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Clausen.lean`.

Archimedean step: T2 summable_cexp_div_pow
-/

namespace Polylog.Clausen
open Real Set
open scoped Nat

/-! ### Complex form: real / imaginary parts of `Σ e^{inθ}/n^s` -/

lemma summable_cexp_div_pow {s : ℕ} (hs : 1 < s) (θ : ℝ) :
    Summable (fun n : ℕ => Complex.exp (((n : ℝ) * θ : ℝ) * Complex.I) / (n : ℂ) ^ s) := by
  refine Summable.of_norm_bounded (Real.summable_one_div_nat_pow.2 hs) (fun n => ?_)
  rw [norm_div, Complex.norm_exp_ofReal_mul_I, norm_pow, Complex.norm_natCast]

end Polylog.Clausen
