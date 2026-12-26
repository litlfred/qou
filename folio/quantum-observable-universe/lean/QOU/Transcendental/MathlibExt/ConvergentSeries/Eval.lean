import QOU.Transcendental.MathlibExt.ConvergentSeries.SummableEv

/-!
# The value of a convergent power series is its sum

`ev_eq`: if the series `Σ p_n κⁿ` has the sum `a`, then the evaluation at `κ` is `a`.

Archimedean step: T3 `ev_eq`
-/

set_option autoImplicit false

namespace ConvergentSeries

open PowerSeries

theorem ev_eq {r : ℝ} {hr : 0 ≤ r} {κ : ℂ} (hκ : ‖κ‖ ≤ r) (p : Conv r hr) {a : ℂ} (h : HasSum (fun n => coeff n p.1 * κ ^ n) a) : ev hr hκ p = a :=
  h.tsum_eq

end ConvergentSeries
