import QOU.Transcendental.MathlibExt.ConvergentSeries.Eval
import Mathlib.Analysis.SpecialFunctions.Exponential

/-!
# The exponential as a convergent power series

`expS r a` is the power series `exp(a h) = Σ aⁿ hⁿ / n!`, and `ev_expS`: its value at `κ` is `exp(a κ)`.

Archimedean step: T3 `ev_expS`
-/

set_option autoImplicit false

namespace ConvergentSeries

open PowerSeries

/-- The power series `exp(a h)`. -/
noncomputable def expS (r : ℝ) (hr : 0 ≤ r) (a : ℂ) : Conv r hr := ⟨mk fun n => a ^ n / n.factorial, by
  change Summable fun n => ‖coeff n (mk fun n => a ^ n / (n.factorial : ℂ))‖ * r ^ n
  refine (Real.summable_pow_div_factorial (‖a‖ * r)).congr fun n => ?_
  rw [coeff_mk, norm_div, norm_pow, Complex.norm_natCast, mul_pow]; ring⟩

theorem ev_expS {r : ℝ} (hr : 0 ≤ r) (a : ℂ) {κ : ℂ} (hκ : ‖κ‖ ≤ r) : ev hr hκ (expS r hr a) = Complex.exp (a * κ) := ev_eq hκ _ (by
  have h := NormedSpace.expSeries_div_hasSum_exp ℂ (a * κ)
  rw [← Complex.exp_eq_exp_ℂ] at h
  refine h.congr_fun fun n => ?_
  change coeff n (mk fun n => a ^ n / (n.factorial : ℂ)) * _ = _
  rw [coeff_mk, mul_pow]; ring)

end ConvergentSeries
