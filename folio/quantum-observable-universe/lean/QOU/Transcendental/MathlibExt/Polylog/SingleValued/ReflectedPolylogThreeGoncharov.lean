import QOU.Transcendental.MathlibExt.Polylog.SingleValued.ReflectedPolylogEqSum

/-!
# `SingleValued`, `reflectedPolylog_three_goncharov`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 reflectedPolylog_three_goncharov
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- Goncharov's trilogarithm, with the coefficients `1, -1, 1/3, 0`, is `D₃ - (1/6) log² · D₁`. -/
theorem reflectedPolylog_three_goncharov (z : ℂ) :
    reflectedPolylog 3 (fun r => if r = 0 then 1 else if r = 1 then -1 else if r = 2 then 1 / 3 else 0) z =
      singleValued 3 z - 1 / 6 * Real.log ‖z‖ ^ 2 * singleValued 1 z := by
  have h3 : (Finset.range 3).filter Even = {0, 2} := by decide
  rw [reflectedPolylog_eq_sum (b := fun i => if i = 0 then 1 else -(1 / 6)) (fun r hr => ?_) (fun _ => ?_) z, h3,
    Finset.sum_pair (by norm_num)]
  · norm_num; ring
  · have h1 : (Finset.range 1).filter Even = {0} := by decide
    have h2 : (Finset.range 2).filter Even = {0} := by decide
    interval_cases r
    · rw [zero_add, h1]; simp
    · rw [one_add_one_eq_two, h2]; simp
    · rw [show 2 + 1 = 3 from rfl, h3, Finset.sum_pair (by norm_num)]; norm_num [Nat.factorial]
  · rw [h3, Finset.sum_pair (by norm_num)]; norm_num [Nat.factorial]

end Polylog
