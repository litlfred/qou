import QOU.Transcendental.MathlibExt.Polylog.Clausen.ReCexpDivPow

/-!
# `Clausen`, step 8 of 15: `im_cexp_div_pow`

Split from `QOU.Transcendental.MathlibExt.Polylog.Clausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Clausen.lean`.

Archimedean step: T1 im_cexp_div_pow
-/

namespace Polylog.Clausen
open Real Set
open scoped Nat

lemma im_cexp_div_pow (n s : ℕ) (θ : ℝ) :
    (Complex.exp (((n : ℝ) * θ : ℝ) * Complex.I) / (n : ℂ) ^ s).im
      = Real.sin (n * θ) / (n : ℝ) ^ s := by
  rw [show (n : ℂ) ^ s = (((n : ℝ) ^ s : ℝ) : ℂ) by push_cast; rfl, Complex.div_ofReal_im,
    Complex.exp_ofReal_mul_I_im]

end Polylog.Clausen
