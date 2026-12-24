import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.DeltaTauMSurrogateDerivHasDerivAtOne

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 5 of 14: `delta_tau_M_surrogate_taylor_coeff_2`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QBetaPerBlockChiClosedFormsReal.lean`.

Archimedean step: T3 delta_tau_M_surrogate_taylor_coeff_2
-/

namespace QOU.BraidKnot
open Topology

/-- **Theorem (order-2 Taylor coefficient = 5/6 via second derivative).**
The second Taylor coefficient at q = 1 of `delta_tau_M_surrogate` is `5/6`.

Per the script's order-2 print: `Order 2:  5/6`. -/
theorem delta_tau_M_surrogate_taylor_coeff_2 :
    deriv (deriv delta_tau_M_surrogate) 1 / 2 = 5 / 6 := by
  have h_deriv2_eq : deriv (deriv delta_tau_M_surrogate) 1 = 5 / 3 := by
    have h_deriv2 : HasDerivAt (deriv delta_tau_M_surrogate) (5 / 3) 1 :=
      delta_tau_M_surrogate_deriv_hasDerivAt_one.congr_of_eventuallyEq delta_tau_M_surrogate_deriv_eventuallyEq
    exact h_deriv2.deriv
  linarith

end QOU.BraidKnot
